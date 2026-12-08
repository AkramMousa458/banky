import 'package:banky/core/language/app_translations.dart';
import 'package:banky/features/home/presentation/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<void> pumpHomeScreen(WidgetTester tester, Locale locale) async {
    final translations = await AppTranslations.init(
      fallbackLocale: 'en',
      supportedLocales: ['en', 'ar'],
      basePath: 'assets/i18n',
    );
    await translations.setLocale(locale);

    await tester.pumpWidget(
      LocalizedApp(
        translations,
        ScreenUtilInit(
          designSize: const Size(375, 812),
          minTextAdapt: true,
          builder: (_, _) => MaterialApp(
            locale: locale,
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: const [Locale('en', ''), Locale('ar', '')],
            home: const HomeScreen(),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('HomeScreen renders all sections in Arabic without overflow', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await pumpHomeScreen(tester, const Locale('ar', ''));

    expect(find.text('أهلاً بك في خدمة حجز المواعيد'), findsOneWidget);
    expect(find.text('احجز موعدك الآن'), findsOneWidget);
    expect(find.text('حالة الحجز الحالية'), findsOneWidget);
    expect(find.text('الوصول السريع للخدمات'), findsOneWidget);
    expect(find.text('أبرز خدمات الفروع'), findsOneWidget);
    expect(find.text('كيف تعمل خدمة حجز المواعيد؟'), findsOneWidget);
    expect(find.text('مركز الاتصال الدائم: 19623'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('HomeScreen renders all sections in English without overflow', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await pumpHomeScreen(tester, const Locale('en', ''));

    expect(find.text('Welcome to Appointment Booking'), findsOneWidget);
    expect(find.text('Book Your Appointment Now'), findsOneWidget);
    expect(find.text('Current Booking Status'), findsOneWidget);
    expect(find.text('Quick Access to Services'), findsOneWidget);
    expect(find.text('Featured Branch Services'), findsOneWidget);
    expect(find.text('How does appointment booking work?'), findsOneWidget);
    expect(find.text('24/7 Call Center: 19623'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
