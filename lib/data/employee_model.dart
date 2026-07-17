// lib/data/employee_model.dart

class Employee {
  final String employeeId;
  final int age;
  final String gender;
  final String maritalStatus;
  final String department;
  final String jobRole;
  final int educationLevel;
  final String educationField;
  final String businessTravel;
  final int distanceFromHome;
  final int monthlyIncome;
  final int percentSalaryHike;
  final int stockOptionLevel;
  final String overTime;
  final int yearsAtCompany;
  final int yearsInCurrentRole;
  final int yearsWithCurrManager;
  final int yearsSinceLastPromotion;
  final int totalWorkingYears;
  final int numCompaniesWorked;
  final int trainingTimesLastYear;
  final int environmentSatisfaction;
  final int jobSatisfaction;
  final int workLifeBalance;
  final int jobInvolvement;
  final int performanceRating;
  final String attrition;
  final double attritionRiskScore;

  const Employee({
    required this.employeeId,
    required this.age,
    required this.gender,
    required this.maritalStatus,
    required this.department,
    required this.jobRole,
    required this.educationLevel,
    required this.educationField,
    required this.businessTravel,
    required this.distanceFromHome,
    required this.monthlyIncome,
    required this.percentSalaryHike,
    required this.stockOptionLevel,
    required this.overTime,
    required this.yearsAtCompany,
    required this.yearsInCurrentRole,
    required this.yearsWithCurrManager,
    required this.yearsSinceLastPromotion,
    required this.totalWorkingYears,
    required this.numCompaniesWorked,
    required this.trainingTimesLastYear,
    required this.environmentSatisfaction,
    required this.jobSatisfaction,
    required this.workLifeBalance,
    required this.jobInvolvement,
    required this.performanceRating,
    required this.attrition,
    required this.attritionRiskScore,
  });

  String get riskCategory {
    if (attritionRiskScore > 80) return 'Critical';
    if (attritionRiskScore > 60) return 'High';
    if (attritionRiskScore > 30) return 'Medium';
    return 'Low';
  }

  bool get didLeave => attrition == 'Yes';
}
