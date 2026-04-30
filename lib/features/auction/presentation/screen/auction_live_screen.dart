import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/network/api_exception.dart';
import '../provider/auction_providers.dart';

class AuctionLiveScreen extends ConsumerStatefulWidget {
  final int auctionId;
  const AuctionLiveScreen({super.key, required this.auctionId});

  @override
  ConsumerState<AuctionLiveScreen> createState() => _AuctionLiveScreenState();
}

class _AuctionLiveScreenState extends ConsumerState<AuctionLiveScreen>
    with TickerProviderStateMixin {
  final _formatter = NumberFormat('#,###');
  final _bidCtrl = TextEditingController();
  late final AnimationController _priceAnimCtrl;
  late final Animation<double> _priceAnim;
  int? _lastSeenPrice;

  @override
  void initState() {
    super.initState();
    _priceAnimCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _priceAnim =
        CurvedAnimation(parent: _priceAnimCtrl, curve: Curves.elasticOut);
  }

  @override
  void dispose() {
    _bidCtrl.dispose();
    _priceAnimCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final liveAsync =
        ref.watch(liveAuctionControllerProvider(widget.auctionId));

    return Scaffold(
      backgroundColor: Colors.black,
      body: liveAsync.when(
        loading: () => const Center(
          child: CircularProgressIndicator(color: Colors.white),
        ),
        error: (e, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text('경매를 불러오지 못했어요\n$e',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white70)),
          ),
        ),
        data: _buildContent,
      ),
    );
  }

  Widget _buildContent(LiveAuctionState s) {
    final detail = s.detail;
    final currentPrice =
        s.currentPrice ?? detail.currentPrice ?? detail.item.startPrice;

    if (_lastSeenPrice != currentPrice) {
      _lastSeenPrice = currentPrice;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _priceAnimCtrl.forward(from: 0);
      });
      if (_bidCtrl.text.isEmpty ||
          int.tryParse(_bidCtrl.text) == null ||
          (int.tryParse(_bidCtrl.text) ?? 0) <= currentPrice) {
        _bidCtrl.text =
            (currentPrice + AppConstants.minBidUnit).toString();
      }
    }

    final isUrgent = s.timeRemaining <= 10;
    final firstImage = detail.item.images.isNotEmpty
        ? detail.item.images.first
        : null;

    return Stack(
      children: [
        Positioned.fill(
          child: firstImage != null
              ? Image.network(
                  firstImage,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) =>
                      Container(color: const Color(0xFF0A0F1E)),
                )
              : Container(color: const Color(0xFF0A0F1E)),
        ),
        const Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0x44000000),
                  Color(0xBB000000),
                  Color(0xF0000000),
                ],
                stops: [0.1, 0.45, 1.0],
              ),
            ),
          ),
        ),
        SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 8),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 40, height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                              color:
                                  Colors.white.withValues(alpha: 0.2)),
                        ),
                        child: const Icon(
                            Icons.arrow_back_ios_new_rounded,
                            color: Colors.white, size: 18),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(detail.item.title,
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 16),
                          overflow: TextOverflow.ellipsis),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.live,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.live.withValues(alpha: 0.5),
                            blurRadius: 10,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.circle, size: 7, color: Colors.white),
                          SizedBox(width: 5),
                          Text('LIVE',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 13)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                                color:
                                    Colors.white.withValues(alpha: 0.15)),
                          ),
                          child: Text('입찰 ${s.bids.length}회',
                              style: const TextStyle(
                                  color: Colors.white70, fontSize: 12)),
                        ),
                        if (s.isExtended) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.orange
                                  .withValues(alpha: 0.25),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                  color: AppColors.orange
                                      .withValues(alpha: 0.4)),
                            ),
                            child: const Text('⚡ 1분 연장 중',
                                style: TextStyle(
                                    color: AppColors.orange,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600)),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Text('현재가',
                        style: TextStyle(
                            color: Colors.white54, fontSize: 14)),
                    const SizedBox(height: 4),
                    ScaleTransition(
                      scale: _priceAnim.drive(
                        Tween<double>(begin: 0.95, end: 1.05),
                      ),
                      child: Text(
                        '${_formatter.format(currentPrice)}원',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 40,
                          fontWeight: FontWeight.w900,
                          letterSpacing: -1,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    ...s.bids.take(3).map((bid) => Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Row(
                            children: [
                              Container(
                                width: 28, height: 28,
                                decoration: BoxDecoration(
                                  gradient: AppColors.gradientPrimary,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Center(
                                  child: Text(
                                      bid.bidderNickname.isNotEmpty
                                          ? bid.bidderNickname[0]
                                          : '?',
                                      style: const TextStyle(
                                          fontSize: 11,
                                          color: Colors.white,
                                          fontWeight: FontWeight.w700)),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(bid.bidderNickname,
                                  style: const TextStyle(
                                      color: Colors.white60,
                                      fontSize: 13)),
                              const Spacer(),
                              Text(
                                  '${_formatter.format(bid.price)}원',
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700)),
                            ],
                          ),
                        )),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
              _BidBar(
                currentPrice: currentPrice,
                instantPrice: detail.item.instantPrice,
                timeRemaining: s.timeRemaining,
                totalTime: AppConstants.extensionSeconds,
                isUrgent: isUrgent,
                formatter: _formatter,
                controller: _bidCtrl,
                onBid: () => _onBid(currentPrice),
                onInstantBid: detail.item.instantPrice != null
                    ? () => _onInstantBid(detail.item.instantPrice!)
                    : null,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _onBid(int currentPrice) async {
    final price = int.tryParse(_bidCtrl.text.replaceAll(',', ''));
    if (price == null || price <= currentPrice) {
      _showError('현재가보다 높은 금액을 입력해 주세요');
      return;
    }
    try {
      await ref
          .read(liveAuctionControllerProvider(widget.auctionId).notifier)
          .placeBid(price);
    } on ApiException catch (e) {
      _showError(e.message);
    } catch (e) {
      _showError('입찰 실패: $e');
    }
  }

  Future<void> _onInstantBid(int instantPrice) async {
    final ok = await showModalBottomSheet<bool>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => _InstantBidSheet(
        instantPrice: instantPrice,
        formatter: _formatter,
      ),
    );
    if (ok != true) return;
    try {
      await ref
          .read(liveAuctionControllerProvider(widget.auctionId).notifier)
          .placeBid(instantPrice);
    } on ApiException catch (e) {
      _showError(e.message);
    } catch (e) {
      _showError('즉시 낙찰 실패: $e');
    }
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        behavior: SnackBarBehavior.floating,
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        backgroundColor: AppColors.surfaceHigh,
      ),
    );
  }
}

