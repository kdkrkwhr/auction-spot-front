import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/providers/core_providers.dart';
import 'chat_models.dart';

class ChatRepository {
  final Dio _dio;

  ChatRepository(this._dio);

  Future<List<ChatRoomSummary>> listRooms() async {
    try {
      final res = await _dio.get('/chats');
      final data = res.data as Map<String, dynamic>;
      return ((data['rooms'] as List?) ?? const [])
          .map((e) => ChatRoomSummary.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<ChatMessagesPage> messages({
    required int roomId,
    int? cursor,
    int size = 30,
  }) async {
    try {
      final res = await _dio.get(
        '/chats/$roomId/messages',
        queryParameters: {
          if (cursor != null) 'cursor': cursor,
          'size': size,
        },
      );
      return ChatMessagesPage.fromJson(res.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<ChatMessage> send({
    required int roomId,
    required String message,
  }) async {
    try {
      final res = await _dio.post('/chats/$roomId/messages', data: {
        'message': message,
      });
      return ChatMessage.fromJson(res.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }
}

final chatRepositoryProvider = Provider<ChatRepository>(
  (ref) => ChatRepository(ref.watch(dioProvider)),
);
