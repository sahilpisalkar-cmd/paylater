class PurchasedGiftCard {
  final String id;
  final String brand;
  final double amount;
  final String code;
  final String pin;
  final DateTime expiryDate;
  final String barcode;
  final String logo;

  PurchasedGiftCard({
    required this.id,
    required this.brand,
    required this.amount,
    required this.code,
    required this.pin,
    required this.expiryDate,
    required this.barcode,
    required this.logo,
  });
}

class LoyaltyCardModel {
  final String id;
  final String name;
  final String cardNumber;
  final String phone;
  final String barcode;
  final String colorHex;

  LoyaltyCardModel({
    required this.id,
    required this.name,
    required this.cardNumber,
    required this.phone,
    required this.barcode,
    required this.colorHex,
  });
}

class NotificationModel {
  final String id;
  final String title;
  final String body;
  final String type; // 'reminder', 'cashback', 'offer', 'price_drop'
  bool isRead;
  final DateTime createdAt;

  NotificationModel({
    required this.id,
    required this.title,
    required this.body,
    required this.type,
    this.isRead = false,
    required this.createdAt,
  });
}

class ChatMessageModel {
  final String id;
  final String role; // 'user', 'assistant'
  final String text;
  final DateTime createdAt;
  final Map<String, dynamic>? quickAction;

  ChatMessageModel({
    required this.id,
    required this.role,
    required this.text,
    required this.createdAt,
    this.quickAction,
  });
}
