// lib/data/dataset_generator.dart
// Mulberry32 PRNG — matches the JS/Python generator exactly.
import 'dart:math';
import 'employee_model.dart';

class _Rng {
  int _state;
  _Rng(this._state);

  double next() {
    _state = (_state + 0x6D2B79F5) & 0xFFFFFFFF;
    int t = ((_state ^ (_state >> 15)) * (1 | _state)) & 0xFFFFFFFF;
    t = ((t + ((t ^ (t >> 7)) * (61 | t))) ^ t) & 0xFFFFFFFF;
    return ((t ^ (t >> 14)) >>> 0) / 4294967296.0;
  }

  int nextInt(int min, int max) => (next() * (max - min + 1)).floor() + min;

  T choice<T>(List<T> list) => list[(next() * list.length).floor()];

  T choiceWeighted<T>(List<T> items, List<double> weights) {
    final total = weights.fold(0.0, (a, b) => a + b);
    double r = next() * total;
    for (int i = 0; i < items.length; i++) {
      r -= weights[i];
      if (r <= 0) return items[i];
    }
    return items.last;
  }
}

double _sigmoid(double x) => 1.0 / (1.0 + exp(-x));

const _depts = [
  'Sales', 'Engineering', 'HR', 'Finance',
  'Marketing', 'Operations', 'Legal', 'IT Support',
];

const _roles = {
  'Sales':       ['Sales Executive', 'Sales Manager', 'Sales Representative'],
  'Engineering': ['Software Engineer', 'Senior Engineer', 'Principal Engineer', 'Engineering Manager'],
  'HR':          ['HR Specialist', 'HR Manager', 'Recruiter', 'HR Analyst'],
  'Finance':     ['Financial Analyst', 'Senior Analyst', 'Finance Manager', 'Accountant'],
  'Marketing':   ['Marketing Specialist', 'Marketing Manager', 'Content Strategist', 'Brand Manager'],
  'Operations':  ['Operations Analyst', 'Operations Manager', 'Process Specialist'],
  'Legal':       ['Legal Counsel', 'Paralegal', 'Compliance Officer'],
  'IT Support':  ['IT Analyst', 'IT Specialist', 'IT Manager', 'Help Desk Technician'],
};

const _managers = [
  'Sales Manager', 'Engineering Manager', 'HR Manager',
  'Finance Manager', 'Marketing Manager', 'Operations Manager', 'IT Manager',
];

const _marital  = ['Single', 'Married', 'Divorced'];
const _travel   = ['Non-Travel', 'Travel_Rarely', 'Travel_Frequently'];
const _genders  = ['Male', 'Female'];
const _eduF     = ['Life Sciences', 'Medical', 'Marketing', 'Technical Degree', 'Human Resources', 'Other'];

Employee _generate(_Rng rng, int id) {
  final dept   = rng.choice(_depts);
  final role   = rng.choice(_roles[dept]!);
  final age    = rng.nextInt(22, 60);
  final gender = rng.choice(_genders);
  final marital= rng.choice(_marital);
  final edu    = rng.nextInt(1, 5);
  final eduField = rng.choice(_eduF);
  final yac    = rng.nextInt(0, min(age - 22, 30));
  final yir    = rng.nextInt(0, yac);
  final ywm    = rng.nextInt(0, yac);
  final ysp    = rng.nextInt(0, yac);
  final numCo  = rng.nextInt(1, 9);
  final dist   = rng.nextInt(1, 29);
  final trvl   = rng.choice(_travel);
  int income   = rng.nextInt(2500, 20000);
  if (_managers.contains(role)) income = rng.nextInt(8000, 25000);
  final envSat = rng.nextInt(1, 4);
  final jobSat = rng.nextInt(1, 4);
  final wlb    = rng.nextInt(1, 4);
  final jobInv = rng.nextInt(1, 4);
  final perf   = rng.choiceWeighted([3, 4], [0.85, 0.15]);
  final ot     = rng.next() < 0.5 ? 'Yes' : 'No';
  final stock  = rng.nextInt(0, 3);
  final train  = rng.nextInt(0, 6);
  final hike   = rng.nextInt(11, 25);
  final totalY = yac + rng.nextInt(0, 10);

  double score = -2.0;
  if (age < 30)           score += 0.8;
  if (ot == 'Yes')        score += 1.2;
  if (jobSat <= 2)        score += 1.0;
  if (envSat <= 2)        score += 0.7;
  if (wlb <= 2)           score += 0.8;
  if (dist > 20)          score += 0.5;
  if (trvl == 'Travel_Frequently') score += 0.6;
  if (ysp > 4)            score += 0.5;
  if (income < 4000)      score += 0.7;
  if (yac < 3)            score += 0.6;
  if (marital == 'Single') score += 0.4;
  if (numCo > 5)          score += 0.3;
  if (jobInv <= 2)        score += 0.5;
  if (stock == 0)         score += 0.3;

  final prob = _sigmoid(score);
  final attrition = rng.next() < prob ? 'Yes' : 'No';
  final riskScore = (prob * 1000).round() / 10.0;

  return Employee(
    employeeId: 'EMP${id.toString().padLeft(4, '0')}',
    age: age, gender: gender, maritalStatus: marital,
    department: dept, jobRole: role,
    educationLevel: edu, educationField: eduField,
    businessTravel: trvl, distanceFromHome: dist,
    monthlyIncome: income, percentSalaryHike: hike,
    stockOptionLevel: stock, overTime: ot,
    yearsAtCompany: yac, yearsInCurrentRole: yir,
    yearsWithCurrManager: ywm, yearsSinceLastPromotion: ysp,
    totalWorkingYears: totalY, numCompaniesWorked: numCo,
    trainingTimesLastYear: train,
    environmentSatisfaction: envSat, jobSatisfaction: jobSat,
    workLifeBalance: wlb, jobInvolvement: jobInv,
    performanceRating: perf, attrition: attrition,
    attritionRiskScore: riskScore,
  );
}

List<Employee> generateDataset() {
  final rng = _Rng(42);
  return List.generate(1470, (i) => _generate(rng, i + 1));
}
