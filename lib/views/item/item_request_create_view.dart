import 'package:flutter/material.dart';
import '../../controllers/item_controller.dart';
import '../../services/localization_service.dart';
import '../../services/mock_data_service.dart';

class ItemRequestCreateView extends StatefulWidget {
  final ItemController itemController;

  const ItemRequestCreateView({super.key, required this.itemController});

  @override
  State<ItemRequestCreateView> createState() => _ItemRequestCreateViewState();
}

class _ItemRequestCreateViewState extends State<ItemRequestCreateView> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _reasonController = TextEditingController();
  final TextEditingController _cityController = TextEditingController(text: 'Dehiwala');

  String _selectedCategory = MockDataService.categories[1];
  String _selectedDistrict = 'Colombo';
  bool _antiResellAgreed = false;
  String? _antiResellError;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _reasonController.dispose();
    _cityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationService.instance;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Post an Item Request'),
        backgroundColor: Colors.amber[800],
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                controller: _titleController,
                decoration: InputDecoration(
                  labelText: 'Item Needed *',
                  hintText: 'e.g. Grade 10 Science Textbook',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                ),
                validator: (val) => (val == null || val.trim().isEmpty) ? 'Please specify what item you need' : null,
              ),
              const SizedBox(height: 14),

              TextFormField(
                controller: _descriptionController,
                maxLines: 2,
                decoration: InputDecoration(
                  labelText: 'Item Description & Details *',
                  hintText: 'Specify subject, version, size, etc.',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                ),
                validator: (val) => (val == null || val.trim().isEmpty) ? 'Please enter description' : null,
              ),
              const SizedBox(height: 14),

              TextFormField(
                controller: _reasonController,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: 'Reason Why You Need It *',
                  hintText: 'Explain your situation so donors can understand and assist...',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                ),
                validator: (val) => (val == null || val.trim().length < 10) ? 'Please state a clear reason (min 10 characters)' : null,
              ),
              const SizedBox(height: 14),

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
                ],
              ),
              const SizedBox(height: 14),

              TextFormField(
                controller: _cityController,
                decoration: InputDecoration(
                  labelText: 'City / Town',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                ),
                validator: (val) => (val == null || val.trim().isEmpty) ? 'Enter city' : null,
              ),
              const SizedBox(height: 20),

              // Anti-Resell Declaration Box
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.amber[50],
                  border: Border.all(color: Colors.amber[800]!),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.security, color: Colors.amber, size: 22),
                        const SizedBox(width: 8),
                        Text(
                          loc.getText('antiResellDeclarationTitle'),
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      loc.getText('antiResellDeclarationText'),
                      style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black87),
                    ),
                    CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      activeColor: Colors.amber[900],
                      title: const Text(
                        'I declare that this item will not be resold for financial gain.',
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                      ),
                      value: _antiResellAgreed,
                      onChanged: (val) {
                        setState(() {
                          _antiResellAgreed = val ?? false;
                          _antiResellError = null;
                        });
                      },
                    ),
                  ],
                ),
              ),

              if (_antiResellError != null)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    _antiResellError!,
                    style: const TextStyle(color: Colors.red, fontSize: 12),
                  ),
                ),

              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber[800],
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  icon: const Icon(Icons.send),
                  label: const Text(
                    'Publish Item Request',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  onPressed: () {
                    if (!_antiResellAgreed) {
                      setState(() {
                        _antiResellError = 'You must agree to the Anti-Resell Declaration.';
                      });
                      return;
                    }

                    if (_formKey.currentState!.validate()) {
                      widget.itemController.createItemRequest(
                        title: _titleController.text.trim(),
                        description: _descriptionController.text.trim(),
                        reason: _reasonController.text.trim(),
                        category: _selectedCategory,
                        district: _selectedDistrict,
                        city: _cityController.text.trim(),
                      );

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Item request posted successfully!')),
                      );

                      Navigator.pop(context);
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
