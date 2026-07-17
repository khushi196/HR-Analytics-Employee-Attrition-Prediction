// lib/screens/retention_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';

class RetentionScreen extends StatelessWidget {
  const RetentionScreen({super.key});

  static const _strategies = [
    _Strategy(
      emoji: '🔥',
      priority: 'PRIORITY 1 — CRITICAL',
      title: 'Overtime & Workload Management',
      desc: '55% of attrition employees worked overtime. Enforce maximum overtime policies, hire additional headcount in overloaded teams, and implement workload monitoring dashboards.',
      impactPct: 0.88,
      impact: '-22% Attrition',
      actions: ['Cap OT at 10hrs/week', 'Hire 80 FTEs (Legal/Eng)', 'Flex Scheduling'],
      borderColor: AppColors.danger,
    ),
    _Strategy(
      emoji: '💰',
      priority: 'PRIORITY 2 — HIGH',
      title: 'Compensation & Equity Review',
      desc: 'Employees earning under \$4,000/month show 70% higher attrition risk. Conduct a market benchmarking exercise and introduce performance-based equity grants for high-risk roles.',
      impactPct: 0.74,
      impact: '-18% Attrition',
      actions: ['Market Salary Audit', 'Stock Options for L1-L2', 'Annual COLA Adjustment'],
      borderColor: AppColors.warning,
    ),
    _Strategy(
      emoji: '📈',
      priority: 'PRIORITY 3 — HIGH',
      title: 'Career Development & Promotion Paths',
      desc: 'Employees with 4+ years since last promotion show 60% higher attrition. Implement structured promotion cycles, mentorship programs, and clear Individual Development Plans.',
      impactPct: 0.66,
      impact: '-15% Attrition',
      actions: ['Bi-annual Promotion Reviews', 'IDP Framework', 'Mentorship Program'],
      borderColor: AppColors.info,
    ),
    _Strategy(
      emoji: '😊',
      priority: 'PRIORITY 4 — MEDIUM',
      title: 'Job Satisfaction & Culture Initiatives',
      desc: 'Low job satisfaction (scores 1-2) accounts for 55% of attrition cases. Launch quarterly engagement surveys, introduce recognition programs, and improve manager-employee relationships.',
      impactPct: 0.60,
      impact: '-12% Attrition',
      actions: ['Quarterly Pulse Surveys', 'Employee Recognition', 'Manager Training'],
      borderColor: AppColors.success,
    ),
    _Strategy(
      emoji: '✈️',
      priority: 'PRIORITY 5 — MEDIUM',
      title: 'Business Travel Policy Reform',
      desc: 'Frequent travelers show 83% attrition rate vs 71% for non-travelers. Introduce travel caps, remote collaboration tools, and travel compensation premiums for Sales & Legal teams.',
      impactPct: 0.52,
      impact: '-9% Attrition',
      actions: ['Travel Cap Policy', 'Virtual Collaboration Tools', 'Travel Stipend'],
      borderColor: AppColors.purple,
    ),
    _Strategy(
      emoji: '🎯',
      priority: 'PRIORITY 6 — MEDIUM',
      title: 'Early Tenure Retention Programs',
      desc: 'Employees under 3 years tenure are 60% more likely to leave. Deploy structured onboarding (90-day success plans), buddy programs, and early career development tracks.',
      impactPct: 0.48,
      impact: '-8% Attrition',
      actions: ['90-Day Success Plans', 'Buddy Program', 'Early Career Track'],
      borderColor: AppColors.teal,
    ),
  ];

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
            child: const Text('Data-Driven Retention Strategies',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800,
                letterSpacing: -0.5, color: Colors.white)),
          ),
          const SizedBox(height: 4),
          const Text('Actionable recommendations derived from attrition pattern analysis',
            style: TextStyle(fontSize: 13, color: AppColors.textMuted)),
          const SizedBox(height: 24),

          Wrap(
            spacing: 16, runSpacing: 16,
            children: _strategies.asMap().entries.map((e) =>
              SizedBox(
                width: 380,
                child: _StrategyCard(s: e.value, delay: e.key * 80),
              ),
            ).toList(),
          ),

          const SizedBox(height: 24),
          _RoiCard(),
        ],
      ),
    );
  }
}

