// lib/widgets/sidebar.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../providers/hr_data_provider.dart';

class AppSidebar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelect;

  const AppSidebar({
    super.key,
    required this.selectedIndex,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260,
      color: AppColors.bgSurface,
      child: Column(
        children: [
          // Logo
          Container(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: AppColors.border)),
            ),
            child: Row(
              children: [
                Container(
                  width: 40, height: 40,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppColors.primary, AppColors.purple],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [BoxShadow(color: AppColors.primary.withAlpha(100), blurRadius: 20)],
                  ),
                  child: const Icon(Icons.people_outline, color: Colors.white, size: 20),
                ),
                const SizedBox(width: 12),
                RichText(
                  text: const TextSpan(
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
                    children: [
                      TextSpan(text: 'HR', style: TextStyle(color: AppColors.textPrimary)),
                      TextSpan(text: 'Analytics', style: TextStyle(color: AppColors.primaryL)),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Nav items
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _sectionLabel('NAVIGATION'),
                const SizedBox(height: 4),
                _navItem(Icons.grid_view_rounded,      'Overview',          0),
                _navItem(Icons.show_chart_rounded,     'Attrition Analysis', 1),
                _navItem(Icons.warning_amber_rounded,  'Risk Predictor',    2),
                _navItem(Icons.shield_outlined,        'Retention Strategy',3),
                _navItem(Icons.storage_rounded,        'Dataset Explorer',  4),
              ],
            ),
          ),

          const SizedBox(height: 16),
          const Divider(color: AppColors.border, height: 1),
          const SizedBox(height: 12),

          // Filters
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: _FiltersSection(),
          ),

          const Spacer(),
          // Status badge
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.bgCard,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                Container(
                  width: 7, height: 7,
                  decoration: BoxDecoration(
                    color: AppColors.success,
                    shape: BoxShape.circle,
                    boxShadow: [BoxShadow(color: AppColors.success.withAlpha(150), blurRadius: 6)],
                  ),
                ),
                const SizedBox(width: 8),
                const Text('Live Dataset · 1,470 records',
                  style: TextStyle(fontSize: 11, color: AppColors.textMuted)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionLabel(String t) => Padding(
    padding: const EdgeInsets.fromLTRB(8, 6, 8, 2),
    child: Text(t, style: const TextStyle(
      fontSize: 10, color: AppColors.textMuted,
      fontWeight: FontWeight.w700, letterSpacing: 1.5,
    )),
  );

  Widget _navItem(IconData icon, String label, int index) {
    final isActive = selectedIndex == index;
    return GestureDetector(
      onTap: () => onSelect(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.symmetric(vertical: 2),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: isActive ? AppColors.primary.withAlpha(38) : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: isActive
              ? Border(left: BorderSide(color: AppColors.primary, width: 2))
              : null,
        ),
        child: Row(
          children: [
            Icon(icon,
              size: 18,
              color: isActive ? AppColors.primaryL : AppColors.textSecondary,
            ),
            const SizedBox(width: 10),
            Text(label,
              style: TextStyle(
                fontSize: 14, fontWeight: FontWeight.w500,
                color: isActive ? AppColors.primaryL : AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FiltersSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final prov = context.watch<HrDataProvider>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('FILTERS', style: TextStyle(
          fontSize: 10, color: AppColors.textMuted,
          fontWeight: FontWeight.w700, letterSpacing: 1.5,
        )),
        const SizedBox(height: 10),
        _filterDropdown('Department', prov.deptFilter, [
          {'all': 'All Departments'}, {'Engineering': 'Engineering'},
          {'Sales': 'Sales'}, {'HR': 'HR'}, {'Finance': 'Finance'},
          {'Marketing': 'Marketing'}, {'Operations': 'Operations'},
          {'Legal': 'Legal'}, {'IT Support': 'IT Support'},
        ], prov.setDept),
        const SizedBox(height: 8),
        _filterDropdown('Attrition', prov.attritionFilter, [
          {'all': 'All Employees'}, {'Yes': 'Left (Yes)'}, {'No': 'Stayed (No)'},
        ], prov.setAttrition),
        const SizedBox(height: 8),
        _filterDropdown('Risk Level', prov.riskFilter, [
          {'all': 'All Levels'}, {'critical': 'Critical (81-100)'},
          {'high': 'High (61-80)'}, {'medium': 'Medium (31-60)'}, {'low': 'Low (0-30)'},
        ], prov.setRisk),
      ],
    );
  }

  Widget _filterDropdown(String label, String current,
      List<Map<String, String>> options, ValueChanged<String> onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(
          fontSize: 11, color: AppColors.textMuted,
          fontWeight: FontWeight.w600, letterSpacing: 0.8,
        )),
        const SizedBox(height: 5),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: AppColors.bgCard,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppColors.border),
          ),
          child: DropdownButton<String>(
            value: current,
            isExpanded: true,
            underline: const SizedBox(),
            dropdownColor: AppColors.bgCard,
            style: const TextStyle(fontSize: 12, color: AppColors.textPrimary),
            items: options.map((m) {
              final key = m.keys.first;
              final val = m.values.first;
              return DropdownMenuItem(value: key, child: Text(val));
            }).toList(),
            onChanged: (v) { if (v != null) onChanged(v); },
          ),
        ),
      ],
    );
  }
}
