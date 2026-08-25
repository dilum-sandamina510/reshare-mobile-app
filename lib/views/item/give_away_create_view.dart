import 'package:flutter/material.dart';
import '../../controllers/item_controller.dart';
import '../../models/item_model.dart';
import '../../services/mock_data_service.dart';

class GiveAwayCreateView extends StatefulWidget {
  final ItemController itemController;
  final VoidCallback onSuccess;

  const GiveAwayCreateView({
    super.key,
    required this.itemController,
    required this.onSuccess,
  });

  @override
  State<GiveAwayCreateView> createState() => _GiveAwayCreateViewState();
}

class _GiveAwayCreateViewState extends State<GiveAwayCreateView> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _cityController = TextEditingController(text: 'Dehiwala');

  ItemCondition _selectedCondition = ItemCondition.good;
  String _selectedCategory = MockDataService.categories[1]; // Educational Books
  String _selectedDistrict = 'Colombo';

  final Set<PickupMethod> _selectedPickupMethods = {
    PickupMethod.directHandover,
    PickupMethod.courierDelivery,
  };

  final List<String> _samplePhotoUrls = [
    'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?auto=format&fit=crop&w=600&q=80',
    'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?auto=format&fit=crop&w=600&q=80',
  ];

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _cityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Publish Give Away Item'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Photo Upload Section
              const Text(
                'Item Photos',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 100,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    // Upload button
                    InkWell(
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Mock Image Picker: Photo added!')),
                        );
                      },
                      child: Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          color: Colors.teal[50],
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.teal, style: BorderStyle.solid),
                        ),
                        child: const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.add_a_photo, color: Colors.teal, size: 28),
                            SizedBox(height: 4),
                            Text('Upload Photo', style: TextStyle(fontSize: 11, color: Colors.teal)),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    ..._samplePhotoUrls.map((url) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(url, width: 100, height: 100, fit: BoxFit.cover),
                        ),
                      );
                    }),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Title
              TextFormField(
                controller: _titleController,
                decoration: InputDecoration(
                  labelText: 'Item Title *',
                  hintText: 'e.g. Grade 11 Science Textbooks & Notes',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                ),
                validator: (val) => (val == null || val.trim().isEmpty) ? 'Please enter a title' : null,
              ),
              const SizedBox(height: 14),

              // Description
              TextFormField(
                controller: _descriptionController,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: 'Description *',
                  hintText: 'Provide details about the item state, edition, contents...',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                ),
                validator: (val) => (val == null || val.trim().isEmpty) ? 'Please enter a description' : null,
              ),
              const SizedBox(height: 14),

              // Category & Condition Row
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      initialValue: _selectedCategory,
                      decoration: InputDecoration(
                        labelText: 'Category',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      items: MockDataService.categories
                          .where((c) => c != 'All Categories')
                          .map((cat) => DropdownMenuItem(value: cat, child: Text(cat, style: const TextStyle(fontSize: 13))))
                          .toList(),
                      onChanged: (val) {
                        if (val != null) setState(() => _selectedCategory = val);
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: DropdownButtonFormField<ItemCondition>(
                      initialValue: _selectedCondition,
                      decoration: InputDecoration(
                        labelText: 'Condition',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      items: ItemCondition.values
                          .map((cond) => DropdownMenuItem(value: cond, child: Text(cond.label)))
                          .toList(),
                      onChanged: (val) {
                        if (val != null) setState(() => _selectedCondition = val);
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              // District & City
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      initialValue: _selectedDistrict,
                      decoration: InputDecoration(
                        labelText: 'District',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      items: MockDataService.districts
                          .where((d) => d != 'All Districts')
                          .map((dist) => DropdownMenuItem(value: dist, child: Text(dist, style: const TextStyle(fontSize: 13))))
                          .toList(),
                      onChanged: (val) {
                        if (val != null) setState(() => _selectedDistrict = val);
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: _cityController,
                      decoration: InputDecoration(
                        labelText: 'City / Town',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      validator: (val) => (val == null || val.trim().isEmpty) ? 'Enter city' : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Pickup & Delivery Options
              const Text(
                'Supported Pickup & Delivery Options',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
              ),
              const SizedBox(height: 6),
              ...PickupMethod.values.map((method) {
                final isChecked = _selectedPickupMethods.contains(method);
                return CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  activeColor: Colors.teal,
                  title: Text(method.label),
                  value: isChecked,
                  onChanged: (val) {
                    setState(() {
                      if (val == true) {
                        _selectedPickupMethods.add(method);
                      } else if (_selectedPickupMethods.length > 1) {
                        _selectedPickupMethods.remove(method);
                      }
                    });
                  },
                );
              }),
              const SizedBox(height: 20),

              // Submit Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  icon: const Icon(Icons.check_circle),
                  label: const Text(
                    'Publish Give Away Post',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      widget.itemController.createGiveAwayItem(
                        title: _titleController.text.trim(),
                        description: _descriptionController.text.trim(),
                        category: _selectedCategory,
                        condition: _selectedCondition,
                        district: _selectedDistrict,
                        city: _cityController.text.trim(),
                        imageUrls: _samplePhotoUrls,
                        pickupMethods: _selectedPickupMethods.toList(),
                      );

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Item successfully published!')),
                      );

                      widget.onSuccess();
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
