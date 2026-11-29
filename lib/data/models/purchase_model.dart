import 'installment_model.dart';

class PurchaseModel {
  final String id;
  final String storeId;
  final String storeName;
  final String item;
  final double amount;
  String category;
  final String planType; // 'pay_in_4', 'monthly_installments', 'pay_in_30', 'pay_in_full'
  String status; // 'active', 'upcoming', 'overdue', 'paid', 'returned'
  final String? deliveryTracking;
  final String? carrier;
  bool isHidden;
  final DateTime createdAt;
  final List<InstallmentModel> installments;
  final double cashbackEarned;

  PurchaseModel({
    required this.id,
    required this.storeId,
    required this.storeName,
    required this.item,
    required this.amount,
    required this.category,
    required this.planType,
    required this.status,
    this.deliveryTracking,
    this.carrier,
    this.isHidden = false,
    required this.createdAt,
    required this.installments,
    required this.cashbackEarned,
  });

  double get remainingBalance {
    if (status == 'paid' || status == 'returned') return 0.0;
    return installments
        .where((i) => i.status != 'paid')
        .fold(0.0, (sum, i) => sum + i.amount);
  }

  InstallmentModel? get nextDueInstallment {
    final pending = installments.where((i) => i.status != 'paid').toList();
    if (pending.isEmpty) return null;
    pending.sort((a, b) => a.dueDate.compareTo(b.dueDate));
    return pending.first;
  }
}
