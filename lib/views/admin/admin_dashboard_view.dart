import 'package:flutter/material.dart';
import '../../controllers/admin_controller.dart';

class AdminDashboardView extends StatelessWidget {
  final AdminController adminController;

  const AdminDashboardView({super.key, required this.adminController});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: adminController,
      builder: (context, _) {
        final reports = adminController.reports;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Admin Moderation Dashboard'),
            backgroundColor: Colors.indigo,
            foregroundColor: Colors.white,
          ),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.indigo[50],
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.indigo.shade200),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.shield, color: Colors.indigo, size: 28),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Platform Safety & Content Moderation',
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                            ),
                            Text(
                              'Review reported items and uphold anti-reselling community standards.',
                              style: TextStyle(fontSize: 12, color: Colors.indigo[900]),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                Text(
                  'Reported Listings (${reports.length})',
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 8),

                Expanded(
                  child: reports.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.check_circle_outline, size: 64, color: Colors.green),
                              const SizedBox(height: 12),
                              Text(
                                'No active reports. Community is clean!',
                                style: TextStyle(fontSize: 15, color: Colors.grey[700]),
                              ),
                            ],
                          ),
                        )
                      : ListView.builder(
                          itemCount: reports.length,
                          itemBuilder: (context, index) {
                            final rep = reports[index];

                            return Card(
                              elevation: 2,
                              margin: const EdgeInsets.only(bottom: 12),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              child: Padding(
                                padding: const EdgeInsets.all(14),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        const Icon(Icons.warning, color: Colors.amber),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Text(
                                            rep.itemTitle,
                                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      'Report Reason: "${rep.reason}"',
                                      style: const TextStyle(fontSize: 13, color: Colors.red),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Reported by ${rep.reportedBy} at ${rep.reportedAt.hour}:${rep.reportedAt.minute}',
                                      style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                                    ),
                                    const SizedBox(height: 12),

                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        OutlinedButton(
                                          onPressed: () {
                                            adminController.dismissReport(rep.id);
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              const SnackBar(content: Text('Report dismissed.')),
                                            );
                                          },
                                          child: const Text('Dismiss Report'),
                                        ),
                                        const SizedBox(width: 8),
                                        ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Colors.red,
                                            foregroundColor: Colors.white,
                                          ),
                                          onPressed: () {
                                            adminController.removeItemByAdmin(rep.id, rep.itemId);
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              const SnackBar(content: Text('Listing removed by Admin.')),
                                            );
                                          },
                                          child: const Text('Remove Listing'),
                                        ),
                                      ],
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
