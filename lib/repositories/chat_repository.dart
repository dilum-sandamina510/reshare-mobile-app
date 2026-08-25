import '../models/chat_model.dart';
import '../services/mock_data_service.dart';

class ChatRepository {
  final List<ChatConversationModel> _conversations =
      List.from(MockDataService.initialChats);
  final List<ChatMessageModel> _messages =
      List.from(MockDataService.initialChatMessages);

  List<ChatConversationModel> get conversations =>
      List.unmodifiable(_conversations);

  List<ChatMessageModel> getMessagesForConversation(String conversationId) {
    return _messages
        .where((m) => m.conversationId == conversationId)
        .toList();
  }

  ChatConversationModel getOrCreateConversation({
    required String itemId,
    required String itemTitle,
    required String donorId,
    required String donorName,
    required String requesterId,
    required String requesterName,
  }) {
    try {
      return _conversations.firstWhere(
        (c) =>
            c.itemId == itemId &&
            c.donorId == donorId &&
            c.requesterId == requesterId,
      );
    } catch (_) {
      final newConv = ChatConversationModel(
        id: 'conv_${DateTime.now().millisecondsSinceEpoch}',
        itemId: itemId,
        itemTitle: itemTitle,
        donorId: donorId,
        donorName: donorName,
        requesterId: requesterId,
        requesterName: requesterName,
        lastMessage: 'Conversation started',
        lastMessageTime: DateTime.now(),
      );
      _conversations.insert(0, newConv);
      return newConv;
    }
  }

  void sendMessage({
    required String conversationId,
    required String senderId,
    required String senderName,
    required String content,
  }) {
    final newMessage = ChatMessageModel(
      id: 'msg_${DateTime.now().millisecondsSinceEpoch}',
      conversationId: conversationId,
      senderId: senderId,
      senderName: senderName,
      content: content,
      timestamp: DateTime.now(),
    );
    _messages.add(newMessage);

    // Update conversation lastMessage
    final convIndex = _conversations.indexWhere((c) => c.id == conversationId);
    if (convIndex != -1) {
      _conversations[convIndex] = _conversations[convIndex].copyWith(
        lastMessage: content,
        lastMessageTime: DateTime.now(),
      );
    }
  }
}
