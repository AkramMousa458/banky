import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/language/language_cubit.dart';
import 'package:banky/core/utils/local_storage.dart';
import 'package:banky/features/appointments/presentation/screens/my_appointments_screen.dart';
import 'package:banky/features/base/presentation/screens/base_screen.dart';
import 'package:banky/features/branches/presentation/screens/branches_screen.dart';
import 'package:banky/features/reservation/data/models/reservation_draft.dart';
import 'package:banky/features/reservation/presentation/screens/appointment_selection_screen.dart';
import 'package:banky/features/reservation/presentation/screens/booking_review_screen.dart';
import 'package:banky/features/reservation/presentation/screens/booking_success_screen.dart';
import 'package:banky/features/reservation/presentation/screens/branch_selection_screen.dart';
import 'package:banky/features/reservation/presentation/screens/customer_info_screen.dart';
import 'package:banky/features/reservation/presentation/screens/service_selection_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _TestLanguageCubit extends LanguageCubit {
  _TestLanguageCubit({
    required super.localStorage,
    required super.initialLocale,
  });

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

  for (final locale in const [Locale('ar', ''), Locale('en', '')]) {
    final isAr = locale.languageCode == 'ar';

    testWidgets(
      'All reservation screens render cleanly in ${locale.languageCode} without overflow',
      (tester) async {
        tester.view.physicalSize = const Size(375, 812);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);

        final draft = ReservationDraft.initial().copyWith(
          customerName: isAr ? 'أحمد محمود السعيد' : 'Ahmed Mahmoud El-Saeed',
          phoneNumber: '01012345678',
        );

        await pumpScreen(
          tester,
          locale: locale,
          home: BranchSelectionScreen(initialDraft: draft),
        );
        expect(
          find.text(isAr ? 'أين تود زيارتنا؟' : 'Where would you like to visit us?'),
          findsOneWidget,
        );
        expect(tester.takeException(), isNull);

        await pumpScreen(
          tester,
          locale: locale,
          home: ServiceSelectionScreen(draft: draft),
        );
        expect(
          find.text(
            isAr
                ? 'ما هي المعاملة التي ترغب بإتمامها؟'
                : 'Which transaction would you like to complete?',
          ),
          findsOneWidget,
        );
        expect(tester.takeException(), isNull);

        await pumpScreen(
          tester,
          locale: locale,
          home: AppointmentSelectionScreen(draft: draft),
        );
        expect(
          find.text(isAr ? 'التواريخ المتاحة' : 'Available Dates'),
          findsOneWidget,
        );
        expect(
          find.text(isAr ? 'الفترات الزمنية المتاحة' : 'Available Time Slots'),
          findsOneWidget,
        );
        expect(tester.takeException(), isNull);

        await pumpScreen(
          tester,
          locale: locale,
          home: CustomerInfoScreen(draft: draft),
        );
        expect(
          find.text(isAr ? 'البيانات الشخصية' : 'Personal Information'),
          findsOneWidget,
        );
        expect(
          find.text(isAr ? 'ملخص تذكرة الموعد' : 'Appointment Ticket Summary'),
          findsOneWidget,
        );
        expect(tester.takeException(), isNull);

        await pumpScreen(
          tester,
          locale: locale,
          home: BookingReviewScreen(draft: draft),
        );
        expect(
          find.text(isAr ? 'مراجعة وتأكيد الحجز' : 'Review & Confirm Booking'),
          findsWidgets,
        );
        expect(tester.takeException(), isNull);

        await pumpScreen(
          tester,
          locale: locale,
          home: BookingSuccessScreen(draft: draft),
        );
        expect(
          find.text(
            isAr ? 'تم حجز موعدك بنجاح!' : 'Your appointment has been booked!',
          ),
          findsOneWidget,
        );
        expect(find.text('NBE-84920'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  }

  testWidgets('Full reservation wizard flow Step 1 -> 4 -> Review -> Success', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await pumpScreen(
      tester,
      locale: const Locale('en', ''),
      home: const BranchSelectionScreen(),
    );

    // Step 1 -> Step 2
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.byType(ServiceSelectionScreen), findsOneWidget);

    // Step 2 -> Step 3
    await tester.tap(find.text('Continue to Appointment'));
    await tester.pumpAndSettle();
    expect(find.byType(AppointmentSelectionScreen), findsOneWidget);

    // Step 3 -> Step 4
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.byType(CustomerInfoScreen), findsOneWidget);

    // Fill Step 4 required fields and proceed to Review
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Ahmed Mahmoud');
    await tester.enterText(fields.at(1), '01012345678');
    final reviewCta = find.text('Review & Confirm Booking');
    await tester.ensureVisible(reviewCta);
    await tester.tap(reviewCta);
    await tester.pumpAndSettle();
    expect(find.byType(BookingReviewScreen), findsOneWidget);

    // Review -> Success
    final confirmCta = find.text('Confirm Final Booking');
    await tester.ensureVisible(confirmCta);
    await tester.tap(confirmCta);
    await tester.pumpAndSettle();
    expect(find.byType(BookingSuccessScreen), findsOneWidget);
    expect(find.text('NBE-84920'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'Language toggle inside reservation screen updates UI from AR to EN',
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
                  home: const BranchSelectionScreen(),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('أين تود زيارتنا؟'), findsOneWidget);
      await tester.tap(find.text('EN'));
      await tester.pumpAndSettle();

      expect(find.text('Where would you like to visit us?'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'BaseScreen switches between Home, My Appointments, and Branches in AR and EN',
    (tester) async {
      tester.view.physicalSize = const Size(375, 812);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      for (final locale in const [Locale('ar', ''), Locale('en', '')]) {
        final isAr = locale.languageCode == 'ar';

        await pumpScreen(
          tester,
          locale: locale,
          home: const BaseScreen(),
        );

        expect(find.text(isAr ? 'الرئيسية' : 'Home'), findsOneWidget);
        expect(find.text(isAr ? 'مواعيدي' : 'My Appointments'), findsOneWidget);
        expect(find.text(isAr ? 'الفروع' : 'Branches'), findsOneWidget);

        await tester.tap(find.text(isAr ? 'مواعيدي' : 'My Appointments'));
        await tester.pumpAndSettle();
        expect(find.byType(MyAppointmentsScreen), findsOneWidget);
        expect(
          find.text(isAr ? 'سجل جميع المواعيد' : 'Appointments History'),
          findsOneWidget,
        );

        await tester.tap(find.text(isAr ? 'الفروع' : 'Branches'));
        await tester.pumpAndSettle();
        expect(find.byType(BranchesScreen), findsOneWidget);
        expect(
          find.text(isAr ? 'قائمة فروع البنك' : 'Branches Directory'),
          findsOneWidget,
        );
        expect(tester.takeException(), isNull);
      }
    },
  );

  testWidgets('Tapping help icon in BookingAppBar opens BookingHelpDialog', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await pumpScreen(
      tester,
      locale: const Locale('en', ''),
      home: const BranchSelectionScreen(),
    );

    await tester.tap(find.byIcon(Icons.help_outline_rounded));
    await tester.pumpAndSettle();

    expect(find.text('Help & Support'), findsOneWidget);
    expect(find.text('24/7 Call Center (19623)'), findsOneWidget);
    expect(find.text('Booking User Guide'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
