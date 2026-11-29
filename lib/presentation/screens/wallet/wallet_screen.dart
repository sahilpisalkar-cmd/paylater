import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../main.dart';
import '../../widgets/paylater_card_widget.dart';
import '../../../data/models/wallet_and_misc_models.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final isDark = state.isDarkMode;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Digital Wallet'),
        actions: [
          IconButton(
            icon: const Icon(Icons.qr_code_scanner_rounded),
            tooltip: 'Scan QR Code',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Simulated QR Scanner active. Point at any merchant UPI/Store QR.')),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Virtual Card (PRD 9.3.3 & 9.5)
            const PayLaterCardWidget(),
            const SizedBox(height: 24),

            // Loyalty Cards Header (PRD 9.5)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Loyalty & Membership Cards',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                ),
                TextButton.icon(
                  onPressed: () => _addLoyaltyCardModal(context, state),
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('Add Card'),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Loyalty Cards
            ...state.loyaltyCards.map((card) {
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.surfaceDark : Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: isDark ? AppColors.borderDark : AppColors.borderLight),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: AppColors.primaryContainer,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.credit_card, color: AppColors.primary),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(card.name, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                          const SizedBox(height: 2),
                          Text('Card: ${card.cardNumber}', style: const TextStyle(color: Color(0xFF64748B), fontSize: 13)),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                      onPressed: () => state.removeLoyaltyCard(card.id),
                    ),
                  ],
                ),
              );
            }),
            const SizedBox(height: 20),

            // Purchased Gift Cards (PRD 9.3.8 & 9.5)
            const Text(
              'My Gift Cards',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            ...state.purchasedGiftCards.map((gc) {
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.surfaceDark : Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: isDark ? AppColors.borderDark : AppColors.borderLight),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: Colors.amber.shade100,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.card_giftcard, color: Colors.amber),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(gc.brand, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                          const SizedBox(height: 2),
                          Text('Code: ${gc.code}', style: const TextStyle(fontFamily: 'monospace', color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 12)),
                        ],
                      ),
                    ),
                    Text(
                      CurrencyFormatter.format(gc.amount),
                      style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  void _addLoyaltyCardModal(BuildContext context, AppState state) {
    final nameCtrl = TextEditingController();
    final numCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Loyalty Card'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Store / Brand Name (e.g. Starbucks)')),
            const SizedBox(height: 12),
            TextField(controller: numCtrl, decoration: const InputDecoration(labelText: 'Card or Member Number')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              if (nameCtrl.text.isNotEmpty && numCtrl.text.isNotEmpty) {
                state.addLoyaltyCard(
                  LoyaltyCardModel(
                    id: 'loy_${DateTime.now().millisecondsSinceEpoch}',
                    name: nameCtrl.text,
                    cardNumber: numCtrl.text,
                    phone: state.user.mobile,
                    barcode: numCtrl.text.replaceAll(' ', ''),
                    colorHex: '#6C2BD9',
                  ),
                );
                Navigator.pop(ctx);
              }
            },
            child: const Text('Save Card'),
          ),
        ],
      ),
    );
  }
}
