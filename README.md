# HR Analytics — Employee Attrition Prediction 📊

A **Flutter Web** dashboard for HR analytics and employee attrition prediction, featuring interactive charts, a live risk predictor, and data-driven retention strategies.

---

## 🚀 Features

| Page | Description |
|------|-------------|
| **Overview** | 6 KPI cards + 7 `fl_chart` visualizations |
| **Attrition Analysis** | Feature importance bars, demographic breakdowns |
| **Risk Predictor** | Live sigmoid-based risk scoring with gauge |
| **Retention Strategy** | 6 prioritized strategy cards + ROI projection |
| **Dataset Explorer** | Searchable, sortable, paginated DataTable2 |

## 🛠️ Tech Stack

- **Flutter 3.44** (Web target)
- **fl_chart** — Bar, Pie, Radar, Donut charts
- **provider** — State management
- **data_table_2** — Advanced data table
- **google_fonts** — Inter font
- **flutter_animate** — Micro-animations

## 📦 Dataset

1,470 synthetic employee records generated via a Mulberry32 PRNG. Attrition labels assigned using a logistic sigmoid scoring model with 14 risk factors.

## ▶️ Getting Started

```bash
# Install dependencies
flutter pub get

# Run in Chrome (web)
flutter run -d chrome

# Build for production
flutter build web
```

## 📁 Project Structure

```
lib/
├── main.dart                    # App entry, providers, Shell
├── theme/app_theme.dart         # Dark color scheme + typography
├── data/
│   ├── employee_model.dart      # Employee data class
│   └── dataset_generator.dart   # 1,470 record generator
├── providers/
│   ├── hr_data_provider.dart    # Dataset state + filters
│   └── predictor_provider.dart  # Risk predictor state
├── widgets/
│   ├── sidebar.dart             # Nav + filter dropdowns
│   ├── kpi_card.dart            # Animated KPI cards
│   └── chart_card.dart          # Chart wrapper widget
└── screens/
    ├── overview_screen.dart
    ├── attrition_screen.dart
    ├── risk_screen.dart
    ├── retention_screen.dart
    └── data_screen.dart
```

## 📊 Key Insights

- **Overtime** is the #1 attrition driver (55% of churned employees worked OT)
- **Legal** (77.8%) and **Finance** (76%) have the highest department attrition rates
- **Low job satisfaction** accounts for 82% lift in attrition probability
- **4+ years without promotion** increases risk by 60%
- Implementing all strategies projects **$912K annual savings** (38% attrition reduction)

---

Made with ❤️ using Flutter & Dart
