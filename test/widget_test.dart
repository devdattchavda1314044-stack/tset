import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/main.dart';

void main() {
  testWidgets('App builds and shows Shop screen', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    expect(find.byType(Scaffold), findsAtLeastNWidgets(1));
  });
}
