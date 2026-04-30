import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/auction_models.dart';
import '../../data/auction_repository.dart';
import '../../data/auction_ws_client.dart';

final todayAuctionsProvider =
    FutureProvider.autoDispose<List<AuctionTodayRow>>((ref) {
  final repo = ref.watch(auctionRepositoryProvider);
  return repo.today();
});

final auctionDetailProvider =
    FutureProvider.autoDispose.family<AuctionDetail, int>((ref, id) {
  final repo = ref.watch(auctionRepositoryProvider);
  return repo.detail(id);
});

final auctionBidsProvider =
    FutureProvider.autoDispose.family<List<BidRow>, int>((ref, id) {
  final repo = ref.watch(auctionRepositoryProvider);
  return repo.bids(id);
});

final auctionResultProvider =
    FutureProvider.autoDispose.family<AuctionResult, int>((ref, id) {
  final repo = ref.watch(auctionRepositoryProvider);
  return repo.result(id);
});

class LiveAuctionState {
  final AuctionDetail detail;
  final List<BidRow> bids;
  final int? currentPrice;
  final int timeRemaining;
  final bool isExtended;
  final String? lastEvent;

  const LiveAuctionState({
    required this.detail,
    required this.bids,
    this.currentPrice,
    required this.timeRemaining,
    required this.isExtended,
    this.lastEvent,
  });

  LiveAuctionState copyWith({
    AuctionDetail? detail,
    List<BidRow>? bids,
    int? currentPrice,
    int? timeRemaining,
    bool? isExtended,
    String? lastEvent,
  }) {
    return LiveAuctionState(
      detail: detail ?? this.detail,
      bids: bids ?? this.bids,
      currentPrice: currentPrice ?? this.currentPrice,
      timeRemaining: timeRemaining ?? this.timeRemaining,
      isExtended: isExtended ?? this.isExtended,
      lastEvent: lastEvent ?? this.lastEvent,
    );
  }
}

class LiveAuctionController extends StateNotifier<AsyncValue<LiveAuctionState>> {
  final AuctionRepository _repo;
  final int auctionId;

  AuctionWsClient? _ws;
  StreamSubscription? _wsSub;
  Timer? _ticker;

  LiveAuctionController(this._repo, this.auctionId)
      : super(const AsyncValue.loading()) {
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    try {
      final detail = await _repo.detail(auctionId);
      final bids = await _repo.bids(auctionId);
      state = AsyncValue.data(
        LiveAuctionState(
          detail: detail,
          bids: bids,
          currentPrice: detail.currentPrice,
          timeRemaining: detail.timeRemaining,
          isExtended: detail.isExtended,
        ),
      );
      _startTicker();
      await _connectWs();
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  void _startTicker() {
    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      final s = state.value;
      if (s == null) return;
      if (s.timeRemaining <= 0) return;
      state = AsyncValue.data(s.copyWith(timeRemaining: s.timeRemaining - 1));
    });
  }

  Future<void> _connectWs() async {
    _ws = AuctionWsClient(auctionId);
    try {
      await _ws!.connect();
      _wsSub = _ws!.events.listen(_onEvent);
    } catch (_) {
      // WS 실패해도 폴링/REST 로 동작 가능
    }
  }

  void _onEvent(AuctionWsEvent ev) {
    final s = state.value;
    if (s == null) return;
    switch (ev.type) {
      case 'bid:new':
        final price = (ev.payload['currentPrice'] as num?)?.toInt() ??
            (ev.payload['price'] as num?)?.toInt();
        final nickname = ev.payload['bidderNickname'] as String? ?? '입찰자';
        final newBid = BidRow(
          id: DateTime.now().millisecondsSinceEpoch,
          price: price ?? s.currentPrice ?? 0,
          bidderNickname: nickname,
          createdAt: DateTime.now(),
        );
        final updatedBids = [newBid, ...s.bids];
        state = AsyncValue.data(s.copyWith(
          bids: updatedBids,
          currentPrice: price ?? s.currentPrice,
          lastEvent: 'bid:new',
        ));
        break;
      case 'auction:extended':
        state = AsyncValue.data(s.copyWith(
          timeRemaining: 60,
          isExtended: true,
          lastEvent: 'auction:extended',
        ));
        break;
      case 'auction:ended':
        state = AsyncValue.data(s.copyWith(
          timeRemaining: 0,
          lastEvent: 'auction:ended',
        ));
        _ticker?.cancel();
        break;
      case 'auction:started':
        state = AsyncValue.data(s.copyWith(lastEvent: 'auction:started'));
        break;
    }
  }

  Future<BidPlaceResult> placeBid(int price) async {
    final result = await _repo.placeBid(auctionId: auctionId, price: price);
    final s = state.value;
    if (s != null) {
      state = AsyncValue.data(s.copyWith(currentPrice: result.price));
    }
    return result;
  }

  @override
  void dispose() {
    _ticker?.cancel();
    _wsSub?.cancel();
    _ws?.disconnect();
    super.dispose();
  }
}

final liveAuctionControllerProvider = StateNotifierProvider.autoDispose
    .family<LiveAuctionController, AsyncValue<LiveAuctionState>, int>(
  (ref, id) =>
      LiveAuctionController(ref.watch(auctionRepositoryProvider), id),
);
