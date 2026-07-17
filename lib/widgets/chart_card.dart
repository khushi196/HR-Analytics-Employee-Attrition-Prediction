// lib/widgets/chart_card.dart
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ChartCard extends StatelessWidget {
  final String title;
  final String badge;
  final Widget child;
  final double? height;

  const ChartCard({
    super.key,
    required this.title,
    required this.badge,
    required this.child,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(title,
                    style: const TextStyle(
                      fontSize: 14, fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withAlpha(25),
                    border: Border.all(color: AppColors.primary.withAlpha(50)),
                    borderRadius: BorderRadius.circular(99),
                  ),
                  child: Text(badge,
                    style: const TextStyle(
                      fontSize: 10, color: AppColors.primaryL,
                      fontWeight: FontWeight.w600, letterSpacing: 0.5,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(height: height ?? 220, child: child),
          ],
        ),
      ),
    );
  }
}
