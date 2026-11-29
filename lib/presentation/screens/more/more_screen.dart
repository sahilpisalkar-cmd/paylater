import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../main.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final user = state.user;
    final isDark = state.isDarkMode;

    return Scaffold(
      appBar: AppBar(
        title: const Text('More & Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Profile Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark ? AppColors.surfaceDark : Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: isDark ? AppColors.borderDark : AppColors.borderLight),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: AppColors.primaryContainer,
                  child: Text(
                    user.name.substring(0, 1),
                    style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 22),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(user.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                          if (user.isMember) ...[
                            const SizedBox(width: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.amber.shade100,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: const Text('PLUS', style: TextStyle(color: Colors.amber, fontWeight: FontWeight.bold, fontSize: 10)),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(user.mobile, style: const TextStyle(color: Color(0xFF64748B), fontSize: 13)),
                      Text(user.email, style: const TextStyle(color: Color(0xFF64748B), fontSize: 12)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Financial & Plans Section (PRD 9.7)
          _buildSectionHeader('FINANCIAL & SERVICES'),
          _buildTile(
            icon: Icons.travel_explore,
            title: 'Travel eSIM Plans',
            subtitle: 'International 5G data for Dubai, Switzerland, Thailand',
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Travel data plans: Dubai 15GB (₹1,850), Swiss 20GB (₹2,890).')),
              );
            },
          ),
          _buildTile(
            icon: Icons.phone_android,
            title: 'Mobile Recharge Plans',
            subtitle: 'Browse Jio, Airtel & Vi 5G plans with PayLater',
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Mobile plans: Jio 84-Day 5G (₹859) payable in 4 splits.')),
              );
            },
          ),
          _buildTile(
            icon: Icons.insights,
            title: 'Insights & Spending Trends',
            subtitle: 'Category breakdowns, repayment history & savings rate',
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Top spending category: Electronics (64%), Food (18%).')),
              );
            },
          ),
          const SizedBox(height: 20),

          // Preferences & Controls
          _buildSectionHeader('PREFERENCES & SECURITY'),
          SwitchListTile(
            secondary: const Icon(Icons.dark_mode_outlined, color: AppColors.primary),
            title: const Text('Dark Mode'),
            subtitle: const Text('Switch between light and dark themes'),
            value: state.isDarkMode,
            onChanged: (_) => state.toggleTheme(),
          ),
          SwitchListTile(
            secondary: const Icon(Icons.visibility_off_outlined, color: AppColors.primary),
            title: const Text('Hide Purchasing Power'),
            subtitle: const Text('Mask your available limit on the dashboard'),
            value: user.hidePurchasingPower,
            onChanged: (_) => state.toggleHidePurchasingPower(),
          ),
          SwitchListTile(
            secondary: const Icon(Icons.autorenew, color: AppColors.primary),
            title: const Text('Autopay Installments'),
            subtitle: const Text('Automatically deduct on due dates with pre-debit alert'),
            value: user.autopayEnabled,
            onChanged: (_) => state.toggleAutopay(),
          ),
          const SizedBox(height: 20),

          // Support & Help
          _buildSectionHeader('SUPPORT & LEGAL'),
          _buildTile(
            icon: Icons.help_outline,
            title: 'Help Center & FAQs',
            subtitle: 'Learn about Pay in 4, interest calculation & policies',
            onTap: () {},
          ),
          _buildTile(
            icon: Icons.chat_outlined,
            title: 'Chat with Customer Support',
            subtitle: '24/7 dedicated assistance',
            onTap: () {},
          ),
          _buildTile(
            icon: Icons.eco_outlined,
            title: 'Sustainability Pledge',
            subtitle: 'Responsible lending and green commitments',
            onTap: () {},
          ),
          const SizedBox(height: 12),

          // Log out
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.redAccent),
            title: const Text('Log Out', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Session cleared. (Demo data retained locally)')),
              );
            },
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(
        title,
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF94A3B8), letterSpacing: 0.8),
      ),
    );
  }

  Widget _buildTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.primaryContainer,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: AppColors.primary, size: 22),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 12, color: Color(0xFF64748B))),
      trailing: const Icon(Icons.chevron_right, size: 20, color: Color(0xFF94A3B8)),
      onTap: onTap,
    );
  }
}
