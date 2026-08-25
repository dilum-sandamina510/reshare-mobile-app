import 'package:flutter/material.dart';
import '../../controllers/item_controller.dart';
import '../../controllers/donor_selection_controller.dart';
import '../../controllers/chat_controller.dart';
import '../../models/item_model.dart';
import '../../repositories/user_repository.dart';
import '../../widgets/anti_resell_dialog.dart';
import 'donor_requests_review_view.dart';

class ItemDetailView extends StatelessWidget {
  final ItemModel item;
  final ItemController itemController;
  final UserRepository userRepository;
  final DonorSelectionController donorSelectionController;
  final ChatController chatController;

  const ItemDetailView({
    super.key,
    required this.item,
    required this.itemController,
    required this.userRepository,
    required this.donorSelectionController,
    required this.chatController,
  });

  @override
  Widget build(BuildContext context) {
    final isOwner = item.ownerId == userRepository.currentUser.id;
    final isGiveAway = item.type == ItemType.giveAway;

    return Scaffold(
      appBar: AppBar(
        title: Text(item.title),
        backgroundColor: isGiveAway ? Colors.teal : Colors.amber[800],
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image header
            SizedBox(
              height: 240,
              width: double.infinity,
              child: Image.network(
                item.imageUrls.first,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  color: Colors.teal[50],
                  child: const Icon(Icons.volunteer_activism, size: 64, color: Colors.teal),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title & Tags Row
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: isGiveAway ? Colors.teal[50] : Colors.amber[50],
                          border: Border.all(color: isGiveAway ? Colors.teal : Colors.amber[800]!),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          isGiveAway ? 'GIVE AWAY' : 'ITEM REQUEST',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: isGiveAway ? Colors.teal[900] : Colors.amber[900],
                            fontSize: 12,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          'Condition: ${item.condition.label}',
                          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: item.status == ItemStatus.available ? Colors.green[100] : Colors.orange[100],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          item.status.label,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: item.status == ItemStatus.available ? Colors.green[800] : Colors.orange[800],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  Text(
                    item.title,
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),

                  Row(
                    children: [
                      const Icon(Icons.category, size: 16, color: Colors.teal),
                      const SizedBox(width: 4),
                      Text(item.category, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                      const SizedBox(width: 16),
                      const Icon(Icons.location_on, size: 16, color: Colors.teal),
                      const SizedBox(width: 4),
                      Text('${item.city}, ${item.district}', style: TextStyle(color: Colors.grey[700], fontSize: 13)),
                    ],
                  ),
                  const Divider(height: 24),

                  // Description
                  const Text(
                    'Description',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    item.description,
                    style: TextStyle(fontSize: 14, color: Colors.grey[800], height: 1.4),
                  ),

                  if (item.requestReason != null) ...[
                    const SizedBox(height: 14),
                    const Text(
                      'Requester Stated Reason:',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.amber),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.amber[50],
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.amber.shade300),
                      ),
                      child: Text(
                        item.requestReason!,
                        style: const TextStyle(fontStyle: FontStyle.italic, fontSize: 13),
                      ),
                    ),
                  ],

                  const Divider(height: 24),

                  // Handover & Delivery Methods
                  const Text(
                    'Supported Transfer / Handover Options',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: item.pickupMethods.map((method) {
                      IconData icon;
                      switch (method) {
                        case PickupMethod.directHandover:
                          icon = Icons.handshake;
                          break;
                        case PickupMethod.courierDelivery:
                          icon = Icons.local_shipping;
                          break;
                        case PickupMethod.pickMeFlash:
                          icon = Icons.electric_scooter;
                          break;
                      }
                      return Chip(
                        avatar: Icon(icon, size: 16, color: Colors.teal),
                        label: Text(method.label, style: const TextStyle(fontSize: 12)),
                        backgroundColor: Colors.teal[50],
                      );
                    }).toList(),
                  ),
                  const Divider(height: 24),

                  // Owner / Donor Profile Card
                  Card(
                    color: Colors.grey[50],
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: Colors.teal,
                            child: Text(
                              item.ownerName[0],
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.ownerName,
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                                ),
                                Row(
                                  children: [
                                    const Icon(Icons.star, size: 14, color: Colors.amber),
                                    const SizedBox(width: 2),
                                    Text(
                                      '${item.ownerRating} Donor Rating',
                                      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.teal[100],
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Text(
                              'Verified Donor',
                              style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.teal),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Action Buttons
                  if (isOwner) ...[
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                        icon: const Icon(Icons.people),
                        label: const Text(
                          'Review Requester Applications',
                          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => DonorRequestsReviewView(
                                item: item,
                                donorSelectionController: donorSelectionController,
                                chatController: chatController,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ] else ...[
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isGiveAway ? Colors.teal : Colors.amber[800],
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                        icon: Icon(isGiveAway ? Icons.front_hand : Icons.volunteer_activism),
                        label: Text(
                          isGiveAway ? 'Request This Item' : 'Offer to Donate This Item',
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        onPressed: item.status != ItemStatus.available
                            ? null
                            : () {
                                showDialog(
                                  context: context,
                                  builder: (context) => AntiResellDialog(
                                    itemTitle: item.title,
                                    onConfirm: (reason) {
                                      itemController.submitRequestForGiveAway(
                                        item: item,
                                        reason: reason,
                                        antiResellAgreed: true,
                                      );

                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                          content: Text('Request submitted to donor! You will be notified when selected.'),
                                        ),
                                      );
                                    },
                                  ),
                                );
                              },
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
