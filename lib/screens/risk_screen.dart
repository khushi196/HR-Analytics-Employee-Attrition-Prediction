// lib/screens/risk_screen.dart
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:provider/provider.dart';
import '../providers/predictor_provider.dart';
import '../theme/app_theme.dart';

class RiskScreen extends StatelessWidget {
  const RiskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ShaderMask(
            shaderCallback: (b) => const LinearGradient(
              colors: [AppColors.textPrimary, AppColors.textSecondary],
            ).createShader(b),
            child: const Text('Attrition Risk Predictor',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800,
                letterSpacing: -0.5, color: Colors.white)),
          ),
          const SizedBox(height: 4),
          const Text('Adjust employee attributes to predict individual attrition risk score',
            style: TextStyle(fontSize: 13, color: AppColors.textMuted)),
          const SizedBox(height: 24),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: _FormCard()),
              const SizedBox(width: 20),
              SizedBox(width: 360, child: _ResultCard()),
            ],
          ),
        ],
      ),
    );
  }
}

class _FormCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final p = context.watch<PredictorProvider>();
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Employee Profile',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
            const SizedBox(height: 4),
            const Divider(color: AppColors.border),
            const SizedBox(height: 8),
            Wrap(
              spacing: 20, runSpacing: 12,
              children: [
                _sliderField(context, 'Age', p.age, 22, 60, 1, '${p.age.toInt()} yrs',
                  (v) => context.read<PredictorProvider>().update(age: v)),
                _sliderField(context, 'Monthly Income (\$)', p.income, 2500, 25000, 500,
                  '\$${p.income.toStringAsFixed(0)}',
                  (v) => context.read<PredictorProvider>().update(income: v)),
                _sliderField(context, 'Years Since Promotion', p.promo, 0, 15, 1,
                  '${p.promo.toInt()} yrs',
                  (v) => context.read<PredictorProvider>().update(promo: v)),
                _sliderField(context, 'Distance from Home (km)', p.dist, 1, 29, 1,
                  '${p.dist.toInt()} km',
                  (v) => context.read<PredictorProvider>().update(dist: v)),
                _ratingField(context, 'Job Satisfaction', p.jobSat, 4,
                  (v) => context.read<PredictorProvider>().update(jobSat: v)),
                _ratingField(context, 'Environment Satisfaction', p.envSat, 4,
                  (v) => context.read<PredictorProvider>().update(envSat: v)),
                _ratingField(context, 'Work-Life Balance', p.wlb, 4,
                  (v) => context.read<PredictorProvider>().update(wlb: v)),
                _ratingField(context, 'Job Involvement', p.jobInv, 4,
                  (v) => context.read<PredictorProvider>().update(jobInv: v)),
                _ratingField(context, 'Stock Option Level', p.stock, 3,
                  (v) => context.read<PredictorProvider>().update(stock: v)),
                _toggleField(context, 'Overtime', p.ot, ['Yes','No'],
                  (v) => context.read<PredictorProvider>().update(ot: v)),
                _dropdownField(context, 'Business Travel', p.travel,
                  ['Non-Travel','Travel_Rarely','Travel_Frequently'],
                  ['Non-Travel','Travel Rarely','Travel Frequently'],
                  (v) => context.read<PredictorProvider>().update(travel: v)),
                _dropdownField(context, 'Marital Status', p.marital,
                  ['Single','Married','Divorced'], ['Single','Married','Divorced'],
                  (v) => context.read<PredictorProvider>().update(marital: v)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _sliderField(BuildContext context, String label, double value,
      double min, double max, double divisions, String display,
      ValueChanged<double> onChanged) {
    return SizedBox(
      width: 280,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600,
            color: AppColors.textMuted, letterSpacing: 0.6)),
          const Spacer(),
          Text(display, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600,
            color: AppColors.primaryL, fontFamily: 'monospace')),
        ]),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            trackHeight: 3,
            activeTrackColor: AppColors.primary,
            inactiveTrackColor: AppColors.border,
            thumbColor: AppColors.primary,
            overlayColor: AppColors.primary.withAlpha(30),
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 7),
          ),
          child: Slider(value: value.clamp(min, max), min: min, max: max,
            divisions: ((max - min) / divisions).round(),
            onChanged: onChanged),
        ),
      ]),
    );
  }

  Widget _ratingField(BuildContext context, String label, int current, int max,
      ValueChanged<int> onChanged) {
    return SizedBox(
      width: 280,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600,
          color: AppColors.textMuted, letterSpacing: 0.6)),
        const SizedBox(height: 6),
        Row(children: List.generate(max + 1, (i) {
          final isActive = i == current;
          return Expanded(child: GestureDetector(
            onTap: () => onChanged(i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              margin: const EdgeInsets.only(right: 4),
              padding: const EdgeInsets.symmetric(vertical: 6),
              decoration: BoxDecoration(
                color: isActive ? AppColors.primary : AppColors.bgCard,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: isActive ? AppColors.primary : AppColors.border),
                boxShadow: isActive ? [BoxShadow(color: AppColors.primary.withAlpha(80), blurRadius: 8)] : [],
              ),
              child: Text('$i', textAlign: TextAlign.center,
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700,
                  color: isActive ? Colors.white : AppColors.textMuted)),
            ),
          ));
        })),
      ]),
    );
  }

  Widget _toggleField(BuildContext context, String label, String current,
      List<String> options, ValueChanged<String> onChanged) {
    return SizedBox(
      width: 280,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600,
          color: AppColors.textMuted, letterSpacing: 0.6)),
        const SizedBox(height: 6),
        Row(children: options.map((o) {
          final isActive = o == current;
          return Expanded(child: GestureDetector(
            onTap: () => onChanged(o),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              margin: const EdgeInsets.only(right: 4),
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                color: isActive ? AppColors.danger : AppColors.bgCard,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: isActive ? AppColors.danger : AppColors.border),
              ),
              child: Text(o, textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700,
                  color: isActive ? Colors.white : AppColors.textMuted)),
            ),
          ));
        }).toList()),
      ]),
    );
  }

  Widget _dropdownField(BuildContext context, String label, String current,
      List<String> values, List<String> labels, ValueChanged<String> onChanged) {
    return SizedBox(
      width: 280,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600,
          color: AppColors.textMuted, letterSpacing: 0.6)),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: AppColors.bgCard,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: AppColors.border),
          ),
          child: DropdownButton<String>(
            value: current,
            isExpanded: true,
            underline: const SizedBox(),
            dropdownColor: AppColors.bgCard,
            style: const TextStyle(fontSize: 12, color: AppColors.textPrimary),
            items: List.generate(values.length, (i) =>
              DropdownMenuItem(value: values[i], child: Text(labels[i]))),
            onChanged: (v) { if (v != null) onChanged(v); },
          ),
        ),
      ]),
    );
  }
}

