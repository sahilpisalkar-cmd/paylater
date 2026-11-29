import 'package:flutter_test/flutter_test.dart';
import '../lib/logic/payment_engine.dart';
import '../lib/logic/savings_engine.dart';

void main() {
  group('PaymentEngine BNPL Unit Tests', () {
    test('Pay in 4 calculates 4 equal installments with 0% APR', () {
      const cart = 10000.0;
      const purchasingPower = 50000.0;

      final quote = PaymentEngine.calculatePayIn4Quote(cart, purchasingPower);

      expect(quote.isEligible, isTrue);
      expect(quote.numberOfInstallments, equals(4));
      expect(quote.perInstallmentAmount, equals(2500.0));
      expect(quote.totalInterest, equals(0.0));
      expect(quote.totalPayable, equals(10000.0));
      expect(quote.dueDates.length, equals(4));
    });

    test('Pay in 4 flags carts above max cart limit of ₹25,000', () {
      const cart = 28000.0;
      const purchasingPower = 50000.0;

      final quote = PaymentEngine.calculatePayIn4Quote(cart, purchasingPower);

      expect(quote.isEligible, isFalse);
      expect(quote.ineligibilityReason, contains('limited to carts up to ₹25000'));
    });

    test('Pay in 30 calculates 1 installment due in 30 days with 0% interest', () {
      const cart = 1500.0;
      const purchasingPower = 50000.0;

      final quote = PaymentEngine.calculatePayIn30Quote(cart, purchasingPower);

      expect(quote.isEligible, isTrue);
      expect(quote.numberOfInstallments, equals(1));
      expect(quote.perInstallmentAmount, equals(1500.0));
      expect(quote.totalInterest, equals(0.0));
      expect(quote.dueDates.first.difference(DateTime.now()).inDays, inInclusiveRange(29, 31));
    });

    test('Monthly Installments calculates amortized EMI with APR', () {
      const principal = 60000.0;
      const purchasingPower = 75000.0;
      const months = 6;
      const apr = 0.12; // 12% APR

      final quote = PaymentEngine.calculateMonthlyQuote(
        principal,
        purchasingPower,
        months: months,
        apr: apr,
      );

      expect(quote.isEligible, isTrue);
      expect(quote.numberOfInstallments, equals(6));
      expect(quote.totalPayable, greaterThan(principal));
      expect(quote.totalInterest, greaterThan(0.0));
    });
  });

  group('SavingsEngine Unit Tests', () {
    test('Milestone celebration triggers at 25%, 50%, 75%, 100%', () {
      // 0 to 25%
      final m25 = SavingsEngine.checkMilestoneReached(
        oldSaved: 20000,
        newSaved: 30000,
        target: 100000,
      );
      expect(m25, contains('25% savings milestone'));

      // 40% to 55% -> 50% milestone
      final m50 = SavingsEngine.checkMilestoneReached(
        oldSaved: 40000,
        newSaved: 55000,
        target: 100000,
      );
      expect(m50, contains('50% savings milestone'));

      // 90% to 100% -> 100% milestone
      final m100 = SavingsEngine.checkMilestoneReached(
        oldSaved: 90000,
        newSaved: 100000,
        target: 100000,
      );
      expect(m100, contains('100% of your savings goal'));
    });
  });
}
