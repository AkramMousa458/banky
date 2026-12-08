import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/language/language_cubit.dart';
import 'package:banky/core/utils/local_storage.dart';
import 'package:banky/features/home/presentation/screens/home_screen.dart';
import 'package:banky/features/service_guide/presentation/screens/service_guide_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _TestLanguageCubit extends LanguageCubit {
  _TestLanguageCubit({required super.localStorage, required super.initialLocale});

  @override
  Future<void> setArabic() async => emit(const Locale('ar', ''));

  @override
  Future<void> setEnglish() async => emit(const Locale('en', ''));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<void> pumpScreen(
    WidgetTester tester, {
    required Locale locale,
    required Widget home,
  }) async {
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
            home: home,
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

    await pumpScreen(
      tester,
      locale: const Locale('ar', ''),
      home: const HomeScreen(),
    );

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

    await pumpScreen(
      tester,
      locale: const Locale('en', ''),
      home: const HomeScreen(),
    );

    expect(find.text('Welcome to Appointment Booking'), findsOneWidget);
    expect(find.text('Book Your Appointment Now'), findsOneWidget);
    expect(find.text('Current Booking Status'), findsOneWidget);
    expect(find.text('Quick Access to Services'), findsOneWidget);
    expect(find.text('Featured Branch Services'), findsOneWidget);
    expect(find.text('How does appointment booking work?'), findsOneWidget);
    expect(find.text('24/7 Call Center: 19623'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'ServiceGuideScreen renders all sections in Arabic without overflow',
    (tester) async {
      tester.view.physicalSize = const Size(375, 812);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await pumpScreen(
        tester,
        locale: const Locale('ar', ''),
        home: const ServiceGuideScreen(),
      );

      expect(find.text('كيف تعمل خدمة حجز المواعيد؟'), findsOneWidget);
      expect(find.text('خطوات حجز الموعد'), findsOneWidget);
      expect(find.text('مميزات الحجز الإلكتروني'), findsOneWidget);
      expect(find.text('ابدأ الحجز الآن'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'ServiceGuideScreen renders all sections in English without overflow',
    (tester) async {
      tester.view.physicalSize = const Size(375, 812);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await pumpScreen(
        tester,
        locale: const Locale('en', ''),
        home: const ServiceGuideScreen(),
      );

      expect(find.text('How does appointment booking work?'), findsOneWidget);
      expect(find.text('Appointment Booking Steps'), findsOneWidget);
      expect(find.text('E-Booking Benefits'), findsOneWidget);
      expect(find.text('Start Booking Now'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'Tapping User Guide navigates to ServiceGuideScreen via GoRouter and pops back',
    (tester) async {
      tester.view.physicalSize = const Size(375, 812);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      final translations = await AppTranslations.init(
        fallbackLocale: 'en',
        supportedLocales: ['en', 'ar'],
        basePath: 'assets/i18n',
      );
      await translations.setLocale(const Locale('ar', ''));

      final router = GoRouter(
        initialLocation: HomeScreen.routeName,
        routes: [
          GoRoute(
            path: HomeScreen.routeName,
            builder: (_, _) => const HomeScreen(),
          ),
          GoRoute(
            path: ServiceGuideScreen.routeName,
            builder: (_, _) => const ServiceGuideScreen(),
          ),
        ],
      );

      await tester.pumpWidget(
        LocalizedApp(
          translations,
          ScreenUtilInit(
            designSize: const Size(375, 812),
            minTextAdapt: true,
            builder: (_, _) => MaterialApp.router(
              routerConfig: router,
              locale: const Locale('ar', ''),
              localizationsDelegates: const [
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              supportedLocales: const [Locale('en', ''), Locale('ar', '')],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final guideLink = find.text('دليل الاستخدام');
      await tester.ensureVisible(guideLink);
      await tester.tap(guideLink);
      await tester.pumpAndSettle();

      expect(find.byType(ServiceGuideScreen), findsOneWidget);
      expect(find.text('خطوات حجز الموعد'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.arrow_back_rounded));
      await tester.pumpAndSettle();

      expect(find.byType(HomeScreen), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'Tapping EN/AR in BookingAppBar toggles LanguageCubit and updates UI locale',
    (tester) async {
      tester.view.physicalSize = const Size(375, 812);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      SharedPreferences.setMockInitialValues({});
      final localStorage = await LocalStorage.init();
      final translations = await AppTranslations.init(
        fallbackLocale: 'en',
        supportedLocales: ['en', 'ar'],
        basePath: 'assets/i18n',
      );
      await translations.setLocale(const Locale('ar', ''));

      await tester.pumpWidget(
        LocalizedApp(
          translations,
          BlocProvider<LanguageCubit>(
            create: (_) => _TestLanguageCubit(
              localStorage: localStorage,
              initialLocale: const Locale('ar', ''),
            ),
            child: ScreenUtilInit(
              designSize: const Size(375, 812),
              minTextAdapt: true,
              builder: (_, _) => BlocBuilder<LanguageCubit, Locale>(
                builder: (context, locale) => MaterialApp(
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
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('EN'), findsOneWidget);
      expect(find.text('أهلاً بك في خدمة حجز المواعيد'), findsOneWidget);

      await tester.tap(find.text('EN'));
      await tester.pumpAndSettle();

      expect(find.text('AR'), findsOneWidget);
      expect(find.text('Welcome to Appointment Booking'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
