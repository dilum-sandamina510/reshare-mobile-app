import 'package:flutter/material.dart';
import '../services/localization_service.dart';

class AntiResellDialog extends StatefulWidget {
  final String itemTitle;
  final Function(String reason) onConfirm;

  const AntiResellDialog({
    super.key,
    required this.itemTitle,
    required this.onConfirm,
  });

  @override
  State<AntiResellDialog> createState() => _AntiResellDialogState();
}

class _AntiResellDialogState extends State<AntiResellDialog> {
  final TextEditingController _reasonController = TextEditingController();
  bool _isAgreed = false;
  String? _errorText;

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationService.instance;

    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Row(
        children: [
          const Icon(Icons.gavel, color: Colors.teal),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              loc.getText('antiResellDeclarationTitle'),
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Requesting item: "${widget.itemTitle}"',
              style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.teal),
            ),
            const SizedBox(height: 12),

            // Stated Reason Input
            const Text(
              'Why do you need this item? (Shown to donor):',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
            ),
            const SizedBox(height: 6),
            TextField(
              controller: _reasonController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'e.g. Preparing for A/L exams, or family in need...',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                filled: true,
                fillColor: Colors.grey[100],
                contentPadding: const EdgeInsets.all(10),
              ),
            ),
            const SizedBox(height: 12),

            // Declaration Box
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.amber[50],
                border: Border.all(color: Colors.amber[800]!),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(Icons.info_outline, color: Colors.amber, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      loc.getText('antiResellDeclarationText'),
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),

            // Checkbox Agreement
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              activeColor: Colors.teal,
              value: _isAgreed,
              onChanged: (val) {
                setState(() {
                  _isAgreed = val ?? false;
                });
              },
              title: const Text(
                'I agree to the Anti-Resell Policy of ReShare.',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
              ),
            ),

            if (_errorText != null)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  _errorText!,
                  style: const TextStyle(color: Colors.red, fontSize: 12),
                ),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.teal,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          onPressed: () {
            if (_reasonController.text.trim().length < 10) {
              setState(() {
                _errorText = 'Please enter a detailed reason (at least 10 characters).';
              });
              return;
            }
            if (!_isAgreed) {
              setState(() {
                _errorText = 'You must confirm the anti-resell declaration.';
              });
              return;
            }

            widget.onConfirm(_reasonController.text.trim());
            Navigator.pop(context);
          },
          child: const Text('Submit Request'),
        ),
      ],
    );
  }
}
