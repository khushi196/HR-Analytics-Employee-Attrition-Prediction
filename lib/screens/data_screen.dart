// lib/screens/data_screen.dart
import 'package:flutter/material.dart';
import 'package:data_table_2/data_table_2.dart';
import 'package:provider/provider.dart';
import '../providers/hr_data_provider.dart';
import '../data/employee_model.dart';
import '../theme/app_theme.dart';

class DataScreen extends StatefulWidget {
  const DataScreen({super.key});
  @override
  State<DataScreen> createState() => _DataScreenState();
}

class _DataScreenState extends State<DataScreen> {
  String _search = '';
  String _sortKey = 'employeeId';
  bool   _sortAsc  = true;
  int    _page = 0;
  static const _pageSize = 20;

  List<Employee> _getFiltered(List<Employee> all) {
    var data = all.where((e) {
      if (_search.isEmpty) return true;
      final q = _search.toLowerCase();
      return e.employeeId.toLowerCase().contains(q) ||
             e.department.toLowerCase().contains(q) ||
             e.jobRole.toLowerCase().contains(q) ||
             e.gender.toLowerCase().contains(q) ||
             e.maritalStatus.toLowerCase().contains(q);
    }).toList();

    data.sort((a, b) {
      int cmp;
      switch (_sortKey) {
        case 'age':        cmp = a.age.compareTo(b.age); break;
        case 'income':     cmp = a.monthlyIncome.compareTo(b.monthlyIncome); break;
        case 'tenure':     cmp = a.yearsAtCompany.compareTo(b.yearsAtCompany); break;
        case 'jobSat':     cmp = a.jobSatisfaction.compareTo(b.jobSatisfaction); break;
        case 'risk':       cmp = a.attritionRiskScore.compareTo(b.attritionRiskScore); break;
        case 'dept':       cmp = a.department.compareTo(b.department); break;
        case 'attrition':  cmp = a.attrition.compareTo(b.attrition); break;
        default:           cmp = a.employeeId.compareTo(b.employeeId);
      }
      return _sortAsc ? cmp : -cmp;
    });
    return data;
  }

  void _sort(String key) {
    setState(() {
      if (_sortKey == key) { _sortAsc = !_sortAsc; }
      else { _sortKey = key; _sortAsc = true; }
      _page = 0;
    });
  }

