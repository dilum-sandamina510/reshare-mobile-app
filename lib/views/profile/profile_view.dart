import 'package:flutter/material.dart';
import '../../controllers/item_controller.dart';
import '../../controllers/admin_controller.dart';
import '../../repositories/user_repository.dart';
import '../../services/localization_service.dart';
import '../../widgets/badge_chip.dart';
import '../../widgets/language_selector_widget.dart';
import '../admin/admin_dashboard_view.dart';
import '../settings/language_selection_view.dart';

class ProfileView extends StatelessWidget {
  final UserRepository userRepository;
  final ItemController itemController;
  final AdminController adminController;

  const ProfileView({
    super.key,
    required this.userRepository,
    required this.itemController,
    required this.adminController,
  });

  @override
  Widget build(BuildContext context) {
    final user = userRepository.currentUser;
    final reviews = userRepository.reviews;
    final loc = LocalizationService.instance;

    return Scaffold(
      appBar: AppBar(
        title: Text(loc.getText('myProfile')),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: LanguageSelectorWidget(),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User Header Card
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 32,
                          backgroundColor: Colors.teal[100],
                          child: Text(
                            user.name[0],
                            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.teal),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                user.name,
                                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 2),
                              Row(
                                children: [
                                  const Icon(Icons.verified_user, color: Colors.green, size: 16),
                                  const SizedBox(width: 4),
                                  Text(
                                    'OTP Verified: ${user.phone}',
                                    style: TextStyle(fontSize: 12, color: Colors.grey[700]),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 2),
                              Row(
                                children: [
                                  const Icon(Icons.location_on, color: Colors.grey, size: 16),
                                  const SizedBox(width: 2),
                                  Text(
                                    '${user.city}, ${user.district}',
                                    style: TextStyle(fontSize: 12, color: Colors.grey[700]),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    const Divider(),
                    const SizedBox(height: 8),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          children: [
                            Text(
                              '${user.itemsDonated}',
                              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.teal),
                            ),
                            const Text('Donated', style: TextStyle(fontSize: 12, color: Colors.grey)),
                          ],
                        ),
                        Column(
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.star, size: 16, color: Colors.amber),
                                Text(
                                  user.rating.toStringAsFixed(1),
                                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                            Text('${user.reviewCount} Reviews', style: const TextStyle(fontSize: 12, color: Colors.grey)),
                          ],
                        ),
                        Column(
                          children: [
                            BadgeChip(badgeLevel: user.badgeLevel, showTitle: false),
                            const SizedBox(height: 2),
                            const Text('Badge Level', style: TextStyle(fontSize: 12, color: Colors.grey)),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Settings & Preferences Section
            const Text(
              'Settings & Options',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),

            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.language, color: Color(0xFF65B32E)),
                    title: const Text('Application Language'),
                    subtitle: Text('Current: ${loc.currentLanguage.displayName}'),
                    trailing: const LanguageSelectorWidget(),
                    onTap: () => LanguageSelectionView.show(context),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.admin_panel_settings, color: Colors.indigo),
                    title: const Text('Admin Moderation Dashboard'),
                    subtitle: const Text('Manage reported items & platform integrity'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AdminDashboardView(
                            adminController: adminController,
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // User Ratings & Reviews Section
            Row(
              children: [
                const Icon(Icons.rate_review, color: Colors.teal, size: 20),
                const SizedBox(width: 8),
                const Text(
                  'Community Reviews',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ],
            ),
            const SizedBox(height: 8),

            reviews.isEmpty
                ? const Text('No reviews received yet.')
                : ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: reviews.length,
                    itemBuilder: (context, index) {
                      final rev = reviews[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    rev.reviewerName,
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                                  ),
                                  const Spacer(),
                                  Row(
                                    children: List.generate(
                                      5,
                                      (i) => Icon(
                                        i < rev.rating ? Icons.star : Icons.star_border,
                                        size: 14,
                                        color: Colors.amber,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                rev.comment,
                                style: TextStyle(fontSize: 13, color: Colors.grey[800]),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ],
        ),
      ),
    );
  }
}
