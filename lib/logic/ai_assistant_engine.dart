import '../data/models/chat_message_model.dart';
import '../data/models/purchase_model.dart';
import '../data/models/savings_goal_model.dart';
import '../data/models/user_model.dart';

class AIAssistantEngine {
  static const List<String> quickQuestions = [
    "What's due this week?",
    "How does Pay in 4 work?",
    "What is my purchasing power?",
    "How do I start a Dubai savings goal?",
    "How does the virtual card work?",
    "Can I pay early to get cashback?"
  ];

  static Future<ChatMessageModel> generateResponse({
    required String query,
    required UserModel user,
    required List<PurchaseModel> purchases,
    required List<SavingsGoalModel> goals,
  }) async {
    final lower = query.toLowerCase().trim();

    // 1. What's due this week / upcoming
    if (lower.contains('due') || lower.contains('upcoming') || lower.contains('pay next')) {
      final upcoming = <Map<String, dynamic>>[];
      for (final p in purchases) {
        if (p.status == 'active' || p.status == 'upcoming' || p.status == 'overdue') {
          for (final inst in p.installments) {
            if (inst.status != 'paid') {
              upcoming.add({
                'item': p.item,
                'store': p.storeName,
                'amount': inst.amount,
                'date': inst.dueDate,
                'status': inst.status,
              });
            }
          }
        }
      }

      if (upcoming.isEmpty) {
        return ChatMessageModel(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          role: 'assistant',
          text: "You're all caught up! 🎉 There are no pending installments due right now. Your available purchasing power is ₹${user.purchasingPower.toStringAsFixed(0)}.",
          createdAt: DateTime.now(),
        );
      }

      upcoming.sort((a, b) => (a['date'] as DateTime).compareTo(b['date'] as DateTime));
      final next = upcoming.first;
      final days = (next['date'] as DateTime).difference(DateTime.now()).inDays;
      final daysStr = days <= 0 ? 'today' : (days == 1 ? 'tomorrow' : 'in $days days');

      return ChatMessageModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        role: 'assistant',
        text: "You have an installment of ₹${(next['amount'] as num).toStringAsFixed(0)} for '${next['item']}' from ${next['store']} due $daysStr. You can tap 'Pay Early' in the Payments tab to settle it ahead of time with zero fees!",
        createdAt: DateTime.now(),
      );
    }

    // 2. Pay in 4 explanation
    if (lower.contains('pay in 4') || lower.contains('4 payment') || lower.contains('split')) {
      return ChatMessageModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        role: 'assistant',
        text: "Pay in 4 splits your purchase into 4 equal bi-weekly payments with 0% interest! 💸\n\n• Pay 25% today at checkout\n• Remaining 3 payments are automatically deducted every 14 days\n• 0 interest, 0 late fees when on autopay\n• Available for orders up to ₹25,000",
        createdAt: DateTime.now(),
      );
    }

    // 3. Purchasing power / limit
    if (lower.contains('limit') || lower.contains('power') || lower.contains('balance') || lower.contains('spend')) {
      return ChatMessageModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        role: 'assistant',
        text: "Your current available purchasing power is ₹${user.purchasingPower.toStringAsFixed(0)}. You also have accumulated ₹${user.cashbackBalance.toStringAsFixed(0)} in cashback rewards! 🎁\n\nYou can shop across Amazon, Flipkart, Zomato, Swiggy, Blinkit, and Airbnb with this balance.",
        createdAt: DateTime.now(),
      );
    }

    // 4. Savings Goal
    if (lower.contains('saving') || lower.contains('goal') || lower.contains('dubai') || lower.contains('trip') || lower.contains('car') || lower.contains('bike')) {
      return ChatMessageModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        role: 'assistant',
        text: "PayLater lets you set smart savings goals for big life adventures! 🌟\n\nPopular preset goals:\n• ✈️ Trip to Dubai: ₹1,50,000 (6 months)\n• 🏔️ Switzerland Vacation: ₹2,50,000 (10 months)\n• 🏝️ Thailand Beach Getaway: ₹80,000 (4 months)\n• 🚗 New Car Down Payment: ₹5,00,000\n• ⚡ Electric Superbike: ₹1,20,000\n\nYou can link eSIM travel data plans directly to your trip goals!",
        createdAt: DateTime.now(),
      );
    }

    // 5. Virtual Card
    if (lower.contains('card') || lower.contains('cvv') || lower.contains('virtual')) {
      return ChatMessageModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        role: 'assistant',
        text: "Your PayLater Virtual Card (${user.cardNumber}) is ready in your Wallet! 💳\n\n• Masked for security: authenticate with your PIN to reveal the full number & CVV\n• One-tap instant freeze/unfreeze toggle\n• Accepted on all partner websites and apps",
        createdAt: DateTime.now(),
      );
    }

    // 6. Pay early / cashback
    if (lower.contains('early') || lower.contains('cashback') || lower.contains('reward')) {
      return ChatMessageModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        role: 'assistant',
        text: "Yes! When you pay early or settle installments before the due date, you build your PayLater trust score and unlock bonus cashback points in your rewards wallet. 💰",
        createdAt: DateTime.now(),
      );
    }

    // Default Fallback
    return ChatMessageModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      role: 'assistant',
      text: "I can help you check upcoming dues, explain payment plans (Pay in 4, Pay in 30, Monthly EMI), manage your virtual card, or track your savings goals. Need human assistance? Visit the Help Center or Support in the 'More' tab!",
      createdAt: DateTime.now(),
    );
  }
}
