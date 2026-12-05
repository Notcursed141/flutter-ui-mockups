import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:flutter_ui_mockups/screens/complex/course_screen.dart';
import 'package:flutter_ui_mockups/screens/complex/popular_menu_screen.dart';
import 'package:flutter_ui_mockups/screens/gallery_screen.dart';
import 'package:flutter_ui_mockups/screens/simple/deep_relax_screen.dart';
import 'package:flutter_ui_mockups/screens/simple/medinow_screen.dart';
import 'package:flutter_ui_mockups/theme/app_theme.dart';

/// Генерация PNG-скриншотов для отчёта.
///
/// Запуск: flutter test test/screenshots_test.dart
/// Файлы появятся в каталоге screenshots/.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final String? flutterRoot = Platform.environment['FLUTTER_ROOT'];
  final String fontRoot = flutterRoot != null
      ? '$flutterRoot/bin/cache/artifacts/material_fonts'
      : r'C:\Users\akkos\flutter\flutter\bin\cache\artifacts\material_fonts';

  setUpAll(() async {
    await _loadFonts('Roboto', <String>[
      '$fontRoot/roboto-regular.ttf',
      '$fontRoot/roboto-medium.ttf',
      '$fontRoot/roboto-bold.ttf',
      '$fontRoot/roboto-black.ttf',
    ]);
    await _loadFonts('MaterialIcons', <String>[
      '$fontRoot/materialicons-regular.otf',
    ]);
  });

  testWidgets('скриншоты всех макетов и галереи', (WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await _capture(tester, '01_simple_medinow.png', const MedinowScreen());
    await _capture(tester, '02_simple_deep_relax.png', const DeepRelaxScreen());
    await _capture(
      tester,
      '03_complex_popular_menu.png',
      const PopularMenuScreen(),
    );
    await _capture(tester, '04_complex_course.png', const CourseScreen());
    await _capture(tester, '05_gallery_simple.png', const GalleryScreen());
    await _capture(
      tester,
      '06_gallery_complex.png',
      const GalleryScreen(initialLevel: 1),
    );
    await _capture(
      tester,
      '07_complex_course_lessons.png',
      const CourseScreen(),
      interact: (WidgetTester tester) async {
        await tester.drag(
          find.byType(SingleChildScrollView),
          const Offset(0, -360),
        );
      },
    );
  });
}

Future<void> _loadFonts(String family, List<String> paths) async {
  final FontLoader loader = FontLoader(family);
  bool hasFonts = false;
  for (final String path in paths) {
    final File file = File(path);
    if (!file.existsSync()) {
      continue;
    }
    hasFonts = true;
    final Uint8List bytes = await file.readAsBytes();
    loader.addFont(Future<ByteData>.value(ByteData.sublistView(bytes)));
  }
  if (hasFonts) {
    await loader.load();
  }
}

ThemeData get _screenshotTheme {
  final ThemeData base = AppTheme.light();
  return base.copyWith(
    textTheme: base.textTheme.apply(fontFamily: 'Roboto'),
    primaryTextTheme: base.primaryTextTheme.apply(fontFamily: 'Roboto'),
  );
}

Future<void> _capture(
  WidgetTester tester,
  String fileName,
  Widget screen, {
  Future<void> Function(WidgetTester tester)? interact,
}) async {
  final GlobalKey boundaryKey = GlobalKey();
  await tester.pumpWidget(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: _screenshotTheme,
      home: RepaintBoundary(
        key: boundaryKey,
        child: Material(
          type: MaterialType.transparency,
          child: SizedBox(width: 390, height: 844, child: screen),
        ),
      ),
    ),
  );
  await tester.pump();

  await tester.runAsync(() async {
    for (final Element element in find.byType(Image).evaluate()) {
      final Image image = element.widget as Image;
      await precacheImage(image.image, element);
    }
  });
  await tester.pumpAndSettle();

  if (interact != null) {
    await interact(tester);
    await tester.pumpAndSettle();
  }

  final RenderRepaintBoundary boundary =
      boundaryKey.currentContext!.findRenderObject()! as RenderRepaintBoundary;

  await tester.runAsync(() async {
    final ui.Image image = await boundary.toImage(pixelRatio: 2);
    final ByteData? bytes = await image.toByteData(
      format: ui.ImageByteFormat.png,
    );

    final Directory directory = Directory('screenshots');
    if (!directory.existsSync()) {
      directory.createSync(recursive: true);
    }
    File('screenshots/$fileName').writeAsBytesSync(bytes!.buffer.asUint8List());
    image.dispose();
  });
}
