import 'package:daftari_app_project/views/sign_up_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final fields = find.byType(TextFormField);
  final submit = find.text('إنشاء الحساب وبدء الاستخدام');

  Future<void> openPage(WidgetTester tester, {VoidCallback? onLogin}) async {
    await tester.pumpWidget(MaterialApp(home: SignUpScreen(onLogin: onLogin)));
    await tester.pumpAndSettle();
  }

  Future<void> press(WidgetTester tester, Finder target) async {
    await tester.pumpAndSettle();
    await tester.ensureVisible(target);
    await tester.pumpAndSettle();
    await tester.tap(target);
    await tester.pumpAndSettle();
  }

  testWidgets('Show five fields in Arabic and validate on submit', (
    tester,
  ) async {
    await openPage(tester);
    expect(fields, findsNWidgets(5));
    expect(Directionality.of(tester.element(fields.first)), TextDirection.rtl);
    await tester.enterText(fields.first, 'سوبرماركت دفتري');
    await tester.pump();
    expect(find.text('أدخل اسم المتجر'), findsNothing);
    await press(tester, submit);
    expect(find.text('أدخل رقم الهاتف'), findsOneWidget);
    expect(find.text('أدخل كلمة المرور'), findsOneWidget);
    expect(find.text('أدخل اسم المتجر'), findsOneWidget);
    expect(find.byType(SnackBar), findsNothing);
  });

  testWidgets('Password visibility, edit and clearing update the meter', (
    tester,
  ) async {
    await openPage(tester);
    bool hidden() =>
        tester.widget<TextField>(find.byType(TextField).last).obscureText;
    expect(hidden(), isTrue);
    await tester.enterText(fields.last, 'abc');
    await tester.pump();
    expect(find.text('ضعيفة جداً'), findsOneWidget);
    await press(tester, find.byTooltip('إظهار كلمة المرور'));
    expect(hidden(), isFalse);
    await press(tester, find.byTooltip('إخفاء كلمة المرور'));
    expect(hidden(), isTrue);
    await tester.enterText(fields.last, 'Test12345!');
    await tester.pump();
    expect(find.text('قوية وممتازة'), findsOneWidget);
    await tester.enterText(fields.last, '');
    await tester.pump();
    expect(find.text('أدخل 6 أحرف على الأقل'), findsOneWidget);
  });

  testWidgets(
    'Invalid phone blocks submit, valid form only shows a demo notice',
    (tester) async {
      await openPage(tester);
      final samples = ['اسم تجريبي', 'متجر تجريبي', '123', '', 'Daftari!20'];
      for (var i = 0; i < samples.length; i++) {
        await tester.enterText(fields.at(i), samples[i]);
      }
      await press(tester, submit);
      expect(find.text('تحقق من رقم الهاتف'), findsOneWidget);
      expect(find.byType(SnackBar), findsNothing);
      await tester.enterText(fields.at(2), '٥٩٠٠٠٠٠٠٠');
      await press(tester, submit);
      expect(find.textContaining('دون حفظها'), findsOneWidget);
    },
  );

  testWidgets('Login is delegated to the host screen', (tester) async {
    var loginCount = 0;
    await openPage(tester, onLogin: () => loginCount++);
    await press(tester, find.text('تسجيل الدخول'));
    expect(loginCount, 1);
  });

  testWidgets('Small screen and keyboard keep the form scrollable', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 568);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetViewInsets);
    await openPage(tester);
    tester.view.viewInsets = const FakeViewPadding(bottom: 235);
    await tester.pumpAndSettle();
    await press(tester, submit);
    expect(tester.takeException(), isNull);
    expect(find.text('أدخل اسم المتجر'), findsOneWidget);
  });
  testWidgets('Google only shows a demo notice', (tester) async {
    await openPage(tester);
    await press(tester, find.text('التسجيل السريع عبر Google'));
    expect(find.textContaining('غير مفعّل في المعاينة'), findsOneWidget);
    expect(fields, findsNWidgets(5));
  });
  testWidgets('Unchecked terms prevent demo submission', (tester) async {
    await openPage(tester);
    final samples = [
      'اسم تجريبي',
      'متجر تجريبي',
      '590000000',
      'store@gmail.com',
      '123456',
    ];
    for (var i = 0; i < samples.length; i++) {
      await tester.enterText(fields.at(i), samples[i]);
    }
    await press(tester, find.byType(Checkbox));
    await press(tester, submit);
    expect(find.textContaining('راجع شروط الخدمة'), findsOneWidget);
    expect(find.textContaining('دون حفظها'), findsNothing);
  });
}
