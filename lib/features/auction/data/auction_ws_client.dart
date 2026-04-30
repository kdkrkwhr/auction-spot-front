import 'dart:async';
import 'dart:convert';

import 'package:stomp_dart_client/stomp_dart_client.dart';

import '../../../core/constants/app_constants.dart';

class AuctionWsEvent {
  final String type;
  final Map<String, dynamic> payload;

  const AuctionWsEvent({required this.type, required this.payload});

  factory AuctionWsEvent.fromJson(Map<String, dynamic> json) => AuctionWsEvent(
        type: json['type'] as String? ?? '',
        payload: (json['payload'] as Map?)?.cast<String, dynamic>() ??
            const <String, dynamic>{},
      );
}

class AuctionWsClient {
  final int auctionId;
  StompClient? _client;
  final _controller = StreamController<AuctionWsEvent>.broadcast();
  bool _connected = false;

  AuctionWsClient(this.auctionId);

  Stream<AuctionWsEvent> get events => _controller.stream;
  bool get connected => _connected;

  Future<void> connect() async {
    if (_client != null) return;
    final completer = Completer<void>();
    _client = StompClient(
      config: StompConfig(
        url: AppConstants.wsUrl,
        onConnect: (frame) {
          _connected = true;
          _client?.subscribe(
            destination: '/topic/auctions/$auctionId',
            callback: (frame) {
              final body = frame.body;
              if (body == null || body.isEmpty) return;
              try {
                final json = jsonDecode(body) as Map<String, dynamic>;
                _controller.add(AuctionWsEvent.fromJson(json));
              } catch (_) {/* ignore */}
            },
          );
          if (!completer.isCompleted) completer.complete();
        },
        onWebSocketError: (e) {
          if (!completer.isCompleted) completer.completeError(e);
        },
        onStompError: (frame) {
          if (!completer.isCompleted) {
            completer.completeError(
              StateError(frame.body ?? 'STOMP error'),
            );
          }
        },
        onDisconnect: (_) => _connected = false,
        reconnectDelay: const Duration(seconds: 3),
      ),
    );
    _client!.activate();
    return completer.future;
  }

  void disconnect() {
    _client?.deactivate();
    _client = null;
    _connected = false;
    if (!_controller.isClosed) _controller.close();
  }
}
