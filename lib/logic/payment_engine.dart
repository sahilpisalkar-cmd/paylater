import 'dart:math';
import '../data/models/installment_model.dart';
import '../data/models/purchase_model.dart';

class PaymentPlanQuote {
  final String planType;
  final String title;
  final String subtitle;
  final double orderTotal;
  final double perInstallmentAmount;
  final int numberOfInstallments;
  final double apr;
  final double totalInterest;
  final double totalPayable;
  final List<DateTime> dueDates;
  final bool isEligible;
  final String? ineligibilityReason;

  PaymentPlanQuote({
    required this.planType,
    required this.title,
    required this.subtitle,
    required this.orderTotal,
    required this.perInstallmentAmount,
    required this.numberOfInstallments,
    required this.apr,
    required this.totalInterest,
    required this.totalPayable,
    required this.dueDates,
    required this.isEligible,
    this.ineligibilityReason,
  });
}

class PaymentEngine {
  static const double maxPayIn4Cart = 25000.0;

  /// Calculate all available payment options for a given cart total
  static List<PaymentPlanQuote> calculateAllQuotes({
    required double cartTotal,
    required double userPurchasingPower,
    List<String>? supportedByStore,
  }) {
    final List<PaymentPlanQuote> quotes = [];

    // 1. Pay in 4
    if (supportedByStore == null || supportedByStore.contains('pay_in_4')) {
      quotes.add(calculatePayIn4Quote(cartTotal, userPurchasingPower));
    }

    // 2. Pay in 30
    if (supportedByStore == null || supportedByStore.contains('pay_in_30')) {
      quotes.add(calculatePayIn30Quote(cartTotal, userPurchasingPower));
    }

    // 3. Monthly Installments (Default 3, 6, 12 months)
    if (supportedByStore == null || supportedByStore.contains('monthly_installments')) {
      quotes.add(calculateMonthlyQuote(cartTotal, userPurchasingPower, months: 6, apr: 0.14));
      quotes.add(calculateMonthlyQuote(cartTotal, userPurchasingPower, months: 12, apr: 0.16));
    }

    // 4. Pay in Full
    quotes.add(PaymentPlanQuote(
      planType: 'pay_in_full',
      title: 'Pay in Full (Pay Now)',
      subtitle: 'Pay 100% now with linked card or UPI',
      orderTotal: cartTotal,
      perInstallmentAmount: cartTotal,
      numberOfInstallments: 1,
      apr: 0.0,
      totalInterest: 0.0,
      totalPayable: cartTotal,
      dueDates: [DateTime.now()],
      isEligible: true,
    ));

    return quotes;
  }

  /// PAY-1: Pay in 4 calculation
  static PaymentPlanQuote calculatePayIn4Quote(double amount, double purchasingPower) {
    final bool withinCartLimit = amount <= maxPayIn4Cart;
    final bool withinLimit = amount <= purchasingPower;
    final bool isEligible = withinCartLimit && withinLimit;

    String? reason;
    if (!withinCartLimit) {
      reason = 'Pay in 4 is limited to carts up to ₹${maxPayIn4Cart.toInt()}';
    } else if (!withinLimit) {
      reason = 'Cart exceeds your available purchasing power';
    }

    final double installment = (amount / 4.0);
    final now = DateTime.now();
    final dueDates = [
      now, // Due today (25% down payment)
      now.add(const Duration(days: 14)), // 2 weeks
      now.add(const Duration(days: 28)), // 4 weeks
      now.add(const Duration(days: 42)), // 6 weeks
    ];

    return PaymentPlanQuote(
      planType: 'pay_in_4',
      title: 'Pay in 4 (0% Interest)',
      subtitle: '4 payments of ₹${installment.toStringAsFixed(0)} every 2 weeks',
      orderTotal: amount,
      perInstallmentAmount: installment,
      numberOfInstallments: 4,
      apr: 0.0,
      totalInterest: 0.0,
      totalPayable: amount,
      dueDates: dueDates,
      isEligible: isEligible,
      ineligibilityReason: reason,
    );
  }

