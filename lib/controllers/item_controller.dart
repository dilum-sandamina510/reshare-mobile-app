import 'package:flutter/material.dart';
import '../models/item_model.dart';
import '../repositories/item_repository.dart';
import '../repositories/user_repository.dart';

class ItemController extends ChangeNotifier {
  final ItemRepository itemRepository;
  final UserRepository userRepository;

  ItemController({
    required this.itemRepository,
    required this.userRepository,
  });

  String _searchQuery = '';
  String _selectedCategory = 'All Categories';
  String _selectedDistrict = 'All Districts';
  ItemType? _filterType; // null for All, giveAway or request
  bool _isMapView = false;

  String get searchQuery => _searchQuery;
  String get selectedCategory => _selectedCategory;
  String get selectedDistrict => _selectedDistrict;
  ItemType? get filterType => _filterType;
  bool get isMapView => _isMapView;

  List<ItemModel> get filteredItems {
    return itemRepository.filterItems(
      query: _searchQuery,
      category: _selectedCategory,
      district: _selectedDistrict,
      type: _filterType,
    );
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setSelectedCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void setSelectedDistrict(String district) {
    _selectedDistrict = district;
    notifyListeners();
  }

  void setFilterType(ItemType? type) {
    _filterType = type;
    notifyListeners();
  }

  void toggleMapView() {
    _isMapView = !_isMapView;
    notifyListeners();
  }

  void createGiveAwayItem({
    required String title,
    required String description,
    required String category,
    required ItemCondition condition,
    required String district,
    required String city,
    required List<String> imageUrls,
    required List<PickupMethod> pickupMethods,
  }) {
    final currentUser = userRepository.currentUser;
    final newItem = ItemModel(
      id: 'item_${DateTime.now().millisecondsSinceEpoch}',
      title: title,
      description: description,
      category: category,
      type: ItemType.giveAway,
      condition: condition,
      status: ItemStatus.available,
      ownerId: currentUser.id,
      ownerName: currentUser.name,
      ownerPhone: currentUser.phone,
      ownerRating: currentUser.rating,
      district: district,
      city: city,
      imageUrls: imageUrls.isEmpty
          ? ['https://images.unsplash.com/photo-1532622724790-00c02936016b?auto=format&fit=crop&w=600&q=80']
          : imageUrls,
      pickupMethods: pickupMethods,
      createdAt: DateTime.now(),
    );

    itemRepository.addItem(newItem);
    userRepository.incrementDonations();
    notifyListeners();
  }

  void createItemRequest({
    required String title,
    required String description,
    required String reason,
    required String category,
    required String district,
    required String city,
  }) {
    final currentUser = userRepository.currentUser;
    final newRequest = ItemModel(
      id: 'req_${DateTime.now().millisecondsSinceEpoch}',
      title: title,
      description: description,
      category: category,
      type: ItemType.request,
      condition: ItemCondition.good,
      status: ItemStatus.available,
      ownerId: currentUser.id,
      ownerName: currentUser.name,
      ownerPhone: currentUser.phone,
      ownerRating: currentUser.rating,
      district: district,
      city: city,
      imageUrls: [
        'https://images.unsplash.com/photo-1456513080510-7bf3a84b82f8?auto=format&fit=crop&w=600&q=80'
      ],
      pickupMethods: [PickupMethod.directHandover, PickupMethod.courierDelivery],
      createdAt: DateTime.now(),
      requestReason: reason,
    );

    itemRepository.addItem(newRequest);
    notifyListeners();
  }

  void submitRequestForGiveAway({
    required ItemModel item,
    required String reason,
    required bool antiResellAgreed,
  }) {
    final currentUser = userRepository.currentUser;
    itemRepository.submitRequestForGiveAway(
      itemId: item.id,
      itemTitle: item.title,
      requesterId: currentUser.id,
      requesterName: currentUser.name,
      requesterPhone: currentUser.phone,
      requesterRating: currentUser.rating,
      reason: reason,
      antiResellAgreed: antiResellAgreed,
    );
    notifyListeners();
  }
}
