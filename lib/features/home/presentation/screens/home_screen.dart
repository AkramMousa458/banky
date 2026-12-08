import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/features/home/presentation/widgets/home_app_bar.dart';
import 'package:banky/features/home/presentation/widgets/home_screen_body.dart';
import 'package:flutter/material.dart';

/// Main Home Screen presenting branch booking UI sections without business logic.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  static const String routeName = '/home-screen';

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeUtils.isDark(context);

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.darkScaffold
          : AppColors.lightScaffold,
      appBar: const HomeAppBar(),
      body: RefreshIndicator(
        color: AppColors.skyBlue,
        backgroundColor: isDark ? AppColors.darkCard : AppColors.white,
        onRefresh: () async {},
        child: const HomeScreenBody(),
      ),
    );
  }
}
