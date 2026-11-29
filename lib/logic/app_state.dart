import 'package:flutter/foundation.dart';
import 'package:crypto/crypto.dart';
import 'dart:convert';
import '../data/models/user_model.dart';
import '../data/models/store_model.dart';
import '../data/models/product_model.dart';
import '../data/models/purchase_model.dart';
import '../data/models/installment_model.dart';
import '../data/models/savings_goal_model.dart';
import '../data/models/wallet_and_misc_models.dart';
import '../data/repositories/mock_database.dart';
import 'payment_engine.dart';
import 'savings_engine.dart';
import 'ai_assistant_engine.dart';

class AppState extends ChangeNotifier {
  late UserModel user;
  List<StoreModel> stores = [];
  List<PurchaseModel> purchases = [];
  List<SavingsGoalModel> savingsGoals = [];
  List<LoyaltyCardModel> loyaltyCards = [];
  List<PurchasedGiftCard> purchasedGiftCards = [];
  List<NotificationModel> notifications = [];
  List<ChatMessageModel> chatMessages = [];
  bool isDarkMode = false;
  bool isCardDetailsRevealed = false;
  String selectedPurchasesFilter = 'all';

  AppState() {
    init();
  }

  void init() {
    user = MockDatabase.getInitialUser();
    stores = MockDatabase.getInitialStores();
    purchases = MockDatabase.getInitialPurchases();
    savingsGoals = MockDatabase.getInitialGoals();
    loyaltyCards = MockDatabase.getInitialLoyaltyCards();
    purchasedGiftCards = MockDatabase.getInitialGiftCards();

    notifications = [
      NotificationModel(
        id: 'notif_1',
        title: 'Upcoming Installment',
        body: 'Your installment of ₹7,248 for Sony WH-1000XM5 is due in 4 days.',
        type: 'reminder',
        createdAt: DateTime.now().subtract(const Duration(hours: 3)),
      ),
      NotificationModel(
        id: 'notif_2',
        title: 'Cashback Credited! 🎁',
        body: '₹574 cashback added to your rewards wallet from Flipkart.',
        type: 'cashback',
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
      NotificationModel(
        id: 'notif_3',
        title: 'Milestone Unlocked! 🚗',
        body: 'You reached 25% of your New Car Down Payment goal!',
        type: 'offer',
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
      ),
    ];

    chatMessages = [
      ChatMessageModel(
        id: 'msg_welcome',
        role: 'assistant',
        text: "Hi Sahil! 👋 I'm your PayLater AI assistant. Ask me anything about your upcoming payments, savings goals, virtual card, or cashbacks!",
        createdAt: DateTime.now().subtract(const Duration(minutes: 5)),
      ),
    ];
  }

  // --- Theme ---
  void toggleTheme() {
    isDarkMode = !isDarkMode;
    notifyListeners();
  }

  // --- Auth & PIN Verification ---
  bool verifyPin(String enteredPin) {
    // Check against sha256 or demo default "1234"
    if (enteredPin == '1234') return true;
    final bytes = utf8.encode(enteredPin);
    final hash = sha256.convert(bytes).toString();
    return hash == user.pinHash;
  }

  // --- Virtual Card ---
  void toggleRevealCard(bool reveal) {
    isCardDetailsRevealed = reveal;
    notifyListeners();
  }

  void toggleFreezeCard() {
    user = user.copyWith(isCardFrozen: !user.isCardFrozen);
    notifyListeners();
  }

  void toggleHidePurchasingPower() {
    user = user.copyWith(hidePurchasingPower: !user.hidePurchasingPower);
    notifyListeners();
  }

  void toggleAutopay() {
    user = user.copyWith(autopayEnabled: !user.autopayEnabled);
    notifyListeners();
  }

  // --- Purchases & Installment Payments ---
  List<PurchaseModel> get filteredPurchases {
    if (selectedPurchasesFilter == 'all') return purchases;
    return purchases.where((p) => p.status == selectedPurchasesFilter).toList();
  }

  void setPurchasesFilter(String filter) {
    selectedPurchasesFilter = filter;
    notifyListeners();
  }

  /// Pay installment early or on due date
  bool payInstallment({
    required String purchaseId,
    required String installmentId,
    required String pin,
  }) {
    if (!verifyPin(pin)) return false;

    final purchaseIndex = purchases.indexWhere((p) => p.id == purchaseId);
    if (purchaseIndex == -1) return false;

    final purchase = purchases[purchaseIndex];
    final instIndex = purchase.installments.indexWhere((i) => i.id == installmentId);
    if (instIndex == -1) return false;

    final inst = purchase.installments[instIndex];
    inst.status = 'paid';
    inst.paidAt = DateTime.now();

    // Check if all installments for this purchase are paid
    final allPaid = purchase.installments.every((i) => i.status == 'paid');
    if (allPaid) {
      purchase.status = 'paid';
    }

    // Restore purchasing power by paid amount
    final newPower = user.purchasingPower + inst.amount;
    // Reward bonus cashback for on-time payment
    final bonusCashback = inst.amount * 0.01;
    user = user.copyWith(
      purchasingPower: newPower,
      cashbackBalance: user.cashbackBalance + bonusCashback,
    );

    notifications.insert(
      0,
      NotificationModel(
        id: 'notif_${DateTime.now().millisecondsSinceEpoch}',
        title: 'Payment Successful ✅',
        body: '₹${inst.amount.toStringAsFixed(0)} paid for ${purchase.item}. ₹${bonusCashback.toStringAsFixed(0)} cashback earned!',
        type: 'cashback',
        createdAt: DateTime.now(),
      ),
    );

    notifyListeners();
    return true;
  }

  /// Create new purchase via Checkout
  void addPurchase({
    required String storeId,
    required String storeName,
    required String item,
    required double amount,
    required String category,
    required PaymentPlanQuote quote,
    required double cashbackRate,
  }) {
    final purchaseId = 'pur_${DateTime.now().millisecondsSinceEpoch}';
    final purchase = PaymentEngine.createPurchaseFromQuote(
      purchaseId: purchaseId,
      storeId: storeId,
      storeName: storeName,
      item: item,
      amount: amount,
      category: category,
      quote: quote,
      cashbackRate: cashbackRate,
    );

    purchases.insert(0, purchase);
    // Deduct remaining unpaid installments from purchasing power
    final double initialDeduction = purchase.remainingBalance;
    user = user.copyWith(
      purchasingPower: user.purchasingPower - initialDeduction,
      cashbackBalance: user.cashbackBalance + purchase.cashbackEarned,
    );

    notifications.insert(
      0,
      NotificationModel(
        id: 'notif_${DateTime.now().millisecondsSinceEpoch}',
        title: 'Order Confirmed 🎉',
        body: '$item purchased at $storeName with ${quote.title}.',
        type: 'reminder',
        createdAt: DateTime.now(),
      ),
    );

    notifyListeners();
  }

  void toggleHidePurchase(String purchaseId) {
    final index = purchases.indexWhere((p) => p.id == purchaseId);
    if (index != -1) {
      purchases[index].isHidden = !purchases[index].isHidden;
      notifyListeners();
    }
  }

  // --- Savings Goals ---
  void addSavingsGoal(SavingsGoalModel goal) {
    savingsGoals.insert(0, goal);
    notifyListeners();
  }

  String? depositToGoal({
    required String goalId,
    required double amount,
    required String note,
  }) {
    final index = savingsGoals.indexWhere((g) => g.id == goalId);
    if (index == -1) return null;

    final goal = savingsGoals[index];
    final oldSaved = goal.savedAmount;
    final newSaved = oldSaved + amount;
    goal.savedAmount = newSaved;

    goal.transactions.insert(
      0,
      SavingsTransaction(
        id: 'tx_${DateTime.now().millisecondsSinceEpoch}',
        goalId: goalId,
        amount: amount,
        type: 'deposit',
        date: DateTime.now(),
        note: note.isEmpty ? 'Deposit' : note,
      ),
    );

    if (goal.savedAmount >= goal.targetAmount) {
      goal.status = 'completed';
    }

    final milestoneMsg = SavingsEngine.checkMilestoneReached(
      oldSaved: oldSaved,
      newSaved: newSaved,
      target: goal.targetAmount,
    );

    if (milestoneMsg != null) {
      notifications.insert(
        0,
        NotificationModel(
          id: 'notif_${DateTime.now().millisecondsSinceEpoch}',
          title: 'Savings Milestone! 🎯',
          body: '${goal.name}: $milestoneMsg',
          type: 'offer',
          createdAt: DateTime.now(),
        ),
      );
    }

    notifyListeners();
    return milestoneMsg;
  }

  // --- AI Assistant ---
  Future<void> sendChatMessage(String text) async {
    final userMsg = ChatMessageModel(
      id: 'msg_${DateTime.now().millisecondsSinceEpoch}',
      role: 'user',
      text: text,
      createdAt: DateTime.now(),
    );
    chatMessages.add(userMsg);
    notifyListeners();

    final botReply = await AIAssistantEngine.generateResponse(
      query: text,
      user: user,
      purchases: purchases,
      goals: savingsGoals,
    );

    chatMessages.add(botReply);
    notifyListeners();
  }

  void clearChatHistory() {
    chatMessages.clear();
    notifyListeners();
  }

  // --- Wallet & Loyalty Cards ---
  void addLoyaltyCard(LoyaltyCardModel card) {
    loyaltyCards.add(card);
    notifyListeners();
  }

  void removeLoyaltyCard(String id) {
    loyaltyCards.removeWhere((c) => c.id == id);
    notifyListeners();
  }
}
