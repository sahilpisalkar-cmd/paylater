import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../main.dart';
import '../../../data/models/purchase_model.dart';
import '../../../logic/app_state.dart';

class PaymentsScreen extends StatelessWidget {
  const PaymentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final purchases = state.filteredPurchases;
    final isDark = state.isDarkMode;

    final filterOptions = [
      {'key': 'all', 'label': 'All'},
      {'key': 'active', 'label': 'Active'},
      {'key': 'upcoming', 'label': 'Upcoming'},
      {'key': 'overdue', 'label': 'Overdue'},
      {'key': 'paid', 'label': 'Paid'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Payments & Purchases'),
        actions: [
          IconButton(
            icon: const Icon(Icons.share_outlined),
            tooltip: 'Resell a Product',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Select an eligible purchase below to list for resell.')),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Filter Chips (PRD 9.4.1)
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: filterOptions.map((opt) {
                final isSelected = state.selectedPurchasesFilter == opt['key'];
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    selected: isSelected,
                    label: Text(opt['label']!),
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : (isDark ? Colors.white70 : Colors.black87),
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                    selectedColor: AppColors.primary,
                    backgroundColor: isDark ? AppColors.surfaceDark : const Color(0xFFF1F5F9),
                    onSelected: (_) => state.setPurchasesFilter(opt['key']!),
                  ),
                );
              }).toList(),
            ),
          ),

          // Purchases List
          Expanded(
            child: purchases.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.receipt_long, size: 64, color: isDark ? Colors.white30 : Colors.black26),
                        const SizedBox(height: 12),
                        const Text('No purchases found in this category.', style: TextStyle(color: Color(0xFF64748B))),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: purchases.length,
                    itemBuilder: (context, index) {
                      final item = purchases[index];
                      return _buildPurchaseCard(context, state, item, isDark);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildPurchaseCard(BuildContext context, AppState state, PurchaseModel item, bool isDark) {
    Color statusColor;
    String statusLabel = item.status.toUpperCase();

    switch (item.status) {
      case 'active':
        statusColor = AppColors.info;
        break;
      case 'paid':
        statusColor = AppColors.success;
        break;
      case 'overdue':
        statusColor = AppColors.error;
        break;
      default:
        statusColor = AppColors.primary;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isDark ? AppColors.borderDark : AppColors.borderLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                item.storeName,
                style: const TextStyle(color: Color(0xFF64748B), fontSize: 13, fontWeight: FontWeight.w600),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  statusLabel,
                  style: TextStyle(color: statusColor, fontSize: 11, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            item.isHidden ? '••••••••••••••••' : item.item,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                CurrencyFormatter.format(item.amount),
                style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 18),
              ),
              if (item.status != 'paid')
                Text(
                  'Remaining: ${CurrencyFormatter.format(item.remainingBalance)}',
                  style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600, fontSize: 13),
                ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(),
          const SizedBox(height: 8),

          // Installments Schedule
          const Text('Installments Breakdown:', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF64748B))),
          const SizedBox(height: 8),
          ...item.installments.map((inst) {
            final isPaid = inst.status == 'paid';
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  Icon(
                    isPaid ? Icons.check_circle : Icons.radio_button_unchecked,
                    size: 16,
                    color: isPaid ? AppColors.success : (isDark ? Colors.white54 : Colors.black45),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    AppDateUtils.formatShort(inst.dueDate),
                    style: TextStyle(
                      fontSize: 13,
                      decoration: isPaid ? TextDecoration.lineThrough : null,
                      color: isPaid ? Colors.grey : null,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    CurrencyFormatter.format(inst.amount),
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                      color: isPaid ? Colors.grey : null,
                    ),
                  ),
                  const SizedBox(width: 12),
                  if (!isPaid)
                    SizedBox(
                      height: 28,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          backgroundColor: AppColors.primary,
                        ),
                        onPressed: () => _payInstallmentModal(context, state, item.id, inst.id, inst.amount),
                        child: const Text('Pay Early', style: TextStyle(fontSize: 11)),
                      ),
                    ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  void _payInstallmentModal(BuildContext context, AppState state, String purchaseId, String installmentId, double amount) {
    final pinController = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Confirm Payment'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Pay ${CurrencyFormatter.format(amount)} ahead of due date with 0 fees?'),
            const SizedBox(height: 12),
            TextField(
              controller: pinController,
              keyboardType: TextInputType.number,
              obscureText: true,
              maxLength: 4,
              decoration: const InputDecoration(labelText: 'Enter PIN (demo: 1234)'),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              final ok = state.payInstallment(
                purchaseId: purchaseId,
                installmentId: installmentId,
                pin: pinController.text,
              );
              Navigator.pop(ctx);
              if (ok) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Installment paid successfully! Cashback credited.')),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Invalid PIN. Please try again.')),
                );
              }
            },
            child: const Text('Authorize'),
          ),
        ],
      ),
    );
  }
}
