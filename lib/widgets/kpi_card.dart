// lib/widgets/kpi_card.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';

class KpiCard extends StatelessWidget {
  final String value;
  final String label;
  final String trend;
  final bool trendUp;
  final bool trendNeutral;
  final IconData icon;
  final Color color;

  const KpiCard({
    super.key,
    required this.value,
    required this.label,
    required this.trend,
    required this.icon,
    required this.color,
    this.trendUp = false,
    this.trendNeutral = false,
  });

  @override
  Widget build(BuildContext context) {
    final trendColor = trendNeutral
        ? AppColors.textMuted
        : trendUp ? AppColors.success : AppColors.danger;

    return Card(
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [color.withAlpha(12), Colors.transparent],
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 44, height: 44,
              decoration: BoxDecoration(
                color: color.withAlpha(30),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(value,
                    style: TextStyle(
                      fontSize: 22, fontWeight: FontWeight.w800,
                      color: color, letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(label,
                    style: const TextStyle(
                      fontSize: 12, color: AppColors.textSecondary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(trend,
                    style: TextStyle(
                      fontSize: 11, color: trendColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    )
    .animate()
    .fadeIn(duration: 400.ms)
    .slideY(begin: 0.08, end: 0, duration: 400.ms, curve: Curves.easeOut);
  }
}
