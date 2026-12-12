import 'package:flutter_body_health_calculator_app/main.dart';
import 'package:flutter_body_health_calculator_app/views/about_ui.dart';
import 'package:flutter_body_health_calculator_app/views/splash_screen_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Future<void> tapVisible(WidgetTester tester, String label) async {
  final button = find.text(label);
  await tester.ensureVisible(button);
  await tester.tap(button);
  await tester.pumpAndSettle();
}

void main() {
  for (final size in [const Size(390, 844), const Size(1280, 800)]) {
    testWidgets('Splash, navigation and both calculators at $size',
        (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = size;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(const MyApp());
      await tester.pump(const Duration(seconds: 2));
      expect(find.byType(SplashScreenUi), findsOneWidget);
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle();
      expect(find.byType(AboutUi), findsOneWidget);
      final credits = find.textContaining('© 2026 SAU');
      final about = tester.getRect(find.byType(AboutUi));
      await tester.drag(
          find.byType(SingleChildScrollView), const Offset(0, -600));
      await tester.pumpAndSettle();
      expect(tester.getCenter(credits).dx, closeTo(about.center.dx, 1));
      expect(about.bottom - tester.getBottomLeft(credits).dy, closeTo(16, 1));

      await tapVisible(tester, 'BMI · ดัชนีมวลกาย');
      await tester.pumpAndSettle();
      final fields = find.byType(TextField);
      await tapVisible(tester, 'คำนวณ BMI');
      expect(find.text('กรุณากรอกข้อมูลให้ครบถ้วน'), findsOneWidget);
      await tester.enterText(fields.at(0), '70');
      await tester.enterText(fields.at(1), '0');
      await tapVisible(tester, 'คำนวณ BMI');
      expect(find.text('—'), findsOneWidget);
      await tester.enterText(fields.at(1), '175');
      await tapVisible(tester, 'คำนวณ BMI');
      expect(find.text('22.86'), findsOneWidget);
      expect(find.text('น้ำหนักสมส่วน'), findsOneWidget);
      await tapVisible(tester, 'ล้างข้อมูล');
      expect(find.text('—'), findsOneWidget);
      expect(tester.widget<TextField>(fields.first).controller!.text, isEmpty);

      await tester.tap(find.text('BMR'));
      await tester.pumpAndSettle();
      await tester.enterText(fields.at(0), '70');
      await tester.enterText(fields.at(1), '175');
      await tester.enterText(fields.at(2), '30');
      await tapVisible(tester, 'คำนวณ BMR');
      expect(find.text('1695.67'), findsOneWidget);
      await tapVisible(tester, 'หญิง');
      await tapVisible(tester, 'คำนวณ BMR');
      expect(find.text('1507.13'), findsOneWidget);
      await tapVisible(tester, 'ล้างข้อมูล');
      expect(find.text('—'), findsOneWidget);
      expect(tester.widget<TextField>(fields.last).controller!.text, isEmpty);
    });
  }
  testWidgets('About credits scroll into view on a short screen',
      (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(360, 480);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MaterialApp(
        home: Scaffold(
      body: AboutUi(onBmi: () {}, onBmr: () {}),
    )));
    final page = find.byType(SingleChildScrollView);
    final credits = find.textContaining('© 2026 SAU');
    await tester.pumpAndSettle();
    expect(tester.getRect(credits).bottom,
        greaterThan(tester.getRect(page).bottom));
    await tester.drag(page, const Offset(0, -1000));
    await tester.pumpAndSettle();
    expect(tester.getRect(page).bottom - tester.getRect(credits).bottom,
        closeTo(16, 1));
    expect(tester.getRect(credits).top,
        greaterThan(tester.getRect(find.text('BMR · พลังงานพื้นฐาน')).bottom));
  });
}
