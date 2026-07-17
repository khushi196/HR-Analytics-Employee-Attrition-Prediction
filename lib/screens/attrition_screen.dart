// lib/screens/attrition_screen.dart
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:provider/provider.dart';
import '../providers/hr_data_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/chart_card.dart';

class AttritionScreen extends StatelessWidget {
  const AttritionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final prov = context.watch<HrDataProvider>();
    return SingleChildScrollView(
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ShaderMask(
            shaderCallback: (b) => const LinearGradient(
              colors: [AppColors.textPrimary, AppColors.textSecondary],
            ).createShader(b),
            child: const Text('Attrition Deep Dive',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800,
                letterSpacing: -0.5, color: Colors.white)),
          ),
          const SizedBox(height: 4),
          const Text('Granular analysis of attrition drivers and demographic breakdowns',
            style: TextStyle(fontSize: 13, color: AppColors.textMuted)),
          const SizedBox(height: 24),

          // Feature importance
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    const Text('Top Attrition Risk Drivers',
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withAlpha(25),
                        border: Border.all(color: AppColors.primary.withAlpha(50)),
                        borderRadius: BorderRadius.circular(99),
                      ),
                      child: const Text('Feature Importance',
                        style: TextStyle(fontSize: 10, color: AppColors.primaryL,
                          fontWeight: FontWeight.w600)),
                    ),
                  ]),
                  const SizedBox(height: 16),
                  ..._drivers.map((d) => _driverRow(d[0] as String,
                    d[1] as double, d[2] as Color)),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),
          Row(children: [
            Expanded(child: ChartCard(
              title: 'Attrition by Marital Status',
              badge: 'Bar Chart',
              height: 220,
              child: _maritalChart(prov),
            )),
            const SizedBox(width: 16),
            Expanded(child: ChartCard(
              title: 'Income Band Distribution',
              badge: 'Stacked Bar',
              height: 220,
              child: _incomeBandChart(prov),
            )),
          ]),
          const SizedBox(height: 16),
          Row(children: [
            Expanded(child: ChartCard(
              title: 'Attrition Rate by Job Role',
              badge: 'Horizontal Bar',
              height: 260,
              child: _roleChart(prov),
            )),
            const SizedBox(width: 16),
            Expanded(child: ChartCard(
              title: 'Tenure Distribution',
              badge: 'Stacked Bar',
              height: 260,
              child: _tenureChart(prov),
            )),
          ]),
        ],
      ),
    );
  }

  static const _drivers = [
    ['Overtime Required',                88.0, AppColors.danger],
    ['Job Satisfaction ≤ 2',            82.0, AppColors.danger],
    ['Work-Life Balance Poor',           78.0, AppColors.warning],
    ['Environment Satisfaction ≤ 2',    74.0, AppColors.warning],
    ['Monthly Income < \$4,000',         70.0, AppColors.warning],
    ['Frequent Business Travel',         64.0, AppColors.info],
    ['Years Since Promotion > 4',       60.0, AppColors.info],
    ['Age < 30',                         56.0, AppColors.success],
    ['Distance from Home > 20km',       52.0, AppColors.success],
    ['No Stock Options',                 46.0, AppColors.success],
  ];

  Widget _driverRow(String label, double pct, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(children: [
        SizedBox(
          width: 220,
          child: Text(label,
            style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
        ),
        Expanded(
          child: Stack(children: [
            Container(
              height: 22,
              decoration: BoxDecoration(
                color: Colors.white.withAlpha(10),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            FractionallySizedBox(
              widthFactor: pct / 100,
              child: Container(
                height: 22,
                decoration: BoxDecoration(
                  color: color.withAlpha(200),
                  borderRadius: BorderRadius.circular(4),
                ),
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.only(right: 8),
                child: Text('${pct.toInt()}%',
                  style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700,
                    color: Colors.white)),
              ),
            ),
          ]),
        ),
      ]),
    );
  }

  Widget _maritalChart(HrDataProvider p) {
    const types = ['Single','Married','Divorced'];
    final attByM = p.groupAttritionBy((e) => e.maritalStatus);
    const colors = [AppColors.warning, AppColors.success, AppColors.info];
    return BarChart(BarChartData(
      backgroundColor: Colors.transparent,
      barGroups: types.asMap().entries.map((entry) {
        final i = entry.key;
        final t = entry.value;
        return BarChartGroupData(x: i, barRods: [
          BarChartRodData(toY: (attByM[t] ?? 0).toDouble(),
            color: colors[i], width: 28, borderRadius: BorderRadius.circular(4)),
        ]);
      }).toList(),
      titlesData: FlTitlesData(
        bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 24,
          getTitlesWidget: (v, m) {
            final i = v.toInt();
            if (i < 0 || i >= types.length) return const SizedBox();
            return Padding(padding: const EdgeInsets.only(top: 4),
              child: Text(types[i], style: const TextStyle(fontSize: 10, color: AppColors.textMuted)));
          })),
        leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 32,
          getTitlesWidget: (v, m) => Text(v.toInt().toString(),
            style: const TextStyle(fontSize: 10, color: AppColors.textMuted)))),
        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      ),
      gridData: FlGridData(getDrawingHorizontalLine: (_) => FlLine(color: AppColors.border, strokeWidth: 1),
        getDrawingVerticalLine: (_) => FlLine(color: Colors.transparent)),
      borderData: FlBorderData(show: false),
    ));
  }

  String _incomeBand(int inc) {
    if (inc < 5000) return '<\$5k';
    if (inc < 10000) return '\$5k-10k';
    if (inc < 15000) return '\$10k-15k';
    return '\$15k+';
  }

  Widget _incomeBandChart(HrDataProvider p) {
    const bands = ['<\$5k','\$5k-10k','\$10k-15k','\$15k+'];
    final attByI  = p.groupAttritionBy((e) => _incomeBand(e.monthlyIncome));
    final stayMap = <String, int>{};
    for (final e in p.stayed) {
      final k = _incomeBand(e.monthlyIncome);
      stayMap[k] = (stayMap[k] ?? 0) + 1;
    }
    return BarChart(BarChartData(
      backgroundColor: Colors.transparent,
      barGroups: bands.asMap().entries.map((entry) {
        final i = entry.key;
        final b = entry.value;
        final att  = (attByI[b]  ?? 0).toDouble();
        final stay = (stayMap[b] ?? 0).toDouble();
        return BarChartGroupData(x: i, barsSpace: 0, barRods: [
          BarChartRodData(
            toY: att + stay,
            rodStackItems: [
              BarChartRodStackItem(0, stay, AppColors.primary.withAlpha(130)),
              BarChartRodStackItem(stay, att + stay, AppColors.danger),
            ],
            width: 30, borderRadius: BorderRadius.circular(4),
          ),
        ]);
      }).toList(),
      titlesData: FlTitlesData(
        bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 24,
          getTitlesWidget: (v, m) {
            final i = v.toInt();
            if (i < 0 || i >= bands.length) return const SizedBox();
            return Padding(padding: const EdgeInsets.only(top: 3),
              child: Text(bands[i], style: const TextStyle(fontSize: 9, color: AppColors.textMuted)));
          })),
        leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 32,
          getTitlesWidget: (v, m) => Text(v.toInt().toString(),
            style: const TextStyle(fontSize: 10, color: AppColors.textMuted)))),
        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      ),
      gridData: FlGridData(getDrawingHorizontalLine: (_) => FlLine(color: AppColors.border, strokeWidth: 1),
        getDrawingVerticalLine: (_) => FlLine(color: Colors.transparent)),
      borderData: FlBorderData(show: false),
    ));
  }

  Widget _roleChart(HrDataProvider p) {
    final allRoles = p.filtered.map((e) => e.jobRole).toSet().take(8).toList();
    final totByRole = p.groupAllBy((e) => e.jobRole);
    final attByRole = p.groupAttritionBy((e) => e.jobRole);
    final rates = allRoles.map((r) =>
      totByRole[r] != null && totByRole[r]! > 0
        ? (attByRole[r] ?? 0) / totByRole[r]! * 100 : 0.0
    ).toList();
    // sort by rate desc
    final sorted = List.generate(allRoles.length, (i) => i)
      ..sort((a, b) => rates[b].compareTo(rates[a]));

    return BarChart(BarChartData(
      backgroundColor: Colors.transparent,
      minY: 0, maxY: 100,
      barGroups: sorted.asMap().entries.map((entry) {
        final i  = entry.key;
        final si = entry.value;
        final r  = rates[si];
        final color = r > 80 ? AppColors.danger :
                      r > 60 ? AppColors.warning :
                      r > 40 ? AppColors.info : AppColors.success;
        return BarChartGroupData(x: i, barRods: [
          BarChartRodData(toY: r, color: color.withAlpha(200),
            width: 18, borderRadius: BorderRadius.circular(4)),
        ]);
      }).toList(),
      titlesData: FlTitlesData(
        bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 56,
          getTitlesWidget: (v, m) {
            final i = v.toInt();
            if (i < 0 || i >= sorted.length) return const SizedBox();
            final label = allRoles[sorted[i]];
            final short = label.length > 10 ? '${label.substring(0, 9)}…' : label;
            return Padding(padding: const EdgeInsets.only(top: 4),
              child: Text(short, style: const TextStyle(fontSize: 9, color: AppColors.textMuted),
                textAlign: TextAlign.center));
          })),
        leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 32,
          getTitlesWidget: (v, m) => Text('${v.toInt()}%',
            style: const TextStyle(fontSize: 9, color: AppColors.textMuted)))),
        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      ),
      gridData: FlGridData(getDrawingHorizontalLine: (_) => FlLine(color: AppColors.border, strokeWidth: 1),
        getDrawingVerticalLine: (_) => FlLine(color: Colors.transparent)),
      borderData: FlBorderData(show: false),
    ));
  }

  String _tenureBucket(int y) {
    if (y <= 1) return '0-1';
    if (y <= 3) return '2-3';
    if (y <= 5) return '4-5';
    if (y <= 10) return '6-10';
    if (y <= 15) return '11-15';
    if (y <= 20) return '16-20';
    return '21+';
  }

  Widget _tenureChart(HrDataProvider p) {
    const buckets = ['0-1','2-3','4-5','6-10','11-15','16-20','21+'];
    final attByT  = p.groupAttritionBy((e) => _tenureBucket(e.yearsAtCompany));
    final stayMap = <String, int>{};
    for (final e in p.stayed) {
      final k = _tenureBucket(e.yearsAtCompany);
      stayMap[k] = (stayMap[k] ?? 0) + 1;
    }
    return BarChart(BarChartData(
      backgroundColor: Colors.transparent,
      barGroups: buckets.asMap().entries.map((entry) {
        final i = entry.key;
        final b = entry.value;
        final att  = (attByT[b]  ?? 0).toDouble();
        final stay = (stayMap[b] ?? 0).toDouble();
        return BarChartGroupData(x: i, barsSpace: 0, barRods: [
          BarChartRodData(
            toY: att + stay,
            rodStackItems: [
              BarChartRodStackItem(0, stay, AppColors.primary.withAlpha(140)),
              BarChartRodStackItem(stay, att + stay, AppColors.danger),
            ],
            width: 22, borderRadius: BorderRadius.circular(4),
          ),
        ]);
      }).toList(),
      titlesData: FlTitlesData(
        bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 24,
          getTitlesWidget: (v, m) {
            final i = v.toInt();
            if (i < 0 || i >= buckets.length) return const SizedBox();
            return Padding(padding: const EdgeInsets.only(top: 3),
              child: Text(buckets[i], style: const TextStyle(fontSize: 9, color: AppColors.textMuted)));
          })),
        leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 32,
          getTitlesWidget: (v, m) => Text(v.toInt().toString(),
            style: const TextStyle(fontSize: 10, color: AppColors.textMuted)))),
        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      ),
      gridData: FlGridData(getDrawingHorizontalLine: (_) => FlLine(color: AppColors.border, strokeWidth: 1),
        getDrawingVerticalLine: (_) => FlLine(color: Colors.transparent)),
      borderData: FlBorderData(show: false),
    ));
  }
}
