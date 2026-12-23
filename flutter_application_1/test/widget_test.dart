import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('onboarding assets load and pages navigate', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    for (final asset in [
      'assets/images/islami_logo.png',
      'assets/images/onboarding_welcome_frame.png',
      'assets/images/onboarding_kaaba.png',
      'assets/images/onboarding_reading_quran.png',
      'assets/images/quran_screen_background.png',
      'assets/Islami Files/Fonts/Janna LT Bold.ttf',
    ]) {
      expect((await rootBundle.load(asset)).lengthInBytes, greaterThan(0));
    }

    // Build our app and trigger a frame.
    await tester.pumpWidget(const IslamiApp());
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('Welcome To Islmi App'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('Welcome To Islami'), findsOneWidget);
    expect(
      find.text('We Are Very Excited To Have You In Our\nCommunity'),
      findsOneWidget,
    );

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Reading the Quran'), findsOneWidget);

    await tester.tap(find.text('Back'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome To Islami'), findsOneWidget);

    // Walk to the last page and finish the intro: it lands on the main
    // screens, where the Quran tab shows its search field and lists.
    for (var i = 0; i < 4; i++) {
      final next = find.text('Next');
      if (next.evaluate().isEmpty) break;
      await tester.tap(next);
      await tester.pumpAndSettle();
    }
    expect(find.text('Finish'), findsOneWidget);
    await tester.tap(find.text('Finish'));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('Sura Name'), findsOneWidget);
    expect(find.text('Suras List'), findsOneWidget);
  });
}