class _ResultCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final p = context.watch<PredictorProvider>();
    final score = p.riskScore;
    final level = p.riskLevel;
    final color = level == 'Critical' ? AppColors.danger :
                  level == 'High'     ? AppColors.warning :
                  level == 'Medium'   ? AppColors.info : AppColors.success;
    final emoji = level == 'Critical' ? '⚠' :
                  level == 'High'     ? '🔶' :
                  level == 'Medium'   ? '🔵' : '✅';

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(children: [
          // Gauge
          SizedBox(
            height: 160,
            child: Stack(alignment: Alignment.bottomCenter, children: [
              PieChart(PieChartData(
                startDegreeOffset: 180,
                sectionsSpace: 0,
                centerSpaceRadius: 55,
                sections: [
                  PieChartSectionData(
                    value: score,
                    color: color.withAlpha(220),
                    radius: 30,
                    title: '',
                  ),
                  PieChartSectionData(
                    value: 100 - score,
                    color: Colors.white.withAlpha(12),
                    radius: 30,
                    title: '',
                  ),
                ],
              )),
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  Text('${score.toInt()}',
                    style: TextStyle(fontSize: 40, fontWeight: FontWeight.w900,
                      color: color, letterSpacing: -2,
                      fontFeatures: [const FontFeature.tabularFigures()])),
                  const Text('Risk Score',
                    style: TextStyle(fontSize: 11, color: AppColors.textMuted,
                      letterSpacing: 1)),
                ]),
              ),
            ]),
          ),
          const SizedBox(height: 12),

          // Verdict badge
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 7),
            decoration: BoxDecoration(
              color: color.withAlpha(38),
              border: Border.all(color: color),
              borderRadius: BorderRadius.circular(99),
            ),
            child: Text('$emoji  ${level.toUpperCase()} RISK',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: color)),
          ),
          const SizedBox(height: 20),
          const Divider(color: AppColors.border),
          const SizedBox(height: 12),

          // Risk Factors
          Align(alignment: Alignment.centerLeft,
            child: const Text('RISK FACTORS',
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700,
                color: AppColors.textMuted, letterSpacing: 0.8))),
          const SizedBox(height: 8),
          ...p.riskFactors.isEmpty
            ? [const Text('No significant risk factors', style: TextStyle(fontSize: 12, color: AppColors.textMuted))]
            : p.riskFactors.map((f) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(children: [
                  const Icon(Icons.circle, size: 6, color: AppColors.danger),
                  const SizedBox(width: 8),
                  Expanded(child: Text(f,
                    style: const TextStyle(fontSize: 12, color: AppColors.textSecondary))),
                ]),
              )),

          const SizedBox(height: 16),
          const Divider(color: AppColors.border),
          const SizedBox(height: 12),

          // Recommendations
          Align(alignment: Alignment.centerLeft,
            child: const Text('RECOMMENDED ACTIONS',
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700,
                color: AppColors.textMuted, letterSpacing: 0.8))),
          const SizedBox(height: 8),
          ...p.recommendations.map((r) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Container(width: 6, height: 6, margin: const EdgeInsets.only(top: 5),
                decoration: const BoxDecoration(
                  color: AppColors.success, shape: BoxShape.circle)),
              const SizedBox(width: 8),
              Expanded(child: Text(r,
                style: const TextStyle(fontSize: 12, color: AppColors.textSecondary))),
            ]),
          )),
        ]),
      ),
    );
  }
}
