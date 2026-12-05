import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:flutter_ui_mockups/main.dart';
import 'package:flutter_ui_mockups/screens/complex/course_screen.dart';
import 'package:flutter_ui_mockups/screens/complex/popular_menu_screen.dart';
import 'package:flutter_ui_mockups/screens/simple/deep_relax_screen.dart';
import 'package:flutter_ui_mockups/screens/simple/medinow_screen.dart';

void main() {
  testWidgets('галерея переключает простые и сложные макеты', (
    WidgetTester tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const MockupLabApp());
    await tester.pumpAndSettle();

    expect(find.text('MOCKUP LAB'), findsOneWidget);
    expect(find.text('Medinow'), findsOneWidget);
    expect(find.text('Deep Relax'), findsOneWidget);

    await tester.tap(find.text('Сложные'));
    await tester.pumpAndSettle();

    expect(find.text('Popular Menu'), findsWidgets);
    expect(find.text('3D Design Basic'), findsWidgets);
  });

  testWidgets('карточка открывает полноэкранный просмотр макета', (
    WidgetTester tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const MockupLabApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Medinow'));
    await tester.pumpAndSettle();

    expect(find.text('Макет · 390 × 844'), findsOneWidget);
    expect(find.text('FLUTTER'), findsOneWidget);
  });

  testWidgets('все четыре экрана собираются без исключений', (
    WidgetTester tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    const List<Widget> screens = [
      MedinowScreen(),
      DeepRelaxScreen(),
      PopularMenuScreen(),
      CourseScreen(),
    ];

    for (final Widget screen in screens) {
      await tester.pumpWidget(
        MaterialApp(
          debugShowCheckedModeBanner: false,
          home: Scaffold(body: Center(child: screen)),
        ),
      );
      await tester.pump(const Duration(milliseconds: 400));
      expect(tester.takeException(), isNull);
    }
  });
}
