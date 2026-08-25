import 'package:flutter/material.dart';
import '../models/chat_model.dart';
import '../repositories/chat_repository.dart';
import '../repositories/user_repository.dart';

class ChatController extends ChangeNotifier {
  final ChatRepository chatRepository;
  final UserRepository userRepository;

  ChatController({
    required this.chatRepository,
    required this.userRepository,
  });

  List<ChatConversationModel> get conversations => chatRepository.conversations;

  List<ChatMessageModel> getMessagesForConversation(String conversationId) {
    return chatRepository.getMessagesForConversation(conversationId);
  }

  void sendMessage(String conversationId, String content) {
    final currentUser = userRepository.currentUser;
    chatRepository.sendMessage(
      conversationId: conversationId,
      senderId: currentUser.id,
      senderName: currentUser.name,
      content: content,
    );
    notifyListeners();
  }
}
