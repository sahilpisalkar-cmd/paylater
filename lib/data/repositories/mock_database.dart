import '../models/user_model.dart';
import '../models/store_model.dart';
import '../models/product_model.dart';
import '../models/purchase_model.dart';
import '../models/installment_model.dart';
import '../models/savings_goal_model.dart';
import '../models/wallet_and_misc_models.dart';

class MockDatabase {
  static UserModel getInitialUser() {
    return UserModel(
      id: 'usr_001',
      mobile: '+91 98765 43210',
      name: 'Sahil Sharma',
      email: 'sahil@example.com',
      dob: '1998-05-14',
      address: '42, Cyber Hub Tech Park, Phase 2, Gurugram, 122002',
      pinHash: '8c6976e5b5410415bde908bd4dee15dfb167a9c873fc4bb8a81f6f2ab448a918', // SHA256 of "1234"
      isBiometricEnabled: true,
      isMember: true,
      purchasingPower: 58500.0,
      cashbackBalance: 1240.0,
      cardNumber: '4352 •••• •••• 8892',
      cardExpiry: '09/29',
      cardCvv: '742',
      isCardFrozen: false,
      hidePurchasingPower: false,
      autopayEnabled: true,
    );
  }

  static List<StoreModel> getInitialStores() {
    return [
      StoreModel(
        id: 'store_1',
        name: 'Amazon India',
        category: 'Electronics & Shopping',
        cashbackRate: 4.5,
        logo: 'https://images.unsplash.com/photo-1526374965328-7f61d4dc18c5?w=120&auto=format&fit=crop&q=80',
        url: 'https://amazon.in',
        supportedPlans: ['pay_in_4', 'monthly_installments', 'pay_in_30', 'pay_in_full'],
        exclusions: ['Digital vouchers', 'Bullion'],
        rating: 4.8,
        reviewCount: 14200,
        description: 'Largest selection of electronics, home & fashion with 0% interest PayLater.',
      ),
      StoreModel(
        id: 'store_2',
        name: 'Flipkart',
        category: 'Fashion & Mobile',
        cashbackRate: 5.0,
        logo: 'https://images.unsplash.com/photo-1607082348824-0a96f2a4b9da?w=120&auto=format&fit=crop&q=80',
        url: 'https://flipkart.com',
        supportedPlans: ['pay_in_4', 'monthly_installments', 'pay_in_30', 'pay_in_full'],
        exclusions: ['Select flash sales'],
        rating: 4.7,
        reviewCount: 11800,
        description: 'Trending fashion, smartphones, and home goods with instant Pay in 4.',
      ),
      StoreModel(
        id: 'store_4',
        name: 'Zomato',
        category: 'Food & Dining',
        cashbackRate: 8.0,
        logo: 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=120&auto=format&fit=crop&q=80',
        url: 'https://zomato.com',
        supportedPlans: ['pay_in_30', 'pay_in_full'],
        exclusions: [],
        rating: 4.9,
        reviewCount: 26500,
        description: 'Instant food delivery from top restaurants. Settle your dining bill in 30 days.',
      ),
      StoreModel(
        id: 'store_5',
        name: 'Swiggy & Instamart',
        category: 'Groceries & Food',
        cashbackRate: 7.5,
        logo: 'https://images.unsplash.com/photo-1542838132-92c53300491e?w=120&auto=format&fit=crop&q=80',
        url: 'https://swiggy.com',
        supportedPlans: ['pay_in_30', 'pay_in_full'],
        exclusions: [],
        rating: 4.8,
        reviewCount: 22100,
        description: '10-minute grocery delivery and dining with zero checkout friction.',
      ),
      StoreModel(
        id: 'store_6',
        name: 'Airbnb',
        category: 'Travel & Stays',
        cashbackRate: 3.5,
        logo: 'https://images.unsplash.com/photo-1501785888041-af3ef285b470?w=120&auto=format&fit=crop&q=80',
        url: 'https://airbnb.com',
        supportedPlans: ['pay_in_4', 'monthly_installments', 'pay_in_full'],
        exclusions: ['Security deposits'],
        rating: 4.9,
        reviewCount: 7400,
        description: 'Luxury villas, scenic cottages, and dream vacation stays.',
      ),
    ];
  }

