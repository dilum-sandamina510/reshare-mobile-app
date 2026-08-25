import 'package:flutter/material.dart';
import '../models/user_model.dart';

class BadgeChip extends StatelessWidget {
  final BadgeLevel badgeLevel;
  final bool showTitle;

  const BadgeChip({
    super.key,
    required this.badgeLevel,
    this.showTitle = true,
  });

  @override
  Widget build(BuildContext context) {
    Color badgeColor;
    IconData icon;

    switch (badgeLevel) {
      case BadgeLevel.bronze:
        badgeColor = const Color(0xFFCD7F32);
        icon = Icons.workspace_premium;
        break;
      case BadgeLevel.silver:
        badgeColor = const Color(0xFFC0C0C0);
        icon = Icons.military_tech;
        break;
      case BadgeLevel.gold:
        badgeColor = const Color(0xFFFFD700);
        icon = Icons.stars;
        break;
      case BadgeLevel.platinum:
        badgeColor = const Color(0xFFE5E4E2);
        icon = Icons.emoji_events;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: badgeColor.withAlpha(50),
        border: Border.all(color: badgeColor, width: 1.5),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: badgeColor == const Color(0xFFE5E4E2) ? Colors.blueGrey : badgeColor),
          const SizedBox(width: 4),
          Text(
            badgeLevel.label,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 12,
              color: badgeColor == const Color(0xFFE5E4E2) ? Colors.blueGrey[900] : badgeColor,
            ),
          ),
          if (showTitle) ...[
            const SizedBox(width: 4),
            Text(
              '(${badgeLevel.title})',
              style: TextStyle(
                fontSize: 11,
                color: Colors.grey[700],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
