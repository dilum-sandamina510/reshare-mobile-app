class ChatMessageModel {
  final String id;
  final String conversationId;
  final String senderId;
  final String senderName;
  final String content;
  final DateTime timestamp;

  const ChatMessageModel({
    required this.id,
    required this.conversationId,
    required this.senderId,
    required this.senderName,
    required this.content,
    required this.timestamp,
  });
}

class ChatConversationModel {
  final String id;
  final String itemId;
  final String itemTitle;
  final String donorId;
  final String donorName;
  final String requesterId;
  final String requesterName;
  final String lastMessage;
  final DateTime lastMessageTime;

  const ChatConversationModel({
    required this.id,
    required this.itemId,
    required this.itemTitle,
    required this.donorId,
    required this.donorName,
    required this.requesterId,
    required this.requesterName,
    required this.lastMessage,
    required this.lastMessageTime,
  });

  ChatConversationModel copyWith({
    String? id,
    String? itemId,
    String? itemTitle,
    String? donorId,
    String? donorName,
    String? requesterId,
    String? requesterName,
    String? lastMessage,
    DateTime? lastMessageTime,
  }) {
    return ChatConversationModel(
      id: id ?? this.id,
      itemId: itemId ?? this.itemId,
      itemTitle: itemTitle ?? this.itemTitle,
      donorId: donorId ?? this.donorId,
      donorName: donorName ?? this.donorName,
      requesterId: requesterId ?? this.requesterId,
      requesterName: requesterName ?? this.requesterName,
      lastMessage: lastMessage ?? this.lastMessage,
      lastMessageTime: lastMessageTime ?? this.lastMessageTime,
    );
  }
}