  Widget _badge(String text, Color bg, Color fg) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
    decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(99)),
    child: Text(text, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: fg)),
  );

  Widget _riskBadge(double score) {
    if (score > 80) return _badge(score.toStringAsFixed(0), AppColors.danger.withAlpha(38), AppColors.danger);
    if (score > 60) return _badge(score.toStringAsFixed(0), AppColors.warning.withAlpha(38), AppColors.warning);
    if (score > 30) return _badge(score.toStringAsFixed(0), AppColors.info.withAlpha(38), AppColors.info);
    return _badge(score.toStringAsFixed(0), AppColors.success.withAlpha(38), AppColors.success);
  }

  Widget _satDot(int v) {
    final color = v <= 1 ? AppColors.danger :
                  v == 2 ? AppColors.warning :
                  v == 3 ? AppColors.info : AppColors.success;
    const labels = {1: 'Low', 2: 'Below Avg', 3: 'Above Avg', 4: 'High'};
    return Row(mainAxisSize: MainAxisSize.min, children: [
      Container(width: 7, height: 7, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
      const SizedBox(width: 5),
      Text(labels[v] ?? '$v', style: TextStyle(fontSize: 12, color: color)),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final prov = context.watch<HrDataProvider>();
    final filtered = _getFiltered(prov.filtered);
    final totalPages = (filtered.length / _pageSize).ceil();
    final start = _page * _pageSize;
    final slice = filtered.skip(start).take(_pageSize).toList();

    return Padding(
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ShaderMask(
            shaderCallback: (b) => const LinearGradient(
              colors: [AppColors.textPrimary, AppColors.textSecondary],
            ).createShader(b),
            child: const Text('Dataset Explorer',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800,
                letterSpacing: -0.5, color: Colors.white)),
          ),
          const SizedBox(height: 4),
          const Text('Browse, filter, and search the full HR attrition dataset',
            style: TextStyle(fontSize: 13, color: AppColors.textMuted)),
          const SizedBox(height: 20),

          Row(children: [
            Expanded(
              child: TextField(
                onChanged: (v) => setState(() { _search = v; _page = 0; }),
                style: const TextStyle(fontSize: 13),
                decoration: const InputDecoration(
                  hintText: '🔍  Search by ID, role, department...',
                  prefixIcon: Icon(Icons.search, color: AppColors.textMuted, size: 18),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Text('Showing ${start + 1}–${(start + slice.length)} of ${filtered.length}',
              style: const TextStyle(fontSize: 12, color: AppColors.textMuted)),
            const SizedBox(width: 16),
            Row(children: [
              _pageBtn('‹', _page > 0, () => setState(() => _page--)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text('${_page + 1} / $totalPages',
                  style: const TextStyle(fontSize: 12, color: AppColors.textMuted,
                    fontFamily: 'monospace')),
              ),
              _pageBtn('›', _page < totalPages - 1, () => setState(() => _page++)),
            ]),
          ]),
          const SizedBox(height: 16),

          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.bgCard,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.border),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: DataTable2(
                  columnSpacing: 12,
                  horizontalMargin: 16,
                  headingRowColor: WidgetStateProperty.all(AppColors.primary.withAlpha(15)),
                  dataRowColor: WidgetStateProperty.resolveWith((states) {
                    if (states.contains(WidgetState.hovered)) return Colors.white.withAlpha(7);
                    return Colors.transparent;
                  }),
                  headingTextStyle: const TextStyle(
                    fontSize: 11, fontWeight: FontWeight.w700,
                    color: AppColors.textMuted, letterSpacing: 0.8),
                  dataTextStyle: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                  sortColumnIndex: _sortColIndex(),
                  sortAscending: _sortAsc,
                  columns: [
                    DataColumn2(label: const Text('ID'), size: ColumnSize.S,
                      onSort: (_, _) => _sort('employeeId')),
                    DataColumn2(label: const Text('Age'), size: ColumnSize.S, numeric: true,
                      onSort: (_, _) => _sort('age')),
                    DataColumn2(label: const Text('Department'),
                      onSort: (_, _) => _sort('dept')),
                    DataColumn2(label: const Text('Job Role'), size: ColumnSize.L),
                    DataColumn2(label: const Text('Income'), numeric: true,
                      onSort: (_, _) => _sort('income')),
                    DataColumn2(label: const Text('Tenure'), size: ColumnSize.S,
                      onSort: (_, _) => _sort('tenure')),
                    DataColumn2(label: const Text('Satisfaction'),
                      onSort: (_, _) => _sort('jobSat')),
                    DataColumn2(label: const Text('OT'), size: ColumnSize.S),
                    DataColumn2(label: const Text('Risk Score'),
                      onSort: (_, _) => _sort('risk')),
                    DataColumn2(label: const Text('Attrition'),
                      onSort: (_, _) => _sort('attrition')),
                  ],
                  rows: slice.map((e) => DataRow2(
                    cells: [
                      DataCell(Text(e.employeeId,
                        style: const TextStyle(color: AppColors.textPrimary,
                          fontFamily: 'monospace', fontSize: 12))),
                      DataCell(Text('${e.age}')),
                      DataCell(Text(e.department)),
                      DataCell(Text(e.jobRole,
                        style: const TextStyle(fontSize: 11))),
                      DataCell(Text('\$${e.monthlyIncome.toString()}')),
                      DataCell(Text('${e.yearsAtCompany} yrs')),
                      DataCell(_satDot(e.jobSatisfaction)),
                      DataCell(e.overTime == 'Yes'
                        ? _badge('Yes', AppColors.danger.withAlpha(38), AppColors.danger)
                        : _badge('No',  AppColors.success.withAlpha(38), AppColors.success)),
                      DataCell(_riskBadge(e.attritionRiskScore)),
                      DataCell(e.didLeave
                        ? _badge('Left',   AppColors.danger.withAlpha(38), AppColors.danger)
                        : _badge('Stayed', AppColors.success.withAlpha(38), AppColors.success)),
                    ],
                  )).toList(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  int? _sortColIndex() {
    const keys = ['employeeId','age','dept','',  'income','tenure','jobSat','','risk','attrition'];
    final i = keys.indexOf(_sortKey);
    return i >= 0 ? i : null;
  }

  Widget _pageBtn(String label, bool enabled, VoidCallback onPressed) => TextButton(
    onPressed: enabled ? onPressed : null,
    style: TextButton.styleFrom(
      backgroundColor: AppColors.bgCard,
      foregroundColor: enabled ? AppColors.textSecondary : AppColors.textMuted,
      minimumSize: const Size(36, 36),
      padding: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: const BorderSide(color: AppColors.border),
      ),
    ),
    child: Text(label, style: const TextStyle(fontSize: 16)),
  );
}
