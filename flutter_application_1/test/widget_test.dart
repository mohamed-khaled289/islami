import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('onboarding assets load and pages navigate', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    for (final asset in [
      'assets/images/islamilogoconstent.png',
      'assets/images/Group.png',
      'assets/images/moscuo.png',
      'assets/images/Frame 3.png',
      'assets/Islami Files/Fonts/Janna LT Bold.ttf',
    ]) {
      expect((await rootBundle.load(asset)).lengthInBytes, greaterThan(0));
    }

    // Build our app and trigger a frame.
    await tester.pumpWidget(const IslamiApp());
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('Welcome To Islami App'), findsOneWidget);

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
    expect(find.text('Done'), findsOneWidget);

    await tester.tap(find.text('Back'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome To Islami'), findsOneWidget);
  });
}