class _BidBar extends StatelessWidget {
  final int currentPrice;
  final int? instantPrice;
  final int timeRemaining;
  final int totalTime;
  final bool isUrgent;
  final NumberFormat formatter;
  final TextEditingController controller;
  final VoidCallback onBid;
  final VoidCallback? onInstantBid;

  const _BidBar({
    required this.currentPrice,
    required this.instantPrice,
    required this.timeRemaining,
    required this.totalTime,
    required this.isUrgent,
    required this.formatter,
    required this.controller,
    required this.onBid,
    this.onInstantBid,
  });

  @override
  Widget build(BuildContext context) {
    final progress =
        totalTime == 0 ? 0.0 : (timeRemaining / totalTime).clamp(0.0, 1.0);

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xDD1E293B),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isUrgent
              ? AppColors.live.withValues(alpha: 0.6)
              : Colors.white.withValues(alpha: 0.1),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              SizedBox(
                width: 44, height: 44,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CircularProgressIndicator(
                      value: progress,
                      backgroundColor: Colors.white.withValues(alpha: 0.1),
                      color: isUrgent ? AppColors.live : AppColors.primary,
                      strokeWidth: 3,
                    ),
                    Center(
                      child: Text(
                        '$timeRemaining',
                        style: TextStyle(
                          color: isUrgent ? AppColors.live : Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: controller,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700),
                  decoration: InputDecoration(
                    suffixText: '원',
                    suffixStyle:
                        const TextStyle(color: Colors.white54),
                    filled: true,
                    fillColor: Colors.white.withValues(alpha: 0.08),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 12),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: onBid,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  minimumSize: const Size(72, 48),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  padding: EdgeInsets.zero,
                ),
                child: const Text('입찰',
                    style: TextStyle(fontWeight: FontWeight.w800)),
              ),
            ],
          ),
          if (onInstantBid != null) ...[
            const SizedBox(height: 10),
            GestureDetector(
              onTap: onInstantBid,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 13),
                decoration: BoxDecoration(
                  gradient: AppColors.gradientOrange,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.orange.withValues(alpha: 0.35),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.bolt_rounded,
                        color: Colors.white, size: 18),
                    const SizedBox(width: 6),
                    Text(
                      '즉시 낙찰  ${formatter.format(instantPrice)}원',
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _InstantBidSheet extends StatelessWidget {
  final int instantPrice;
  final NumberFormat formatter;

  const _InstantBidSheet({
    required this.instantPrice,
    required this.formatter,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 52, height: 52,
            decoration: BoxDecoration(
              gradient: AppColors.gradientOrange,
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Icon(Icons.bolt_rounded,
                color: Colors.white, size: 28),
          ),
          const SizedBox(height: 16),
          const Text('즉시 낙찰',
              style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 20,
                  fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          Text(
            '${formatter.format(instantPrice)}원으로\n즉시 낙찰하시겠습니까?',
            textAlign: TextAlign.center,
            style: const TextStyle(
                color: AppColors.textSecondary, fontSize: 15, height: 1.5),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context, false),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.textSecondary,
                    side: const BorderSide(color: AppColors.border),
                    minimumSize: const Size.fromHeight(50),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text('취소'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context, true),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.orange,
                    minimumSize: const Size.fromHeight(50),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text('낙찰하기',
                      style: TextStyle(fontWeight: FontWeight.w800)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
