import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/language/language_cubit.dart';
import 'package:banky/core/utils/bloc_observer.dart';
import 'package:banky/core/utils/local_storage.dart';
import 'package:banky/core/utils/service_locator.dart';
import 'package:banky/my_app.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    Bloc.observer = AppBlocObserver();

    await setupLocator();
    final localStorage = locator<LocalStorage>();
    final initialLocale = await LanguageCubit.getInitialLocale(localStorage);

    // Initialize flutter_translate with explicit basePath
    var delegate = await AppTranslations.init(
      fallbackLocale: 'en',
      supportedLocales: ['en', 'ar'],
      basePath: 'assets/i18n', // Explicitly specify the i18n folder
    );

    // Get initial theme brightness (saved or device)
    // final initialBrightness = await ThemeCubit.getInitialBrightness(
    //   localStorage,
    // );

    // Run the app
    runApp(
      LocalizedApp(
        delegate,
        MultiBlocProvider(
          providers: [
            BlocProvider<LanguageCubit>(
              create: (_) => LanguageCubit(
                localStorage: localStorage,
                initialLocale: initialLocale,
              ),
            ),
          ],
          child: MyApp(localStorage: localStorage),
        ),
      ),
    );
  } catch (e, stackTrace) {
    if (kDebugMode) {
      print('error: $e');
      print('stackTrace: $stackTrace');
    }
  }
}
