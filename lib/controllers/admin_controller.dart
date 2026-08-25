import 'package:flutter/material.dart';
import '../repositories/item_repository.dart';

class AdminReportModel {
  final String id;
  final String itemId;
  final String itemTitle;
  final String reportedBy;
  final String reason;
  final DateTime reportedAt;

  AdminReportModel({
    required this.id,
    required this.itemId,
    required this.itemTitle,
    required this.reportedBy,
    required this.reason,
    required this.reportedAt,
  });
}

class AdminController extends ChangeNotifier {
  final ItemRepository itemRepository;

  AdminController({required this.itemRepository});

  final List<AdminReportModel> _reports = [
    AdminReportModel(
      id: 'rep_1',
      itemId: 'item_104',
      itemTitle: 'Used Working Scientific Calculator (fx-991ES Plus)',
      reportedBy: 'User_491',
      reason: 'User suspicious of commercial reselling intent',
      reportedAt: DateTime.now().subtract(const Duration(hours: 5)),
    ),
  ];

  List<AdminReportModel> get reports => List.unmodifiable(_reports);

  void reportItem({
    required String itemId,
    required String itemTitle,
    required String reason,
  }) {
    _reports.add(
      AdminReportModel(
        id: 'rep_${DateTime.now().millisecondsSinceEpoch}',
        itemId: itemId,
        itemTitle: itemTitle,
        reportedBy: 'Current User',
        reason: reason,
        reportedAt: DateTime.now(),
      ),
    );
    notifyListeners();
  }

  void dismissReport(String reportId) {
    _reports.removeWhere((r) => r.id == reportId);
    notifyListeners();
  }

  void removeItemByAdmin(String reportId, String itemId) {
    itemRepository.removeReportedItem(itemId);
    dismissReport(reportId);
  }
}
