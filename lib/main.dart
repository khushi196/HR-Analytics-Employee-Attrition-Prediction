// lib/main.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'theme/app_theme.dart';
import 'providers/hr_data_provider.dart';
import 'providers/predictor_provider.dart';
import 'widgets/sidebar.dart';
import 'screens/overview_screen.dart';
import 'screens/attrition_screen.dart';
import 'screens/risk_screen.dart';
import 'screens/retention_screen.dart';
import 'screens/data_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => HrDataProvider()),
        ChangeNotifierProvider(create: (_) => PredictorProvider()),
      ],
      child: const HrAnalyticsApp(),
    ),
  );
}

class HrAnalyticsApp extends StatelessWidget {
  const HrAnalyticsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HR Analytics — Employee Attrition Prediction',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      home: const _Shell(),
    );
  }
}

class _Shell extends StatefulWidget {
  const _Shell();

  @override
  State<_Shell> createState() => _ShellState();
}

class _ShellState extends State<_Shell> {
  int _selectedIndex = 0;

  static const _screens = [
    OverviewScreen(),
    AttritionScreen(),
    RiskScreen(),
    RetentionScreen(),
    DataScreen(),
  ];

  static const _titles = [
    'Overview',
    'Attrition Analysis',
    'Risk Predictor',
    'Retention Strategy',
    'Dataset Explorer',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // ── Sidebar ──────────────────────────────────────────
          AppSidebar(
            selectedIndex: _selectedIndex,
            onSelect: (i) => setState(() => _selectedIndex = i),
          ),
          // ── Vertical Divider ─────────────────────────────────
          const VerticalDivider(width: 1, color: AppColors.border),
          // ── Main Area ────────────────────────────────────────
          Expanded(
            child: Column(
              children: [
                // Topbar
                Container(
                  height: 64,
                  color: AppColors.bgSurface.withAlpha(230),
                  child: Row(
                    children: [
                      const SizedBox(width: 24),
                      // Breadcrumb
                      const Text('HR Analytics',
                        style: TextStyle(fontSize: 13, color: AppColors.textMuted)),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8),
                        child: Text('›', style: TextStyle(color: AppColors.textMuted)),
                      ),
                      Text(_titles[_selectedIndex],
                        style: const TextStyle(fontSize: 13,
                          fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                      const Spacer(),
                      // Refresh badge
                      Row(children: [
                        const Icon(Icons.refresh, size: 14, color: AppColors.textMuted),
                        const SizedBox(width: 5),
                        const Text('Refreshed: July 2026',
                          style: TextStyle(fontSize: 12, color: AppColors.textMuted)),
                      ]),
                      const SizedBox(width: 16),
                      // Avatar
                      Container(
                        width: 34, height: 34,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [AppColors.primary, AppColors.purple],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          shape: BoxShape.circle,
                          boxShadow: [BoxShadow(
                            color: AppColors.primary.withAlpha(100), blurRadius: 12)],
                        ),
                        child: const Center(
                          child: Text('KP',
                            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700,
                              color: Colors.white)),
                        ),
                      ),
                      const SizedBox(width: 24),
                    ],
                  ),
                ),
                const Divider(height: 1, color: AppColors.border),
                // Content area
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 280),
                    transitionBuilder: (child, animation) => FadeTransition(
                      opacity: animation,
                      child: SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(0, 0.03),
                          end: Offset.zero,
                        ).animate(CurvedAnimation(
                          parent: animation, curve: Curves.easeOut)),
                        child: child,
                      ),
                    ),
                    child: KeyedSubtree(
                      key: ValueKey(_selectedIndex),
                      child: _screens[_selectedIndex],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
