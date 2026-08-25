import 'package:flutter/material.dart';
import '../../controllers/item_controller.dart';
import '../../controllers/donor_selection_controller.dart';
import '../../controllers/chat_controller.dart';
import '../../models/item_model.dart';
import '../../repositories/user_repository.dart';
import '../../services/localization_service.dart';
import '../../services/mock_data_service.dart';
import '../../widgets/item_card.dart';
import '../../widgets/language_selector_widget.dart';
import '../item/item_detail_view.dart';
import '../item/item_request_create_view.dart';

class FeedView extends StatelessWidget {
  final ItemController itemController;
  final UserRepository userRepository;
  final DonorSelectionController donorSelectionController;
  final ChatController chatController;

  const FeedView({
    super.key,
    required this.itemController,
    required this.userRepository,
    required this.donorSelectionController,
    required this.chatController,
  });

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationService.instance;

    return ListenableBuilder(
      listenable: itemController,
      builder: (context, _) {
        final items = itemController.filteredItems;

        return Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 1,
            title: Row(
              children: [
                const Icon(Icons.recycling, color: Colors.teal, size: 28),
                const SizedBox(width: 8),
                Text(
                  loc.getText('appTitle'),
                  style: const TextStyle(
                    color: Colors.teal,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ],
            ),
            actions: [
              IconButton(
                icon: Icon(
                  itemController.isMapView ? Icons.list : Icons.map_outlined,
                  color: Colors.teal,
                ),
                tooltip: itemController.isMapView ? 'List View' : 'Map View',
                onPressed: () => itemController.toggleMapView(),
              ),
              const Padding(
                padding: EdgeInsets.only(right: 8),
                child: LanguageSelectorWidget(),
              ),
            ],
          ),
          body: Column(
            children: [
              // Search & Filter Header Box
              Container(
                color: Colors.teal[50],
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: Column(
                  children: [
                    // Search Input
                    TextField(
                      onChanged: (val) => itemController.setSearchQuery(val),
                      decoration: InputDecoration(
                        hintText: loc.getText('searchPlaceholder'),
                        prefixIcon: const Icon(Icons.search, color: Colors.teal),
                        fillColor: Colors.white,
                        filled: true,
                        contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),

                    // District Selector & Request Post Button Row
                    Row(
                      children: [
                        const Icon(Icons.location_on, color: Colors.teal, size: 18),
                        const SizedBox(width: 4),
                        const Text(
                          'District: ',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                        ),
                        DropdownButton<String>(
                          value: itemController.selectedDistrict,
                          underline: const SizedBox(),
                          icon: const Icon(Icons.arrow_drop_down, color: Colors.teal),
                          style: const TextStyle(color: Colors.teal, fontWeight: FontWeight.bold, fontSize: 13),
                          onChanged: (String? newValue) {
                            if (newValue != null) {
                              itemController.setSelectedDistrict(newValue);
                            }
                          },
                          items: MockDataService.districts.map<DropdownMenuItem<String>>((String district) {
                            return DropdownMenuItem<String>(
                              value: district,
                              child: Text(district),
                            );
                          }).toList(),
                        ),
                        const Spacer(),
                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.amber[800],
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          ),
                          icon: const Icon(Icons.add_comment, size: 16),
                          label: const Text(
                            'Request Item',
                            style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ItemRequestCreateView(
                                  itemController: itemController,
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Filter Type Tabs (All, Give Away, Request)
              Container(
                color: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: Row(
                  children: [
                    FilterChip(
                      selected: itemController.filterType == null,
                      label: const Text('All Posts'),
                      selectedColor: Colors.teal[100],
                      onSelected: (_) => itemController.setFilterType(null),
                    ),
                    const SizedBox(width: 8),
                    FilterChip(
                      selected: itemController.filterType == ItemType.giveAway,
                      label: Text(loc.getText('giveAway')),
                      selectedColor: Colors.teal[200],
                      onSelected: (_) => itemController.setFilterType(ItemType.giveAway),
                    ),
                    const SizedBox(width: 8),
                    FilterChip(
                      selected: itemController.filterType == ItemType.request,
                      label: Text(loc.getText('itemRequests')),
                      selectedColor: Colors.amber[200],
                      onSelected: (_) => itemController.setFilterType(ItemType.request),
                    ),
                  ],
                ),
              ),

              // Categories Horizontal Scrollable List
              SizedBox(
                height: 44,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemCount: MockDataService.categories.length,
                  itemBuilder: (context, index) {
                    final cat = MockDataService.categories[index];
                    final isSelected = itemController.selectedCategory == cat;
                    return Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: ChoiceChip(
                        label: Text(cat),
                        selected: isSelected,
                        selectedColor: Colors.teal,
                        labelStyle: TextStyle(
                          color: isSelected ? Colors.white : Colors.black87,
                          fontSize: 12,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                        onSelected: (_) => itemController.setSelectedCategory(cat),
                      ),
                    );
                  },
                ),
              ),

              const Divider(height: 1),

              // Feed Content (List view vs Map view mock)
              Expanded(
                child: itemController.isMapView
                    ? Container(
                        color: Colors.teal[50],
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.map, size: 64, color: Colors.teal),
                              const SizedBox(height: 12),
                              Text(
                                'Nearby Item Map (${items.length} items near ${itemController.selectedDistrict})',
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                              ),
                              const SizedBox(height: 8),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 32),
                                child: Text(
                                  'Showing pin locations for donations in ${itemController.selectedDistrict}. Tap pins to view handover details.',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(color: Colors.grey[700], fontSize: 13),
                                ),
                              ),
                              const SizedBox(height: 16),
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(backgroundColor: Colors.teal, foregroundColor: Colors.white),
                                onPressed: () => itemController.toggleMapView(),
                                child: const Text('Switch to List View'),
                              ),
                            ],
                          ),
                        ),
                      )
                    : items.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.search_off, size: 48, color: Colors.grey),
                                const SizedBox(height: 8),
                                Text(
                                  'No items found matching your filters.',
                                  style: TextStyle(color: Colors.grey[700]),
                                ),
                              ],
                            ),
                          )
                        : ListView.builder(
                            itemCount: items.length,
                            itemBuilder: (context, index) {
                              final item = items[index];
                              return ItemCard(
                                item: item,
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => ItemDetailView(
                                        item: item,
                                        itemController: itemController,
                                        userRepository: userRepository,
                                        donorSelectionController: donorSelectionController,
                                        chatController: chatController,
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                          ),
              ),
            ],
          ),
        );
      },
    );
  }
}
