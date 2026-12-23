import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:flutter_application_1/screens/NavigationBarScreen.dart';
import 'package:flutter_application_1/widgets/recently_suras_list.dart';
import 'package:flutter_application_1/widgets/sura_list_tile.dart';

Future<void> _loadFont(String family, List<String> paths) async {
  final loader = FontLoader(family);
  for (final p in paths) {
    final bytes = File(p).readAsBytesSync();
    loader.addFont(Future.value(ByteData.view(bytes.buffer)));
  }
  await loader.load();
}

Widget _app() {
  return ScreenUtilInit(
    designSize: const Size(430, 932),
    builder: (_, child) => const MaterialApp(
      home: Scaffold(body: Navigationbarscreen()),
    ),
  );
}

void main() {
  setUpAll(() async {
    await _loadFont('first', [
      'assets/urbanist_bold.ttf',
      'assets/urbanist_regular.ttf',
      'assets/urbanist_semibold.ttf',
    ]);
    await _loadFont('Janna LT', ['assets/Islami Files/Fonts/Janna LT Bold.ttf']);
  });

  testWidgets('Quran page: both lists render, scroll and survive the keyboard', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetViewInsets);

    await tester.pumpWidget(_app());
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump(const Duration(milliseconds: 400));

    expect(tester.takeException(), isNull, reason: 'first frame threw');
    expect(find.byType(RecentlySurasList), findsOneWidget);
    expect(find.byType(SuraListTile), findsWidgets);

    if (!kIsWeb) {
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('goldens/quran_before_scroll.png'),
      );
    }

    final horizontal = find.descendant(
      of: find.byType(RecentlySurasList),
      matching: find.byType(Scrollable),
    );
    final vertical = find.byType(Scrollable).first;
    final hPos = tester.state<ScrollableState>(horizontal).position;
    final vPos = tester.state<ScrollableState>(vertical).position;
    // ignore: avoid_print
    print('BEFORE h=${hPos.pixels}/${hPos.maxScrollExtent} '
        'v=${vPos.pixels}/${vPos.maxScrollExtent}');

    await tester.drag(horizontal, const Offset(-300, 0));
    await tester.pumpAndSettle();
    expect(hPos.pixels, greaterThan(0), reason: 'Most Recently did not scroll');

    await tester.drag(find.byType(SuraListTile).first, const Offset(0, -400));
    await tester.pumpAndSettle();
    expect(vPos.pixels, greaterThan(0), reason: 'Suras List did not scroll');

    // The whole list is reachable: scroll to the last sura.
    await tester.scrollUntilVisible(
      find.text('An-Nas'),
      600,
      scrollable: vertical,
      maxScrolls: 60,
    );
    expect(find.text('An-Nas'), findsOneWidget);

    if (!kIsWeb) {
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('goldens/quran_after_scroll.png'),
      );
    }

    // Keyboard open while searching: the list keeps usable height.
    tester.view.viewInsets = const FakeViewPadding(bottom: 300);
    await tester.pump(const Duration(milliseconds: 300));
    expect(tester.takeException(), isNull, reason: 'keyboard layout threw');

    final viewport = tester.getSize(vertical);
    // ignore: avoid_print
    print('KEYBOARD viewport=$viewport v=${vPos.pixels}');
    expect(viewport.height, greaterThan(100));

    final before = vPos.pixels;
    await tester.drag(find.byType(SuraListTile).first, const Offset(0, -200));
    await tester.pumpAndSettle();
    expect(vPos.pixels, greaterThan(before), reason: 'list dead with keyboard');
  });
}
