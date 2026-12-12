import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/service_locator.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/features/appointments/presentation/manager/appointments_cubit.dart';
import 'package:banky/features/home/presentation/widgets/home_app_bar.dart';
import 'package:banky/features/home/presentation/widgets/home_screen_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Main Home Screen presenting branch booking UI sections without business logic.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  static const String routeName = '/home-screen';

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeUtils.isDark(context);

    return BlocProvider(
      create: (_) =>
          locator<AppointmentsCubit>()..loadAppointments(upcoming: true),
      child: Scaffold(
        backgroundColor: isDark
            ? AppColors.darkScaffold
            : AppColors.lightScaffold,
        appBar: const HomeAppBar(),
        body: Builder(
          builder: (context) {
            return RefreshIndicator(
              color: AppColors.skyBlue,
              backgroundColor: isDark ? AppColors.darkCard : AppColors.white,
              onRefresh: () =>
                  context.read<AppointmentsCubit>().loadAppointments(
                    upcoming: true,
                  ),
              child: const HomeScreenBody(),
            );
          },
        ),
      ),
    );
  }
}
