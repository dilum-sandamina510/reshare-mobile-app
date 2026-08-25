import 'package:flutter/material.dart';
import '../services/localization_service.dart';

class LanguageSelectorWidget extends StatelessWidget {
  const LanguageSelectorWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationService.instance;

    return ListenableBuilder(
      listenable: loc,
      builder: (context, _) {
        return PopupMenuButton<AppLanguage>(
          initialValue: loc.currentLanguage,
          tooltip: 'Select Language',
          onSelected: (AppLanguage lang) {
            loc.setLanguage(lang);
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withAlpha(200),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.teal.shade300),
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
                    color: Colors.teal,
                  ),
                ),
                const Icon(Icons.arrow_drop_down, color: Colors.teal, size: 18),
              ],
            ),
          ),
          itemBuilder: (BuildContext context) {
            return AppLanguage.values.map((AppLanguage lang) {
              return PopupMenuItem<AppLanguage>(
                value: lang,
                child: Row(
                  children: [
                    Text(lang.flag, style: const TextStyle(fontSize: 18)),
                    const SizedBox(width: 8),
                    Text(
                      lang.displayName,
                      style: TextStyle(
                        fontWeight: loc.currentLanguage == lang
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              );
            }).toList();
          },
        );
      },
    );
  }
}
