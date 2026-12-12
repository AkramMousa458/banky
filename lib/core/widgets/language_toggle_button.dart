import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/language/language_cubit.dart';
import 'package:banky/core/utils/app_styles.dart';

/// A reusable language toggle button widget
class LanguageToggleButton extends StatelessWidget {
  const LanguageToggleButton({super.key});

  /// Toggles the app language via [LanguageCubit] and updates [LocalizedApp].
  static Future<void> toggle(BuildContext context) async {
    final cubit = context.read<LanguageCubit>();
    await cubit.toggleLanguage();

    if (!context.mounted) return;

    await LocalizedApp.of(context).changeLocale(cubit.state);
    _refetchLocalizedContent();
  }

  static void _refetchLocalizedContent() {
    // locator<ServicesCubit>().fetchServices();
    // locator<ContactCubit>().fetchContacts();
    // locator<StatisticsCubit>().getStatistics();
    // locator<HomeSectionsCubit>().getHomeSections();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LanguageCubit, Locale>(
      builder: (context, locale) {
        final isArabic = locale.languageCode == 'ar';

        return InkWell(
          onTap: () => toggle(context),
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.language,
                  size: 20.w,
                  color: Theme.of(context).appBarTheme.foregroundColor,
                ),
                SizedBox(width: 4.w),
                Text(
                  isArabic ? '🇪🇬' : '🇺🇸',
                  style: AppStyles.textstyle14.copyWith(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).appBarTheme.foregroundColor,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
