// lib/providers/hr_data_provider.dart
import 'package:flutter/foundation.dart';
import '../data/employee_model.dart';
import '../data/dataset_generator.dart';

class HrDataProvider extends ChangeNotifier {
  final List<Employee> _all = generateDataset();

  String _dept      = 'all';
  String _attrition = 'all';
  String _risk      = 'all';

  String get deptFilter      => _dept;
  String get attritionFilter => _attrition;
  String get riskFilter      => _risk;

  void setDept(String v)      { _dept = v;      notifyListeners(); }
  void setAttrition(String v) { _attrition = v; notifyListeners(); }
  void setRisk(String v)      { _risk = v;       notifyListeners(); }

  List<Employee> get filtered {
    return _all.where((e) {
      if (_dept != 'all' && e.department != _dept) return false;
      if (_attrition != 'all' && e.attrition != _attrition) return false;
      if (_risk != 'all') {
        final s = e.attritionRiskScore;
        if (_risk == 'critical' && s <= 80) return false;
        if (_risk == 'high'     && (s <= 60 || s > 80)) return false;
        if (_risk == 'medium'   && (s <= 30 || s > 60)) return false;
        if (_risk == 'low'      && s > 30) return false;
      }
      return true;
    }).toList();
  }

  List<Employee> get attritionCases => filtered.where((e) => e.didLeave).toList();
  List<Employee> get stayed         => filtered.where((e) => !e.didLeave).toList();
  List<Employee> get highRisk       => filtered.where((e) => e.attritionRiskScore > 60).toList();

  int get total          => filtered.length;
  int get attritionCount => attritionCases.length;
  int get highRiskCount  => highRisk.length;

  double get avgIncomeHighRisk {
    if (highRisk.isEmpty) return 0;
    return highRisk.map((e) => e.monthlyIncome).reduce((a, b) => a + b) / highRisk.length;
  }

  double get avgTenureAttrition {
    final a = attritionCases;
    if (a.isEmpty) return 0;
    return a.map((e) => e.yearsAtCompany).reduce((a, b) => a + b) / a.length;
  }

  double get otRateAttrition {
    final a = attritionCases;
    if (a.isEmpty) return 0;
    return a.where((e) => e.overTime == 'Yes').length / a.length * 100;
  }

  // Aggregated data for charts
  Map<String, int> groupAttritionBy(String Function(Employee) key) {
    final map = <String, int>{};
    for (final e in attritionCases) {
      final k = key(e);
      map[k] = (map[k] ?? 0) + 1;
    }
    return map;
  }

  Map<String, int> groupAllBy(String Function(Employee) key) {
    final map = <String, int>{};
    for (final e in filtered) {
      final k = key(e);
      map[k] = (map[k] ?? 0) + 1;
    }
    return map;
  }

  Map<String, Map<String, int>> riskDistribution() {
    final m = {
      'Critical': {'count': 0},
      'High':     {'count': 0},
      'Medium':   {'count': 0},
      'Low':      {'count': 0},
    };
    for (final e in filtered) {
      m[e.riskCategory]!['count'] = m[e.riskCategory]!['count']! + 1;
    }
    return m;
  }
}