  /// Pay in 30 calculation
  static PaymentPlanQuote calculatePayIn30Quote(double amount, double purchasingPower) {
    final bool isEligible = amount <= purchasingPower;
    final dueDate = DateTime.now().add(const Duration(days: 30));

    return PaymentPlanQuote(
      planType: 'pay_in_30',
      title: 'Pay in 30 Days',
      subtitle: 'Pay ₹${amount.toStringAsFixed(0)} in 30 days with 0% interest',
      orderTotal: amount,
      perInstallmentAmount: amount,
      numberOfInstallments: 1,
      apr: 0.0,
      totalInterest: 0.0,
      totalPayable: amount,
      dueDates: [dueDate],
      isEligible: isEligible,
      ineligibilityReason: isEligible ? null : 'Exceeds available purchasing power',
    );
  }

  /// Monthly Installments calculation (Amortized EMI)
  static PaymentPlanQuote calculateMonthlyQuote(
    double principal,
    double purchasingPower, {
    required int months,
    double apr = 0.15,
  }) {
    final bool isEligible = principal <= purchasingPower;

    // Monthly interest rate
    final double monthlyRate = apr / 12.0;
    double emi;
    double totalInterest;
    double totalPayable;

    if (monthlyRate == 0) {
      emi = principal / months;
      totalInterest = 0.0;
      totalPayable = principal;
    } else {
      final double compoundFactor = pow(1 + monthlyRate, months).toDouble();
      emi = (principal * monthlyRate * compoundFactor) / (compoundFactor - 1);
      totalPayable = emi * months;
      totalInterest = totalPayable - principal;
    }

    final now = DateTime.now();
    final List<DateTime> dueDates = List.generate(
      months,
      (i) => DateTime(now.year, now.month + i + 1, now.day),
    );

    return PaymentPlanQuote(
      planType: 'monthly_installments',
      title: '$months Months EMI',
      subtitle: '₹${emi.toStringAsFixed(0)}/mo @ ${(apr * 100).toInt()}% APR',
      orderTotal: principal,
      perInstallmentAmount: emi,
      numberOfInstallments: months,
      apr: apr,
      totalInterest: totalInterest,
      totalPayable: totalPayable,
      dueDates: dueDates,
      isEligible: isEligible,
      ineligibilityReason: isEligible ? null : 'Exceeds available purchasing power',
    );
  }

  /// Convert Quote to actual Purchase + Installments
  static PurchaseModel createPurchaseFromQuote({
    required String purchaseId,
    required String storeId,
    required String storeName,
    required String item,
    required double amount,
    required String category,
    required PaymentPlanQuote quote,
    required double cashbackRate,
  }) {
    final List<InstallmentModel> installments = [];

    for (int i = 0; i < quote.numberOfInstallments; i++) {
      // First installment in Pay in 4 is paid immediately at checkout
      final bool isFirstPayIn4 = (quote.planType == 'pay_in_4' && i == 0);
      final bool isPayInFull = (quote.planType == 'pay_in_full');
      final bool isPaidNow = isFirstPayIn4 || isPayInFull;

      installments.add(InstallmentModel(
        id: '${purchaseId}_inst_${i + 1}',
        purchaseId: purchaseId,
        dueDate: quote.dueDates[i],
        amount: quote.perInstallmentAmount,
        status: isPaidNow ? 'paid' : 'upcoming',
        paidAt: isPaidNow ? DateTime.now() : null,
      ));
    }

    final double cashback = amount * (cashbackRate / 100.0);

    return PurchaseModel(
      id: purchaseId,
      storeId: storeId,
      storeName: storeName,
      item: item,
      amount: amount,
      category: category,
      planType: quote.planType,
      status: quote.planType == 'pay_in_full' ? 'paid' : 'active',
      createdAt: DateTime.now(),
      installments: installments,
      cashbackEarned: cashback,
      deliveryTracking: 'PL${DateTime.now().millisecondsSinceEpoch.toString().substring(6)}',
      carrier: 'Delhivery Express',
    );
  }
}
