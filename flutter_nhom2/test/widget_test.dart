import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_nhom2/BT_12/logn_profile.dart'; 

void main() {
  testWidgets('App builds', (WidgetTester tester) async {

    await tester.pumpWidget(const MaterialApp(home: LoginProfile()));

    expect(find.byType(LoginProfile), findsOneWidget);
  });
}