class _StrategyCard extends StatelessWidget {
  final _Strategy s;
  final int delay;

  const _StrategyCard({required this.s, required this.delay});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: AppColors.border),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          border: Border(left: BorderSide(color: s.borderColor, width: 4)),
        ),
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(s.emoji, style: const TextStyle(fontSize: 28)),
            const SizedBox(height: 8),
            Text(s.priority,
              style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700,
                color: s.borderColor, letterSpacing: 1.2)),
            const SizedBox(height: 4),
            Text(s.title,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700,
                color: AppColors.textPrimary)),
            const SizedBox(height: 10),
            Text(s.desc,
              style: const TextStyle(fontSize: 12, color: AppColors.textSecondary, height: 1.6)),
            const SizedBox(height: 14),
            // Impact bar
            const Text('Projected Impact',
              style: TextStyle(fontSize: 10, color: AppColors.textMuted,
                fontWeight: FontWeight.w600, letterSpacing: 0.5)),
            const SizedBox(height: 6),
            Stack(children: [
              Container(height: 6, decoration: BoxDecoration(
                color: Colors.white.withAlpha(15),
                borderRadius: BorderRadius.circular(99),
              )),
              FractionallySizedBox(
                widthFactor: s.impactPct,
                child: Container(
                  height: 6,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppColors.primary, AppColors.purple],
                    ),
                    borderRadius: BorderRadius.circular(99),
                  ),
                ),
              ),
            ]),
            const SizedBox(height: 6),
            Text(s.impact,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700,
                color: AppColors.success)),
            const SizedBox(height: 12),
            Wrap(spacing: 6, runSpacing: 6,
              children: s.actions.map((a) => Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withAlpha(12),
                  border: Border.all(color: AppColors.borderBright),
                  borderRadius: BorderRadius.circular(99),
                ),
                child: Text(a,
                  style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600,
                    color: AppColors.textSecondary)),
              )).toList(),
            ),
          ],
        ),
      ),
    )
    .animate(delay: Duration(milliseconds: delay))
    .fadeIn(duration: 400.ms)
    .slideY(begin: 0.06, end: 0, duration: 400.ms, curve: Curves.easeOut);
  }
}

class _RoiCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final metrics = [
      ['\$2.4M',  'Estimated annual cost of current attrition\n(replacement = 1.5× salary)'],
      ['~38%',    'Projected attrition reduction\nif all strategies implemented'],
      ['\$912K',  'Projected annual savings\nfrom reduced turnover'],
      ['6 mos',   'Expected ROI payback period\non retention investments'],
    ];
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primary.withAlpha(20), AppColors.purple.withAlpha(12)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.primary.withAlpha(50)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ShaderMask(
            shaderCallback: (b) => const LinearGradient(
              colors: [AppColors.primaryL, AppColors.purple],
            ).createShader(b),
            child: const Text('💹  Retention ROI Projection',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Colors.white)),
          ),
          const SizedBox(height: 20),
          Row(children: metrics.map((m) => Expanded(child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Column(children: [
              ShaderMask(
                shaderCallback: (b) => const LinearGradient(
                  colors: [AppColors.primaryL, AppColors.purple],
                ).createShader(b),
                child: Text(m[0],
                  style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900,
                    color: Colors.white, letterSpacing: -1)),
              ),
              const SizedBox(height: 6),
              Text(m[1], textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 11, color: AppColors.textSecondary, height: 1.5)),
            ]),
          ))).toList()),
        ],
      ),
    );
  }
}

class _Strategy {
  final String emoji;
  final String priority;
  final String title;
  final String desc;
  final double impactPct;
  final String impact;
  final List<String> actions;
  final Color borderColor;

  const _Strategy({
    required this.emoji, required this.priority, required this.title,
    required this.desc, required this.impactPct, required this.impact,
    required this.actions, required this.borderColor,
  });
}
