import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/chat_models.dart';
import '../../data/chat_repository.dart';

final chatRoomsProvider =
    FutureProvider.autoDispose<List<ChatRoomSummary>>((ref) {
  final repo = ref.watch(chatRepositoryProvider);
  return repo.listRooms();
});

class ChatRoomController extends StateNotifier<AsyncValue<List<ChatMessage>>> {
  final ChatRepository _repo;
  final int roomId;

  ChatRoomController(this._repo, this.roomId)
      : super(const AsyncValue.loading()) {
    _load();
  }

  Future<void> _load() async {
    try {
      final page = await _repo.messages(roomId: roomId);
      // 서버는 cursor 기준 최신 → 과거 순으로 응답한다고 가정. 화면은 시간순 (오래된→최신).
      final ordered = [...page.messages]
        ..sort((a, b) => a.createdAt.compareTo(b.createdAt));
      state = AsyncValue.data(ordered);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<bool> send(String message) async {
    try {
      final created = await _repo.send(roomId: roomId, message: message);
      final current = state.value ?? [];
      state = AsyncValue.data([...current, created]);
      return true;
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      return false;
    }
  }
}

final chatRoomControllerProvider = StateNotifierProvider.autoDispose
    .family<ChatRoomController, AsyncValue<List<ChatMessage>>, int>(
  (ref, id) => ChatRoomController(ref.watch(chatRepositoryProvider), id),
);
