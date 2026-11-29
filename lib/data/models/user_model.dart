class UserModel {
  final String id;
  final String mobile;
  final String name;
  final String email;
  final String dob;
  final String address;
  final String pinHash;
  final bool isBiometricEnabled;
  final bool isMember;
  final double purchasingPower;
  final double cashbackBalance;
  final String cardNumber;
  final String cardExpiry;
  final String cardCvv;
  final bool isCardFrozen;
  final bool hidePurchasingPower;
  final bool autopayEnabled;

  UserModel({
    required this.id,
    required this.mobile,
    required this.name,
    required this.email,
    required this.dob,
    required this.address,
    required this.pinHash,
    this.isBiometricEnabled = false,
    this.isMember = false,
    this.purchasingPower = 75000.0,
    this.cashbackBalance = 840.0,
    this.cardNumber = '4352 •••• •••• 8892',
    this.cardExpiry = '09/29',
    this.cardCvv = '742',
    this.isCardFrozen = false,
    this.hidePurchasingPower = false,
    this.autopayEnabled = true,
  });

  UserModel copyWith({
    String? name,
    String? email,
    String? address,
    bool? isBiometricEnabled,
    bool? isMember,
    double? purchasingPower,
    double? cashbackBalance,
    bool? isCardFrozen,
    bool? hidePurchasingPower,
    bool? autopayEnabled,
  }) {
    return UserModel(
      id: id,
      mobile: mobile,
      name: name ?? this.name,
      email: email ?? this.email,
      dob: dob,
      address: address ?? this.address,
      pinHash: pinHash,
      isBiometricEnabled: isBiometricEnabled ?? this.isBiometricEnabled,
      isMember: isMember ?? this.isMember,
      purchasingPower: purchasingPower ?? this.purchasingPower,
      cashbackBalance: cashbackBalance ?? this.cashbackBalance,
      cardNumber: cardNumber,
      cardExpiry: cardExpiry,
      cardCvv: cardCvv,
      isCardFrozen: isCardFrozen ?? this.isCardFrozen,
      hidePurchasingPower: hidePurchasingPower ?? this.hidePurchasingPower,
      autopayEnabled: autopayEnabled ?? this.autopayEnabled,
    );
  }
}
