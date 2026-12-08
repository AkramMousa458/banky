import 'package:banky/core/utils/assets.dart';
import 'package:banky/core/widgets/language_toggle_button.dart';
import 'package:banky/features/home/presentation/widgets/home_screen_body.dart';
import 'package:flutter/material.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/theme_utils.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  static const String routeName = '/home-screen';

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeUtils.isDark(context);

    // Re-add MultiBlocProvider here once HomeScreen cubits are registered.
    return Scaffold(
      appBar: AppBar(
        backgroundColor: isDark
            ? Theme.of(context).scaffoldBackgroundColor
            : AppColors.white,
        elevation: 0,
        toolbarHeight: 70,
        title: Image.asset(Assets.logo, height: 45),
        centerTitle: false,
        actions: const [
          // SizedBox(width: 10),
          LanguageToggleButton(),
        ],
      ),
      body: SafeArea(
        child: RefreshIndicator(
          color: AppColors.primary,
          backgroundColor: isDark ? AppColors.darkCard : AppColors.white,
          onRefresh: () async {
            // locator<ServicesCubit>().fetchServices();
            // locator<ContactCubit>().fetchContacts();
            // locator<StatisticsCubit>().getStatistics();
            // locator<HomeSectionsCubit>().getHomeSections();
          },
          child: const HomeScreenBody(),
        ),
      ),
    );
  }
}
