class AppConstants {
  static const String appName = 'PayLater';
  static const String appTagline = 'Buy Now, Pay Later & Save Smarter';
  static const String currencySymbol = '₹';
  static const String defaultLocale = 'en_IN';

  // BNPL Rules & Defaults
  static const double defaultPurchasingPower = 75000.0;
  static const double payIn4MaxCart = 25000.0;
  static const double payIn4InterestRate = 0.0;
  static const int payIn4Installments = 4;
  static const int payIn4IntervalDays = 14;

  static const double payIn30InterestRate = 0.0;
  static const int payIn30Days = 30;

  static const double monthlyInstallmentMaxAPR = 0.18; // 18% APR default

  // Membership
  static const double membershipPriceYearly = 999.0;
  static const double defaultCashbackRate = 0.02; // 2%
  static const double memberCashbackRate = 0.05; // 5%
}
