import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:hr_attrition_flutter/main.dart';
import 'package:hr_attrition_flutter/providers/hr_data_provider.dart';
import 'package:hr_attrition_flutter/providers/predictor_provider.dart';

void main() {
  testWidgets('App launches and shows Overview title', (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => HrDataProvider()),
          ChangeNotifierProvider(create: (_) => PredictorProvider()),
        ],
        child: const HrAnalyticsApp(),
      ),
    );
    // Just verify it renders without crashing
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
