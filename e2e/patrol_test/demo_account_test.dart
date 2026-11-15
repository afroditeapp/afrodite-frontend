import 'package:app/main.dart' as app;
import 'package:app/ui/demo_account.dart';
import 'package:app/ui/login_new.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:patrol/patrol.dart';

void main() {
  patrolTest('new demo account completes initial setup and opens main screen', ($) async {
    const screenTimeout = Duration(seconds: 60);
    await app.main();

    await $(LoginScreen).$(Icons.more_vert).tap(visibleTimeout: screenTimeout);
    await $(MenuItemButton).$('Demo account login').tap();
    await $(AlertDialog).$(TextButton).$('Login').tap();

    // The inline button disappears once the demo account has users.
    await $(DemoAccountScreen).$(Icons.more_vert).tap(visibleTimeout: screenTimeout);
    await $(MenuItemButton).$('New account').tap();
    await $(AlertDialog).$(TextButton).$('OK').tap();

    // Debug builds can submit a complete profile in one step.
    await $(Icons.skip_next).tap(visibleTimeout: screenTimeout);

    await $(AlertDialog).$('Allow notifications?').waitUntilVisible(timeout: screenTimeout);
    await $(AlertDialog).$(TextButton).$('No').tap();

    await $(BottomNavigationBar).waitUntilVisible();
    expect($(BottomNavigationBar).$('Chats'), findsOneWidget);
  });
}
