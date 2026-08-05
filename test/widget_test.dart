import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:wallet_bao/main.dart';

void main() {
  testWidgets('WalletBaoApp smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const WalletBaoApp());

    expect(find.text('钱包宝'), findsOneWidget);
  });
}