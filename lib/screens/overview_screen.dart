// lib/screens/overview_screen.dart
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:provider/provider.dart';
import '../providers/hr_data_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/kpi_card.dart';
import '../widgets/chart_card.dart';

const _depts = ['Sales','Engineering','HR','Finance','Marketing','Operations','Legal','IT Support'];

class OverviewScreen extends StatelessWidget {
  const OverviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final prov = context.watch<HrDataProvider>();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _pageHeader(),
          const SizedBox(height: 24),
          _kpiRow(prov),
          const SizedBox(height: 20),
          Row(children: [
            Expanded(flex: 2, child: ChartCard(
              title: 'Attrition by Department',
              badge: 'Bar + Line',
              height: 240,
              child: _deptChart(prov),
            )),
            const SizedBox(width: 16),
            Expanded(child: ChartCard(
              title: 'Risk Level Distribution',
              badge: 'Donut',
              height: 240,
              child: _riskDonut(prov),
            )),
          ]),
          const SizedBox(height: 16),
          Row(children: [
            Expanded(child: ChartCard(
              title: 'Attrition by Age Group',
              badge: 'Stacked Bar',
              height: 220,
              child: _ageChart(prov),
            )),
            const SizedBox(width: 16),
            Expanded(child: ChartCard(
              title: 'Job Satisfaction vs Attrition',
              badge: 'Grouped Bar',
              height: 220,
              child: _satisfactionChart(prov),
            )),
            const SizedBox(width: 16),
            Expanded(child: ChartCard(
              title: 'Work-Life Balance Radar',
              badge: 'Radar',
              height: 220,
              child: _radarChart(prov),
            )),
          ]),
          const SizedBox(height: 16),
          Row(children: [
            Expanded(flex: 2, child: ChartCard(
              title: 'Avg Income vs Attrition Rate by Dept',
              badge: 'Multi-Axis',
              height: 220,
              child: _incomeChart(prov),
            )),
            const SizedBox(width: 16),
            Expanded(child: ChartCard(
              title: 'Business Travel Impact',
              badge: 'Pie Chart',
              height: 220,
              child: _travelPie(prov),
            )),
          ]),
        ],
      ),
    );
  }

  Widget _pageHeader() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      ShaderMask(
        shaderCallback: (b) => const LinearGradient(
          colors: [AppColors.textPrimary, AppColors.textSecondary],
        ).createShader(b),
        child: const Text('Workforce Overview',
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800,
            letterSpacing: -0.5, color: Colors.white)),
      ),
      const SizedBox(height: 4),
      const Text('Executive summary of employee attrition metrics and key risk indicators',
        style: TextStyle(fontSize: 13, color: AppColors.textMuted)),
    ],
  );

  Widget _kpiRow(HrDataProvider p) {
    return Wrap(
      spacing: 14, runSpacing: 14,
      children: [
        _kpiWrap(KpiCard(
          value: p.total.toString(),
          label: 'Total Employees',
          trend: '↑ Active Workforce',
          icon: Icons.people_outline,
          color: AppColors.primary,
          trendUp: true,
        )),
        _kpiWrap(KpiCard(
          value: p.attritionCount.toString(),
          label: 'Attrition Cases',
          trend: '▼ ${(p.attritionCount / p.total * 100).toStringAsFixed(1)}% Rate',
          icon: Icons.warning_amber_rounded,
          color: AppColors.danger,
        )),
        _kpiWrap(KpiCard(
          value: p.highRiskCount.toString(),
          label: 'High Risk Employees',
          trend: '▼ Risk Score > 60',
          icon: Icons.error_outline,
          color: AppColors.warning,
        )),
        _kpiWrap(KpiCard(
          value: '\$${p.avgIncomeHighRisk.round().toString()}',
          label: 'Avg Income (High Risk)',
          trend: '↑ Monthly avg',
          icon: Icons.attach_money,
          color: AppColors.success,
          trendUp: true,
        )),
        _kpiWrap(KpiCard(
          value: '${p.avgTenureAttrition.toStringAsFixed(1)} yrs',
          label: 'Avg Tenure (Attrition)',
          trend: '→ Monitoring',
          icon: Icons.calendar_today_outlined,
          color: AppColors.info,
          trendNeutral: true,
        )),
        _kpiWrap(KpiCard(
          value: '${p.otRateAttrition.toStringAsFixed(0)}%',
          label: 'Overtime (Attrition)',
          trend: '▼ vs ${(p.filtered.where((e) => e.overTime == "Yes").length / p.total * 100).toStringAsFixed(0)}% overall',
          icon: Icons.access_time,
          color: AppColors.purple,
        )),
      ],
    );
  }

  Widget _kpiWrap(Widget child) => SizedBox(width: 220, child: child);

  Widget _deptChart(HrDataProvider p) {
    final totalByDept = p.groupAllBy((e) => e.department);
    final attByDept   = p.groupAttritionBy((e) => e.department);
    return BarChart(
      BarChartData(
        backgroundColor: Colors.transparent,
        barGroups: _depts.asMap().entries.map((entry) {
          final i = entry.key;
          final d = entry.value;
          final total = (totalByDept[d] ?? 0).toDouble();
          final att   = (attByDept[d]   ?? 0).toDouble();
          return BarChartGroupData(x: i, barsSpace: 4, barRods: [
            BarChartRodData(toY: total, color: AppColors.primary.withAlpha(80),
              width: 12, borderRadius: BorderRadius.circular(3)),
            BarChartRodData(toY: att, color: AppColors.danger,
              width: 12, borderRadius: BorderRadius.circular(3)),
          ]);
        }).toList(),
        titlesData: FlTitlesData(
          leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true,
            reservedSize: 36, getTitlesWidget: (v, m) =>
              Text(v.toInt().toString(), style: const TextStyle(fontSize: 10, color: AppColors.textMuted)))),
          bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true,
            reservedSize: 28, getTitlesWidget: (v, m) {
              const labels = ['Sales','Eng','HR','Fin','Mkt','Ops','Legal','IT'];
              final i = v.toInt();
              if (i < 0 || i >= labels.length) return const SizedBox();
              return Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(labels[i], style: const TextStyle(fontSize: 9, color: AppColors.textMuted)),
              );
            })),
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        gridData: FlGridData(
          getDrawingHorizontalLine: (_) => FlLine(color: AppColors.border, strokeWidth: 1),
          getDrawingVerticalLine: (_) => FlLine(color: Colors.transparent),
        ),
        borderData: FlBorderData(show: false),
      ),
    );
  }

  Widget _riskDonut(HrDataProvider p) {
    final dist = p.riskDistribution();
    final keys = ['Critical','High','Medium','Low'];
    final colors = [AppColors.danger, AppColors.warning, AppColors.info, AppColors.success];
    final vals = keys.map((k) => dist[k]!['count']!.toDouble()).toList();
    return Column(
      children: [
        Expanded(
          child: PieChart(PieChartData(
            sectionsSpace: 2,
            centerSpaceRadius: 50,
            sections: keys.asMap().entries.map((e) {
              final pct = p.total > 0 ? vals[e.key] / p.total * 100 : 0;
              return PieChartSectionData(
                value: vals[e.key],
                color: colors[e.key].withAlpha(210),
                radius: 45,
                title: '${pct.toStringAsFixed(0)}%',
                titleStyle: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.white),
              );
            }).toList(),
          )),
        ),
        Wrap(spacing: 10, runSpacing: 4,
          children: keys.asMap().entries.map((e) => Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(width: 8, height: 8, decoration: BoxDecoration(
                color: colors[e.key], borderRadius: BorderRadius.circular(2))),
              const SizedBox(width: 4),
              Text('${keys[e.key]}: ${vals[e.key].toInt()}',
                style: const TextStyle(fontSize: 10, color: AppColors.textSecondary)),
            ],
          )).toList(),
        ),
      ],
    );
  }

  String _ageGroup(int age) {
    if (age < 25) return '18-24';
    if (age < 30) return '25-29';
    if (age < 35) return '30-34';
    if (age < 40) return '35-39';
    if (age < 45) return '40-44';
    if (age < 50) return '45-49';
    return '50+';
  }

  Widget _ageChart(HrDataProvider p) {
    const groups = ['18-24','25-29','30-34','35-39','40-44','45-49','50+'];
    final attByAge  = p.groupAttritionBy((e) => _ageGroup(e.age));
    final stayByAge = p.groupAllBy((e) => _ageGroup(e.age));
    return BarChart(BarChartData(
      backgroundColor: Colors.transparent,
      barGroups: groups.asMap().entries.map((entry) {
        final i = entry.key;
        final g = entry.value;
        final att  = (attByAge[g]  ?? 0).toDouble();
        final stay = ((stayByAge[g] ?? 0) - att).toDouble();
        return BarChartGroupData(x: i, barsSpace: 0, barRods: [
          BarChartRodData(
            toY: att + stay,
            rodStackItems: [
              BarChartRodStackItem(0, stay, AppColors.primary.withAlpha(130)),
              BarChartRodStackItem(stay, att + stay, AppColors.danger),
            ],
            width: 22, borderRadius: BorderRadius.circular(3),
          ),
        ]);
      }).toList(),
      titlesData: FlTitlesData(
        bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true,
          reservedSize: 24, getTitlesWidget: (v, m) {
            final i = v.toInt();
            if (i < 0 || i >= groups.length) return const SizedBox();
            return Padding(
              padding: const EdgeInsets.only(top: 3),
              child: Text(groups[i], style: const TextStyle(fontSize: 9, color: AppColors.textMuted)),
            );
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

  Widget _satisfactionChart(HrDataProvider p) {
    final attBySat  = p.groupAttritionBy((e) => '${e.jobSatisfaction}');
    final stayBySat = <String, int>{};
    for (final e in p.stayed) {
      final k = '${e.jobSatisfaction}';
      stayBySat[k] = (stayBySat[k] ?? 0) + 1;
    }
    return BarChart(BarChartData(
      backgroundColor: Colors.transparent,
      barGroups: [1,2,3,4].asMap().entries.map((entry) {
        final i = entry.key;
        final k = '${entry.value}';
        return BarChartGroupData(x: i, barsSpace: 4, barRods: [
          BarChartRodData(toY: (attBySat[k]  ?? 0).toDouble(), color: AppColors.danger,
            width: 12, borderRadius: BorderRadius.circular(3)),
          BarChartRodData(toY: (stayBySat[k] ?? 0).toDouble(), color: AppColors.primary.withAlpha(150),
            width: 12, borderRadius: BorderRadius.circular(3)),
        ]);
      }).toList(),
      titlesData: FlTitlesData(
        bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 24,
          getTitlesWidget: (v, m) {
            const lbls = ['Low','Below\nAvg','Above\nAvg','High'];
            final i = v.toInt();
            if (i < 0 || i >= lbls.length) return const SizedBox();
            return Padding(padding: const EdgeInsets.only(top: 3),
              child: Text(lbls[i], textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 9, color: AppColors.textMuted)));
          })),
        leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 30,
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

  double _avg(List items, num Function(dynamic) get) {
    if (items.isEmpty) return 0;
    return items.map(get).reduce((a, b) => a + b) / items.length;
  }

  Widget _radarChart(HrDataProvider p) {
    final att  = p.attritionCases;
    final stay = p.stayed;
    return RadarChart(RadarChartData(
      dataSets: [
        RadarDataSet(
          fillColor: AppColors.danger.withAlpha(40),
          borderColor: AppColors.danger,
          borderWidth: 2,
          entryRadius: 3,
          dataEntries: [
            RadarEntry(value: _avg(att, (e) => e.jobSatisfaction)),
            RadarEntry(value: _avg(att, (e) => e.environmentSatisfaction)),
            RadarEntry(value: _avg(att, (e) => e.workLifeBalance)),
            RadarEntry(value: _avg(att, (e) => e.jobInvolvement)),
          ],
        ),
        RadarDataSet(
          fillColor: AppColors.success.withAlpha(40),
          borderColor: AppColors.success,
          borderWidth: 2,
          entryRadius: 3,
          dataEntries: [
            RadarEntry(value: _avg(stay, (e) => e.jobSatisfaction)),
            RadarEntry(value: _avg(stay, (e) => e.environmentSatisfaction)),
            RadarEntry(value: _avg(stay, (e) => e.workLifeBalance)),
            RadarEntry(value: _avg(stay, (e) => e.jobInvolvement)),
          ],
        ),
      ],
      radarBorderData: const BorderSide(color: AppColors.border),
      gridBorderData: const BorderSide(color: AppColors.border, width: 1),
      tickBorderData: const BorderSide(color: Colors.transparent),
      tickCount: 4,
      ticksTextStyle: const TextStyle(fontSize: 0),
      getTitle: (i, angle) {
        const titles = ['Job Sat', 'Env Sat', 'WLB', 'Job Inv'];
        return RadarChartTitle(
          text: titles[i],
          angle: angle,
        );
      },
      titleTextStyle: const TextStyle(fontSize: 10, color: AppColors.textSecondary),
    ));
  }

  Widget _incomeChart(HrDataProvider p) {
    double avgIncome(String dept) {
      final arr = p.filtered.where((e) => e.department == dept).toList();
      if (arr.isEmpty) return 0;
      return arr.map((e) => e.monthlyIncome).reduce((a, b) => a + b) / arr.length;
    }

    return BarChart(BarChartData(
      backgroundColor: Colors.transparent,
      barGroups: _depts.asMap().entries.map((entry) {
        return BarChartGroupData(x: entry.key, barRods: [
          BarChartRodData(
            toY: avgIncome(entry.value) / 1000,
            color: AppColors.deptColors[entry.key].withAlpha(180),
            width: 18, borderRadius: BorderRadius.circular(3),
          ),
        ]);
      }).toList(),
      titlesData: FlTitlesData(
        leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 40,
          getTitlesWidget: (v, m) => Text('\$${v.toStringAsFixed(0)}k',
            style: const TextStyle(fontSize: 9, color: AppColors.textMuted)))),
        bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 24,
          getTitlesWidget: (v, m) {
            const labels = ['Sales','Eng','HR','Fin','Mkt','Ops','Legal','IT'];
            final i = v.toInt();
            if (i < 0 || i >= labels.length) return const SizedBox();
            return Padding(padding: const EdgeInsets.only(top: 3),
              child: Text(labels[i], style: const TextStyle(fontSize: 9, color: AppColors.textMuted)));
          })),
        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      ),
      gridData: FlGridData(getDrawingHorizontalLine: (_) => FlLine(color: AppColors.border, strokeWidth: 1),
        getDrawingVerticalLine: (_) => FlLine(color: Colors.transparent)),
      borderData: FlBorderData(show: false),
    ));
  }

  Widget _travelPie(HrDataProvider p) {
    final attByT = p.groupAttritionBy((e) => e.businessTravel);
    const keys = ['Non-Travel','Travel_Rarely','Travel_Frequently'];
    const colors = [AppColors.success, AppColors.warning, AppColors.danger];
    return PieChart(PieChartData(
      sectionsSpace: 3,
      centerSpaceRadius: 30,
      sections: keys.asMap().entries.map((e) {
        final v = (attByT[e.value] ?? 0).toDouble();
        return PieChartSectionData(
          value: v,
          color: colors[e.key].withAlpha(200),
          radius: 55,
          title: v > 0 ? v.toInt().toString() : '',
          titleStyle: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.white),
        );
      }).toList(),
      pieTouchData: PieTouchData(enabled: false),
    ));
  }
}
