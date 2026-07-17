// lib/providers/predictor_provider.dart
import 'dart:math';
import 'package:flutter/foundation.dart';

class PredictorProvider extends ChangeNotifier {
  double age    = 32;
  double income = 5000;
  int    jobSat = 1;
  int    envSat = 2;
  int    wlb    = 1;
  int    stock  = 0;
  int    jobInv = 1;
  String ot     = 'Yes';
  String travel = 'Travel_Frequently';
  String marital= 'Single';
  double promo  = 5;
  double dist   = 22;

  void update({
    double? age, double? income, int? jobSat, int? envSat,
    int? wlb, int? stock, int? jobInv, String? ot,
    String? travel, String? marital, double? promo, double? dist,
  }) {
    if (age    != null) this.age    = age;
    if (income != null) this.income = income;
    if (jobSat != null) this.jobSat = jobSat;
    if (envSat != null) this.envSat = envSat;
    if (wlb    != null) this.wlb    = wlb;
    if (stock  != null) this.stock  = stock;
    if (jobInv != null) this.jobInv = jobInv;
    if (ot     != null) this.ot     = ot;
    if (travel != null) this.travel = travel;
    if (marital!= null) this.marital= marital;
    if (promo  != null) this.promo  = promo;
    if (dist   != null) this.dist   = dist;
    notifyListeners();
  }

  double get riskScore {
    double score = -2.0;
    if (age < 30)                       score += 0.8;
    if (ot == 'Yes')                    score += 1.2;
    if (jobSat <= 2)                    score += 1.0;
    if (envSat <= 2)                    score += 0.7;
    if (wlb <= 2)                       score += 0.8;
    if (dist > 20)                      score += 0.5;
    if (travel == 'Travel_Frequently')  { score += 0.6; }
    else if (travel == 'Travel_Rarely') { score += 0.2; }
    if (promo > 4)                      score += 0.5;
    if (income < 4000)                  score += 0.7;
    if (stock == 0)                     score += 0.3;
    if (marital == 'Single')            score += 0.4;
    if (jobInv <= 2)                    score += 0.5;
    final prob = 1.0 / (1.0 + exp(-score));
    return (prob * 100).roundToDouble();
  }

  String get riskLevel {
    final s = riskScore;
    if (s > 80) return 'Critical';
    if (s > 60) return 'High';
    if (s > 30) return 'Medium';
    return 'Low';
  }

  List<String> get riskFactors {
    final f = <String>[];
    if (ot == 'Yes')   f.add('Overtime required — major driver');
    if (jobSat <= 2)   f.add('Low job satisfaction ($jobSat/4)');
    if (wlb <= 2)      f.add('Poor work-life balance ($wlb/4)');
    if (envSat <= 2)   f.add('Low environment satisfaction ($envSat/4)');
    if (income < 4000) f.add('Below-threshold income (\$${income.toStringAsFixed(0)})');
    if (dist > 20)     f.add('Long commute (${dist.toInt()} km)');
    if (travel != 'Non-Travel') f.add('Business travel required');
    if (promo > 4)     f.add('${promo.toInt()} years since last promotion');
    if (stock == 0)    f.add('No stock option incentive');
    if (jobInv <= 2)   f.add('Low job involvement ($jobInv/4)');
    return f;
  }

  List<String> get recommendations {
    final r = <String>[];
    if (ot == 'Yes')   r.add('Reduce overtime — reassign workload or hire additional FTE');
    if (jobSat <= 2)   r.add('Conduct 1:1 review — identify dissatisfaction root cause');
    if (wlb <= 2)      r.add('Offer flexible work arrangement or remote option');
    if (income < 4000) r.add('Review compensation — benchmark against market rates');
    if (promo > 4)     r.add('Accelerate promotion review or create interim recognition');
    if (stock == 0)    r.add('Grant stock options for long-term retention incentive');
    if (r.isEmpty)     r.add('Monitor engagement regularly and maintain current conditions');
    return r;
  }
}
