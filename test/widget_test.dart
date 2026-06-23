import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_liveness_webview/main.dart';

void main() {
  testWidgets('renders splash screen with app branding', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Liveness Biometric'), findsOneWidget);
    expect(find.byIcon(Icons.security_rounded), findsOneWidget);
  });
}
