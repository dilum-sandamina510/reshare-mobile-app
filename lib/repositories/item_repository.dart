import '../models/item_model.dart';
import '../models/item_request_model.dart';
import '../services/mock_data_service.dart';

class ItemRepository {
  final List<ItemModel> _items = List.from(MockDataService.initialItems);
  final List<ItemRequestModel> _requests =
      List.from(MockDataService.initialRequestsForItems);

  List<ItemModel> get items => List.unmodifiable(_items);
  List<ItemRequestModel> get requests => List.unmodifiable(_requests);

  List<ItemModel> filterItems({
    String query = '',
    String category = 'All Categories',
    String district = 'All Districts',
    ItemType? type,
  }) {
    return _items.where((item) {
      final matchesQuery = query.isEmpty ||
          item.title.toLowerCase().contains(query.toLowerCase()) ||
          item.description.toLowerCase().contains(query.toLowerCase());

      final matchesCategory = category == 'All Categories' ||
          item.category.toLowerCase() == category.toLowerCase();

      final matchesDistrict = district == 'All Districts' ||
          item.district.toLowerCase() == district.toLowerCase();

      final matchesType = type == null || item.type == type;

      return matchesQuery && matchesCategory && matchesDistrict && matchesType;
    }).toList();
  }

  ItemModel? getItemById(String id) {
    try {
      return _items.firstWhere((item) => item.id == id);
    } catch (_) {
      return null;
    }
  }

  void addItem(ItemModel newItem) {
    _items.insert(0, newItem);
  }

  void updateItemStatus(String itemId, ItemStatus newStatus, {String? selectedRequesterId}) {
    final index = _items.indexWhere((item) => item.id == itemId);
    if (index != -1) {
      _items[index] = _items[index].copyWith(
        status: newStatus,
        selectedRequesterId: selectedRequesterId ?? _items[index].selectedRequesterId,
      );
    }
  }

  List<ItemRequestModel> getRequestsForItem(String itemId) {
    return _requests.where((req) => req.itemId == itemId).toList();
  }

  void submitRequestForGiveAway({
    required String itemId,
    required String itemTitle,
    required String requesterId,
    required String requesterName,
    required String requesterPhone,
    required double requesterRating,
    required String reason,
    required bool antiResellAgreed,
  }) {
    final newRequest = ItemRequestModel(
      id: 'app_${DateTime.now().millisecondsSinceEpoch}',
      itemId: itemId,
      itemTitle: itemTitle,
      requesterId: requesterId,
      requesterName: requesterName,
      requesterPhone: requesterPhone,
      requesterRating: requesterRating,
      reason: reason,
      antiResellAgreed: antiResellAgreed,
      createdAt: DateTime.now(),
    );
    _requests.add(newRequest);
  }

  void approveRequester(String requestId) {
    final reqIndex = _requests.indexWhere((r) => r.id == requestId);
    if (reqIndex != -1) {
      final approvedReq = _requests[reqIndex].copyWith(
        status: RequestApplicationStatus.approved,
      );
      _requests[reqIndex] = approvedReq;

      // Update item status to Reserved and attach selected requester
      updateItemStatus(
        approvedReq.itemId,
        ItemStatus.reserved,
        selectedRequesterId: approvedReq.requesterId,
      );

      // Reject all other applications for this item
      for (int i = 0; i < _requests.length; i++) {
        if (_requests[i].itemId == approvedReq.itemId && _requests[i].id != requestId) {
          _requests[i] = _requests[i].copyWith(
            status: RequestApplicationStatus.rejected,
          );
        }
      }
    }
  }

  void removeReportedItem(String itemId) {
    _items.removeWhere((item) => item.id == itemId);
  }
}
