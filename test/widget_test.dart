import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ai_chat_flutter_portfolio/main.dart';

void main() {
  testWidgets('App starts and shows title', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('AI Chat Flutter'), findsOneWidget);
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
