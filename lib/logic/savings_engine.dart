import '../data/models/savings_goal_model.dart';

class SavingsGoalPreset {
  final String id;
  final String name;
  final double defaultTarget;
  final String category;
  final String icon;
  final String coverImage;
  final int defaultMonths;

  const SavingsGoalPreset({
    required this.id,
    required this.name,
    required this.defaultTarget,
    required this.category,
    required this.icon,
    required this.coverImage,
    required this.defaultMonths,
  });
}

class SavingsEngine {
  static const List<SavingsGoalPreset> presets = [
    SavingsGoalPreset(
      id: 'goal_dubai',
      name: 'Trip to Dubai 🇦🇪',
      defaultTarget: 150000,
      category: 'Trip',
      icon: '✈️',
      coverImage: 'https://images.unsplash.com/photo-1512453979798-5ea266f8880c?w=600&auto=format&fit=crop&q=80',
      defaultMonths: 6,
    ),
    SavingsGoalPreset(
      id: 'goal_switzerland',
      name: 'Switzerland Vacation 🇨🇭',
      defaultTarget: 250000,
      category: 'Trip',
      icon: '🏔️',
      coverImage: 'https://images.unsplash.com/photo-1530122037265-a5f1f91d3b99?w=600&auto=format&fit=crop&q=80',
      defaultMonths: 10,
    ),
    SavingsGoalPreset(
      id: 'goal_thailand',
      name: 'Thailand Beach Getaway 🇹🇭',
      defaultTarget: 80000,
      category: 'Trip',
      icon: '🏝️',
      coverImage: 'https://images.unsplash.com/photo-1506665531195-3566af2b4dfa?w=600&auto=format&fit=crop&q=80',
      defaultMonths: 4,
    ),
    SavingsGoalPreset(
      id: 'goal_car',
      name: 'New Car Down Payment 🚗',
      defaultTarget: 500000,
      category: 'Car',
      icon: '🚗',
      coverImage: 'https://images.unsplash.com/photo-1503376780353-7e6692767b70?w=600&auto=format&fit=crop&q=80',
      defaultMonths: 18,
    ),
    SavingsGoalPreset(
      id: 'goal_bike',
      name: 'Electric Superbike 🏍️',
      defaultTarget: 120000,
      category: 'Bike',
      icon: '⚡',
      coverImage: 'https://images.unsplash.com/photo-1558981403-c5f9899a28bc?w=600&auto=format&fit=crop&q=80',
      defaultMonths: 8,
    ),
  ];

  /// Determine if a transaction hits a milestone (25%, 50%, 75%, 100%)
  static String? checkMilestoneReached({
    required double oldSaved,
    required double newSaved,
    required double target,
  }) {
    if (target <= 0) return null;
    final oldPct = (oldSaved / target) * 100;
    final newPct = (newSaved / target) * 100;

    final milestones = [100, 75, 50, 25];
    for (final m in milestones) {
      if (oldPct < m && newPct >= m) {
        if (m == 100) return '🎉 Congratulations! You reached 100% of your savings goal!';
        return '🚀 Awesome progress! You achieved the $m% savings milestone!';
      }
    }
    return null;
  }
}
