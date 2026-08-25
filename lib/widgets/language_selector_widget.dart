import 'package:flutter/material.dart';
import '../services/localization_service.dart';
import '../views/settings/language_selection_view.dart';

class LanguageSelectorWidget extends StatelessWidget {
  const LanguageSelectorWidget({super.key});

  static const brandGreen = Color(0xFF65B32E);

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationService.instance;

    return ListenableBuilder(
      listenable: loc,
      builder: (context, _) {
        return GestureDetector(
          onTap: () => LanguageSelectionView.show(context),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFF3F8F0),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: brandGreen, width: 1.2),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  loc.currentLanguage.flag,
                  style: const TextStyle(fontSize: 16),
                ),
                const SizedBox(width: 4),
                Text(
                  loc.currentLanguage.displayName,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                    color: Color(0xFF26520A),
                  ),
                ),
                const Icon(Icons.arrow_drop_down, color: Color(0xFF26520A), size: 18),
              ],
            ),
          ),
        );
      },
    );
  }
}
