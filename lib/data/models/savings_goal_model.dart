class SavingsTransaction {
  final String id;
  final String goalId;
  final double amount;
  final String type; // 'deposit', 'withdrawal', 'recurring'
  final DateTime date;
  final String note;

  SavingsTransaction({
    required this.id,
    required this.goalId,
    required this.amount,
    required this.type,
    required this.date,
    required this.note,
  });
}

class SavingsGoalModel {
  final String id;
  final String name;
  final double targetAmount;
  double savedAmount;
  final DateTime targetDate;
  final String category; // 'Trip', 'Car', 'Bike', 'Custom'
  final String icon;
  final String coverImage;
  String status; // 'active', 'paused', 'completed'
  final String recurringRule; // 'none', 'weekly', 'monthly'
  final double recurringAmount;
  final List<SavingsTransaction> transactions;

  SavingsGoalModel({
    required this.id,
    required this.name,
    required this.targetAmount,
    required this.savedAmount,
    required this.targetDate,
    required this.category,
    required this.icon,
    required this.coverImage,
    this.status = 'active',
    this.recurringRule = 'none',
    this.recurringAmount = 0.0,
    required this.transactions,
  });

  double get progressPercentage {
    if (targetAmount <= 0) return 0.0;
    final pct = (savedAmount / targetAmount) * 100;
    return pct > 100 ? 100.0 : pct;
  }

  double get remainingAmount {
    final rem = targetAmount - savedAmount;
    return rem < 0 ? 0.0 : rem;
  }

  int get daysRemaining {
    final diff = targetDate.difference(DateTime.now()).inDays;
    return diff < 0 ? 0 : diff;
  }
}