  static List<PurchaseModel> getInitialPurchases() {
    final now = DateTime.now();
    return [
      PurchaseModel(
        id: 'pur_101',
        storeId: 'store_1',
        storeName: 'Amazon India',
        item: 'Sony WH-1000XM5 Wireless Headphones',
        amount: 28990.0,
        category: 'Electronics',
        planType: 'pay_in_4',
        status: 'active',
        createdAt: now.subtract(const Duration(days: 10)),
        cashbackEarned: 1304.5,
        deliveryTracking: 'PL994821',
        carrier: 'BlueDart Express',
        installments: [
          InstallmentModel(
            id: 'ins_101_1',
            purchaseId: 'pur_101',
            dueDate: now.subtract(const Duration(days: 10)),
            amount: 7247.5,
            status: 'paid',
            paidAt: now.subtract(const Duration(days: 10)),
          ),
          InstallmentModel(
            id: 'ins_101_2',
            purchaseId: 'pur_101',
            dueDate: now.add(const Duration(days: 4)),
            amount: 7247.5,
            status: 'upcoming',
          ),
          InstallmentModel(
            id: 'ins_101_3',
            purchaseId: 'pur_101',
            dueDate: now.add(const Duration(days: 18)),
            amount: 7247.5,
            status: 'upcoming',
          ),
          InstallmentModel(
            id: 'ins_101_4',
            purchaseId: 'pur_101',
            dueDate: now.add(const Duration(days: 32)),
            amount: 7247.5,
            status: 'upcoming',
          ),
        ],
      ),
      PurchaseModel(
        id: 'pur_102',
        storeId: 'store_2',
        storeName: 'Flipkart',
        item: 'Nike Air Zoom Pegasus 41',
        amount: 11495.0,
        category: 'Fashion',
        planType: 'pay_in_4',
        status: 'active',
        createdAt: now.subtract(const Duration(days: 20)),
        cashbackEarned: 574.0,
        deliveryTracking: 'EKART83912',
        carrier: 'Ekart Logistics',
        installments: [
          InstallmentModel(
            id: 'ins_102_1',
            purchaseId: 'pur_102',
            dueDate: now.subtract(const Duration(days: 20)),
            amount: 2873.75,
            status: 'paid',
            paidAt: now.subtract(const Duration(days: 20)),
          ),
          InstallmentModel(
            id: 'ins_102_2',
            purchaseId: 'pur_102',
            dueDate: now.subtract(const Duration(days: 6)),
            amount: 2873.75,
            status: 'paid',
            paidAt: now.subtract(const Duration(days: 6)),
          ),
          InstallmentModel(
            id: 'ins_102_3',
            purchaseId: 'pur_102',
            dueDate: now.add(const Duration(days: 8)),
            amount: 2873.75,
            status: 'upcoming',
          ),
          InstallmentModel(
            id: 'ins_102_4',
            purchaseId: 'pur_102',
            dueDate: now.add(const Duration(days: 22)),
            amount: 2873.75,
            status: 'upcoming',
          ),
        ],
      ),
      PurchaseModel(
        id: 'pur_103',
        storeId: 'store_4',
        storeName: 'Zomato',
        item: 'Sushi & Gourmet Dinner for 2',
        amount: 1450.0,
        category: 'Food',
        planType: 'pay_in_30',
        status: 'active',
        createdAt: now.subtract(const Duration(days: 12)),
        cashbackEarned: 116.0,
        deliveryTracking: 'DELIVERED',
        carrier: 'Zomato Rider #41',
        installments: [
          InstallmentModel(
            id: 'ins_103_1',
            purchaseId: 'pur_103',
            dueDate: now.add(const Duration(days: 18)),
            amount: 1450.0,
            status: 'upcoming',
          ),
        ],
      ),
      PurchaseModel(
        id: 'pur_104',
        storeId: 'store_1',
        storeName: 'Amazon India',
        item: 'Apple AirPods Pro (2nd Gen)',
        amount: 24900.0,
        category: 'Electronics',
        planType: 'pay_in_4',
        status: 'paid',
        createdAt: now.subtract(const Duration(days: 60)),
        cashbackEarned: 1120.5,
        deliveryTracking: 'DELIVERED',
        carrier: 'Amazon Logistics',
        installments: [
          InstallmentModel(
            id: 'ins_104_1',
            purchaseId: 'pur_104',
            dueDate: now.subtract(const Duration(days: 60)),
            amount: 6225.0,
            status: 'paid',
            paidAt: now.subtract(const Duration(days: 60)),
          ),
          InstallmentModel(
            id: 'ins_104_2',
            purchaseId: 'pur_104',
            dueDate: now.subtract(const Duration(days: 46)),
            amount: 6225.0,
            status: 'paid',
            paidAt: now.subtract(const Duration(days: 46)),
          ),
          InstallmentModel(
            id: 'ins_104_3',
            purchaseId: 'pur_104',
            dueDate: now.subtract(const Duration(days: 32)),
            amount: 6225.0,
            status: 'paid',
            paidAt: now.subtract(const Duration(days: 32)),
          ),
          InstallmentModel(
            id: 'ins_104_4',
            purchaseId: 'pur_104',
            dueDate: now.subtract(const Duration(days: 18)),
            amount: 6225.0,
            status: 'paid',
            paidAt: now.subtract(const Duration(days: 18)),
          ),
        ],
      ),
    ];
  }

