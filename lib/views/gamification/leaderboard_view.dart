import 'package:flutter/material.dart';
import '../../controllers/leaderboard_controller.dart';
import '../../models/user_model.dart';
import '../../services/localization_service.dart';
import '../../widgets/badge_chip.dart';

class LeaderboardView extends StatelessWidget {
  final LeaderboardController leaderboardController;

  const LeaderboardView({super.key, required this.leaderboardController});

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationService.instance;

    return ListenableBuilder(
      listenable: leaderboardController,
      builder: (context, _) {
        final topDonators = leaderboardController.topDonators;
        final currentUser = leaderboardController.currentUser;
        final currentRank = leaderboardController.currentUserRank;

        return Scaffold(
          appBar: AppBar(
            title: Text(loc.getText('topDonatorsLeaderboard')),
            backgroundColor: Colors.teal,
            foregroundColor: Colors.white,
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Current User Progress Header Banner
                Card(
                  elevation: 3,
                  color: Colors.teal[700],
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 28,
                          backgroundColor: Colors.white,
                          child: Text(
                            '#$currentRank',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: Colors.teal,
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                currentUser.name,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  BadgeChip(badgeLevel: currentUser.badgeLevel, showTitle: true),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                '${currentUser.itemsDonated} items donated to the community',
                                style: const TextStyle(color: Colors.white70, fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Gamification Levels & Badges Breakdown Card
                const Text(
                  'Community Badge Levels',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 8),
                Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      children: BadgeLevel.values.map((level) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: Row(
                            children: [
                              BadgeChip(badgeLevel: level, showTitle: false),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  level.title,
                                  style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                                ),
                              ),
                              Text(
                                '${level.minDonations}+ Donated',
                                style: TextStyle(color: Colors.grey[700], fontSize: 12, fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Monthly Top Donators Ranking Table
                Row(
                  children: [
                    const Icon(Icons.emoji_events, color: Colors.amber, size: 22),
                    const SizedBox(width: 8),
                    const Text(
                      'Monthly Top Contributors',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: topDonators.length,
                  itemBuilder: (context, index) {
                    final user = topDonators[index];
                    final rank = index + 1;

                    Color? rankBgColor;
                    if (rank == 1) rankBgColor = Colors.amber[100];
                    if (rank == 2) rankBgColor = Colors.grey[300];
                    if (rank == 3) rankBgColor = Colors.brown[100];

                    return Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      elevation: rank <= 3 ? 2 : 1,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: rankBgColor ?? Colors.teal[50],
                          child: Text(
                            '$rank',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: rank <= 3 ? Colors.black87 : Colors.teal,
                            ),
                          ),
                        ),
                        title: Text(
                          user.name,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                        subtitle: Row(
                          children: [
                            Text('${user.city}, ${user.district}'),
                            const SizedBox(width: 8),
                            const Icon(Icons.star, size: 12, color: Colors.amber),
                            Text('${user.rating}'),
                          ],
                        ),
                        trailing: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.teal[50],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            '${user.itemsDonated} items',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.teal,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
