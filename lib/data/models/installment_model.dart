class InstallmentModel {
  final String id;
  final String purchaseId;
  final DateTime dueDate;
  final double amount;
  String status; // 'upcoming', 'paid', 'overdue'
  DateTime? paidAt;

  InstallmentModel({
    required this.id,
    required this.purchaseId,
    required this.dueDate,
    required this.amount,
    this.status = 'upcoming',
    this.paidAt,
  });

  InstallmentModel copyWith({
    String? status,
    DateTime? paidAt,
  }) {
    return InstallmentModel(
      id: id,
      purchaseId: purchaseId,
      dueDate: dueDate,
      amount: amount,
      status: status ?? this.status,
      paidAt: paidAt ?? this.paidAt,
    );
  }
}
