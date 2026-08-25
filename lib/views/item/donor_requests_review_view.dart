import 'package:flutter/material.dart';
import '../../controllers/donor_selection_controller.dart';
import '../../controllers/chat_controller.dart';
import '../../models/item_model.dart';
import '../../models/item_request_model.dart';
import '../chat/chat_view.dart';

class DonorRequestsReviewView extends StatelessWidget {
  final ItemModel item;
  final DonorSelectionController donorSelectionController;
  final ChatController chatController;

  const DonorRequestsReviewView({
    super.key,
    required this.item,
    required this.donorSelectionController,
    required this.chatController,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: donorSelectionController,
      builder: (context, _) {
        final requests = donorSelectionController.getRequestsForItem(item.id);

        return Scaffold(
          appBar: AppBar(
            title: const Text('Requester Applications'),
            backgroundColor: Colors.teal,
            foregroundColor: Colors.white,
          ),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Item Info Header
                Card(
                  color: Colors.teal[50],
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        const Icon(Icons.inventory_2, color: Colors.teal, size: 28),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.title,
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                              ),
                              Text(
                                '${requests.length} applicants waiting for donor selection',
                                style: TextStyle(fontSize: 12, color: Colors.grey[700]),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                const Text(
                  'Review Stated Reasons & Select Recipient:',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
                const SizedBox(height: 8),

                Expanded(
                  child: requests.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.inbox, size: 48, color: Colors.grey),
                              const SizedBox(height: 8),
                              Text(
                                'No applications submitted for this item yet.',
                                style: TextStyle(color: Colors.grey[700]),
                              ),
                            ],
                          ),
                        )
                      : ListView.builder(
                          itemCount: requests.length,
                          itemBuilder: (context, index) {
                            final req = requests[index];
                            final isApproved = req.status == RequestApplicationStatus.approved;

                            return Card(
                              elevation: 2,
                              margin: const EdgeInsets.only(bottom: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                                side: BorderSide(
                                  color: isApproved ? Colors.green : Colors.grey.shade300,
                                  width: isApproved ? 2 : 1,
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(14),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        CircleAvatar(
                                          backgroundColor: Colors.teal,
                                          radius: 18,
                                          child: Text(
                                            req.requesterName[0],
                                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                req.requesterName,
                                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                                              ),
                                              Row(
                                                children: [
                                                  const Icon(Icons.star, size: 14, color: Colors.amber),
                                                  Text(
                                                    '${req.requesterRating} Rating',
                                                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                        if (isApproved)
                                          Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                            decoration: BoxDecoration(
                                              color: Colors.green[100],
                                              borderRadius: BorderRadius.circular(12),
                                            ),
                                            child: const Text(
                                              'SELECTED',
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color: Colors.green,
                                                fontSize: 11,
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),
                                    const SizedBox(height: 10),

                                    // Reason Box
                                    const Text(
                                      'Stated Reason:',
                                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.teal),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      '"${req.reason}"',
                                      style: const TextStyle(fontSize: 13, fontStyle: FontStyle.italic),
                                    ),
                                    const SizedBox(height: 8),

                                    Row(
                                      children: [
                                        const Icon(Icons.verified, size: 14, color: Colors.green),
                                        const SizedBox(width: 4),
                                        Text(
                                          'Anti-Resell Declaration Confirmed',
                                          style: TextStyle(fontSize: 11, color: Colors.green[800], fontWeight: FontWeight.w500),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 12),

                                    if (!isApproved)
                                      SizedBox(
                                        width: double.infinity,
                                        child: ElevatedButton.icon(
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Colors.teal,
                                            foregroundColor: Colors.white,
                                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                          ),
                                          icon: const Icon(Icons.check_circle, size: 18),
                                          label: const Text('Approve & Select This Requester'),
                                          onPressed: () {
                                            donorSelectionController.approveRequester(
                                              request: req,
                                              item: item,
                                            );

                                            ScaffoldMessenger.of(context).showSnackBar(
                                              SnackBar(content: Text('Selected ${req.requesterName}! In-App chat unlocked.')),
                                            );

                                            // Open chat directly
                                            final conv = chatController.chatRepository.getOrCreateConversation(
                                              itemId: item.id,
                                              itemTitle: item.title,
                                              donorId: item.ownerId,
                                              donorName: item.ownerName,
                                              requesterId: req.requesterId,
                                              requesterName: req.requesterName,
                                            );

                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) => ChatDetailView(
                                                  conversation: conv,
                                                  chatController: chatController,
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
