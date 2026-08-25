import 'package:flutter/material.dart';
import '../models/item_model.dart';
import '../models/item_request_model.dart';
import '../repositories/item_repository.dart';
import '../repositories/chat_repository.dart';

class DonorSelectionController extends ChangeNotifier {
  final ItemRepository itemRepository;
  final ChatRepository chatRepository;

  DonorSelectionController({
    required this.itemRepository,
    required this.chatRepository,
  });

  List<ItemRequestModel> getRequestsForItem(String itemId) {
    return itemRepository.getRequestsForItem(itemId);
  }

  void approveRequester({
    required ItemRequestModel request,
    required ItemModel item,
  }) {
    itemRepository.approveRequester(request.id);

    // Create active chat conversation for handover coordination
    chatRepository.getOrCreateConversation(
      itemId: item.id,
      itemTitle: item.title,
      donorId: item.ownerId,
      donorName: item.ownerName,
      requesterId: request.requesterId,
      requesterName: request.requesterName,
    );

    notifyListeners();
  }
}
