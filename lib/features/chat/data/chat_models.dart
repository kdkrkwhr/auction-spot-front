class ChatItemThumb {
  final int id;
  final String title;
  final List<String> images;

  const ChatItemThumb({
    required this.id,
    required this.title,
    required this.images,
  });

  factory ChatItemThumb.fromJson(Map<String, dynamic> json) => ChatItemThumb(
        id: (json['id'] as num).toInt(),
        title: json['title'] as String,
        images: ((json['images'] as List?) ?? const []).cast<String>(),
      );
}

class ChatRoomSummary {
  final int id;
  final String status;
  final ChatItemThumb item;
  final int partnerUserId;
  final String partnerNickname;
  final String? lastMessage;
  final DateTime? lastMessageAt;
  final DateTime? closedAt;

  const ChatRoomSummary({
    required this.id,
    required this.status,
    required this.item,
    required this.partnerUserId,
    required this.partnerNickname,
    this.lastMessage,
    this.lastMessageAt,
    this.closedAt,
  });

  factory ChatRoomSummary.fromJson(Map<String, dynamic> json) {
    final partner = (json['partner'] as Map?) ?? const {};
    return ChatRoomSummary(
      id: (json['id'] as num).toInt(),
      status: json['status'] as String? ?? 'open',
      item: ChatItemThumb.fromJson(json['item'] as Map<String, dynamic>),
      partnerUserId: (partner['id'] as num?)?.toInt() ?? 0,
      partnerNickname: partner['nickname'] as String? ?? '상대방',
      lastMessage: json['lastMessage'] as String?,
      lastMessageAt: json['lastMessageAt'] != null
          ? DateTime.tryParse(json['lastMessageAt'] as String)
          : null,
      closedAt: json['closedAt'] != null
          ? DateTime.tryParse(json['closedAt'] as String)
          : null,
    );
  }
}

class ChatMessage {
  final int id;
  final int senderId;
  final String message;
  final DateTime createdAt;

  const ChatMessage({
    required this.id,
    required this.senderId,
    required this.message,
    required this.createdAt,
  });

  factory ChatMessage.fromJson(Map<String, dynamic> json) => ChatMessage(
        id: (json['id'] as num).toInt(),
        senderId: (json['senderId'] as num?)?.toInt() ?? 0,
        message: json['message'] as String? ?? '',
        createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ??
            DateTime.now(),
      );
}

class ChatMessagesPage {
  final List<ChatMessage> messages;
  final bool hasMore;

  const ChatMessagesPage({required this.messages, required this.hasMore});

  factory ChatMessagesPage.fromJson(Map<String, dynamic> json) =>
      ChatMessagesPage(
        messages: ((json['messages'] as List?) ?? const [])
            .map((e) => ChatMessage.fromJson(e as Map<String, dynamic>))
            .toList(),
        hasMore: (json['hasMore'] as bool?) ?? false,
      );
}