  static List<SavingsGoalModel> getInitialGoals() {
    final now = DateTime.now();
    return [
      SavingsGoalModel(
        id: 'goal_dubai',
        name: 'Trip to Dubai 🇦🇪',
        targetAmount: 150000.0,
        savedAmount: 65000.0,
        targetDate: now.add(const Duration(days: 150)),
        category: 'Trip',
        icon: '✈️',
        coverImage: 'https://images.unsplash.com/photo-1512453979798-5ea266f8880c?w=600&auto=format&fit=crop&q=80',
        status: 'active',
        recurringRule: 'weekly',
        recurringAmount: 3000.0,
        transactions: [
          SavingsTransaction(
            id: 'tx_1',
            goalId: 'goal_dubai',
            amount: 35000.0,
            type: 'deposit',
            date: now.subtract(const Duration(days: 30)),
            note: 'Initial deposit from bonus',
          ),
          SavingsTransaction(
            id: 'tx_2',
            goalId: 'goal_dubai',
            amount: 30000.0,
            type: 'deposit',
            date: now.subtract(const Duration(days: 10)),
            note: 'Monthly salary saving',
          ),
        ],
      ),
      SavingsGoalModel(
        id: 'goal_car',
        name: 'New Car Down Payment 🚗',
        targetAmount: 500000.0,
        savedAmount: 125000.0, // 25% milestone reached!
        targetDate: now.add(const Duration(days: 400)),
        category: 'Car',
        icon: '🚗',
        coverImage: 'https://images.unsplash.com/photo-1503376780353-7e6692767b70?w=600&auto=format&fit=crop&q=80',
        status: 'active',
        recurringRule: 'monthly',
        recurringAmount: 15000.0,
        transactions: [
          SavingsTransaction(
            id: 'tx_3',
            goalId: 'goal_car',
            amount: 125000.0,
            type: 'deposit',
            date: now.subtract(const Duration(days: 45)),
            note: 'Fixed deposit transfer (25% Milestone Reached!)',
          ),
        ],
      ),
    ];
  }

  static List<LoyaltyCardModel> getInitialLoyaltyCards() {
    return [
      LoyaltyCardModel(
        id: 'loy_1',
        name: 'Starbucks Rewards',
        cardNumber: '6014 9901 2841 0921',
        phone: '+91 98765 43210',
        barcode: '6014990128410921',
        colorHex: '#006241',
      ),
      LoyaltyCardModel(
        id: 'loy_2',
        name: 'Shoppers Stop First Citizen',
        cardNumber: '7721 4092 8109',
        phone: '+91 98765 43210',
        barcode: '772140928109',
        colorHex: '#1E293B',
      ),
    ];
  }

  static List<PurchasedGiftCard> getInitialGiftCards() {
    final now = DateTime.now();
    return [
      PurchasedGiftCard(
        id: 'pgc_1',
        brand: 'Amazon Pay Gift Card',
        amount: 2000.0,
        code: 'AMZN-8910-KLPQ-2938',
        pin: '4912',
        expiryDate: now.add(const Duration(days: 340)),
        barcode: '9840192840129',
        logo: 'https://images.unsplash.com/photo-1526374965328-7f61d4dc18c5?w=100&auto=format&fit=crop&q=80',
      ),
      PurchasedGiftCard(
        id: 'pgc_2',
        brand: 'Zomato Dining Voucher',
        amount: 500.0,
        code: 'ZOMATO-EAT-500',
        pin: '1092',
        expiryDate: now.add(const Duration(days: 120)),
        barcode: '550192837192',
        logo: 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=100&auto=format&fit=crop&q=80',
      ),
    ];
  }
}
