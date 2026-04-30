import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../core/constants/app_colors.dart';
import '../../data/chat_models.dart';
import '../provider/chat_providers.dart';

class ChatListScreen extends ConsumerWidget {
  const ChatListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final roomsAsync = ref.watch(chatRoomsProvider);

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(title: const Text('채팅')),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(chatRoomsProvider);
        },
        child: roomsAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(24),
            children: [
              Text('목록을 불러오지 못했어요\n$e',
                  style: const TextStyle(color: AppColors.textSecondary)),
            ],
          ),
          data: (rooms) => rooms.isEmpty
              ? CustomScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  slivers: const [
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(child: _EmptyState()),
                    ),
                  ],
                )
              : _RoomsList(rooms: rooms),
        ),
      ),
    );
  }
}

class _RoomsList extends StatelessWidget {
  final List<ChatRoomSummary> rooms;
  const _RoomsList({required this.rooms});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: rooms.length,
      separatorBuilder: (_, __) =>
          const Divider(height: 1, indent: 90),
      itemBuilder: (_, i) => _ChatRoomTile(
        room: rooms[i],
        onTap: () => context.push('/chat/${rooms[i].id}'),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 80, height: 80,
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              borderRadius: BorderRadius.circular(24),
            ),
            child: const Icon(Icons.chat_bubble_outline_rounded,
                size: 36, color: AppColors.primary),
          ),
          const SizedBox(height: 16),
          const Text('진행 중인 거래가 없어요',
              style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                  color: AppColors.textPrimary)),
          const SizedBox(height: 6),
          const Text('낙찰받으면 여기서 거래가 시작돼요',
              style: TextStyle(
                  fontSize: 13, color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}

class _ChatRoomTile extends StatelessWidget {
  final ChatRoomSummary room;
  final VoidCallback onTap;
  const _ChatRoomTile({required this.room, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final thumb = room.item.images.isNotEmpty ? room.item.images.first : '';

    String remainingText = '';
    bool isUrgent = false;
    if (room.closedAt != null) {
      final remaining = room.closedAt!.difference(DateTime.now());
      isUrgent = remaining.inHours < 2;
      remainingText = remaining.inHours > 0
          ? '${remaining.inHours}시간 후 종료'
          : '${remaining.inMinutes}분 후 종료';
      if (remaining.isNegative) {
        remainingText = '거래 종료';
      }
    }

    final lastActivity = room.lastMessageAt ?? DateTime.now();

    return GestureDetector(
      onTap: onTap,
      child: Container(
        color: AppColors.bg,
        padding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Image.network(
                    thumb,
                    width: 62, height: 62, fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      width: 62, height: 62,
                      color: AppColors.surfaceHigh,
                      child: const Icon(Icons.image_not_supported_rounded,
                          color: AppColors.textTertiary),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 0, right: 0,
                  child: Container(
                    width: 14, height: 14,
                    decoration: BoxDecoration(
                      color: AppColors.success,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.bg, width: 2),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 14),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(room.item.title,
                            style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                color: AppColors.textPrimary,
                                fontSize: 14),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis),
                      ),
                      Text(
                        DateFormat('HH:mm').format(lastActivity.toLocal()),
                        style: const TextStyle(
                            fontSize: 11,
                            color: AppColors.textTertiary),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Expanded(
                        child: Text(room.lastMessage ?? '',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 13)),
                      ),
                    ],
                  ),
                  if (remainingText.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: isUrgent
                            ? AppColors.liveLight
                            : AppColors.orangeLight,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.timer_outlined,
                              size: 11,
                              color: isUrgent
                                  ? AppColors.live
                                  : AppColors.orange),
                          const SizedBox(width: 3),
                          Text(remainingText,
                              style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: isUrgent
                                      ? AppColors.live
                                      : AppColors.orange)),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
