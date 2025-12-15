import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_nhom2/logn_profile.dart'; // dùng màn hình login hiện tại

void main() {
  testWidgets('App builds', (WidgetTester tester) async {
    // Build app với FormDangNhap làm màn hình chính
    await tester.pumpWidget(const MaterialApp(home: LoginProfile()));

    // Kiểm tra xem widget có render không
    expect(find.byType(LoginProfile), findsOneWidget);
  });
}
