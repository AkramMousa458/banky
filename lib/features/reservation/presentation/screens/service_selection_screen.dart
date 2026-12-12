import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_navigator.dart';
import 'package:banky/core/utils/service_locator.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/core/widgets/app_async_body.dart';
import 'package:banky/core/widgets/booking_app_bar.dart';
import 'package:banky/core/widgets/custom_button.dart';
import 'package:banky/core/widgets/custom_step_progress_header.dart';
import 'package:banky/features/reservation/data/models/reservation_draft.dart';
import 'package:banky/features/reservation/presentation/manager/service_selection_cubit.dart';
import 'package:banky/features/reservation/presentation/screens/appointment_selection_screen.dart';
import 'package:banky/features/reservation/presentation/widgets/reservation_footer_container.dart';
import 'package:banky/features/reservation/presentation/widgets/service_selection/selectable_service_card.dart';
import 'package:banky/features/reservation/presentation/widgets/service_selection/selected_branch_banner.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Step 2 of 4: Service Selection screen.
class ServiceSelectionScreen extends StatefulWidget {
  final ReservationDraft? draft;

  const ServiceSelectionScreen({super.key, this.draft});

  static const String routeName = '/reservation-service';

  @override
  State<ServiceSelectionScreen> createState() => _ServiceSelectionScreenState();
}

class _ServiceSelectionScreenState extends State<ServiceSelectionScreen> {
  late final ReservationDraft _draft;

  @override
  void initState() {
    super.initState();
    _draft = widget.draft ?? ReservationDraft.initial();
  }

  void _onContinue(ServiceSelectionSuccess state) {
    final updatedDraft = _draft.copyWith(service: state.selectedService);
    pushNamedOrPage(
      context: context,
      routeName: AppointmentSelectionScreen.routeName,
      extra: updatedDraft,
      page: AppointmentSelectionScreen(draft: updatedDraft),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeUtils.isDark(context);
    final primaryText = isDark
        ? AppColors.darkTextPrimary
        : AppColors.lightTextPrimary;

    return BlocProvider(
      create: (_) => locator<ServiceSelectionCubit>()
        ..loadServices(
          preferredServiceId: _draft.service.id.isNotEmpty
              ? _draft.service.id
              : null,
        ),
      child: Scaffold(
        backgroundColor: isDark
            ? AppColors.darkScaffold
            : AppColors.lightScaffold,
        appBar: const BookingAppBar(
          showBackButton: true,
          titleKey: 'res_app_bar_service_title',
          subtitleKey: 'res_app_bar_subtitle',
        ),
        body: BlocBuilder<ServiceSelectionCubit, ServiceSelectionState>(
          builder: (context, state) {
            return AppAsyncBody(
              isLoading:
                  state is ServiceSelectionLoading ||
                  state is ServiceSelectionInitial,
              failureMessage: state is ServiceSelectionFailure
                  ? state.message
                  : null,
              onRetry: () => context.read<ServiceSelectionCubit>().loadServices(
                preferredServiceId: _draft.service.id,
              ),
              child: state is ServiceSelectionSuccess
                  ? Column(
                      children: [
                        Expanded(
                          child: SingleChildScrollView(
                            physics: const AlwaysScrollableScrollPhysics(),
                            padding: EdgeInsets.symmetric(
                              horizontal: 16.w,
                              vertical: 16.h,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                CustomStepProgressHeader(
                                  currentStep: 2,
                                  showLeadingDot: true,
                                  stepLabelKey: 'res_step_2_of_4',
                                  trailingLabelKey: 'res_step_2_trailing',
                                  activeColor: AppColors.skyBlue,
                                  stepTextColor: isDark
                                      ? AppColors.darkTextPrimary
                                      : AppColors.navy,
                                ),
                                SizedBox(height: 14.h),
                                SelectedBranchBanner(
                                  branch: _draft.branch,
                                  onChangePressed: () =>
                                      Navigator.of(context).maybePop(),
                                ),
                                SizedBox(height: 16.h),
                                for (
                                  int i = 0;
                                  i < state.services.length;
                                  i++
                                ) ...[
                                  SelectableServiceCard(
                                    service: state.services[i],
                                    isSelected:
                                        state.services[i].id ==
                                        state.selectedService.id,
                                    onTap: () => context
                                        .read<ServiceSelectionCubit>()
                                        .selectService(state.services[i]),
                                  ),
                                  if (i != state.services.length - 1)
                                    SizedBox(height: 12.h),
                                ],
                              ],
                            ),
                          ),
                        ),
                        ReservationFooterContainer(
                          child: Row(
                            children: [
                              Expanded(
                                flex: 4,
                                child: CustomButton(
                                  text: 'res_previous',
                                  height: 50.h,
                                  borderRadius: 14.r,
                                  backgroundColor: isDark
                                      ? AppColors.darkInputFill
                                      : AppColors.buttonMuted,
                                  textColor: primaryText,
                                  icon: Icon(
                                    Icons.arrow_back_rounded,
                                    size: 17.sp,
                                    color: primaryText,
                                  ),
                                  onPressed: () =>
                                      Navigator.of(context).maybePop(),
                                ),
                              ),
                              SizedBox(width: 10.w),
                              Expanded(
                                flex: 7,
                                child: CustomButton(
                                  text: 'res_continue',
                                  height: 50.h,
                                  borderRadius: 14.r,
                                  backgroundColor: AppColors.navy,
                                  textColor: AppColors.white,
                                  trailingIcon: Icon(
                                    Icons.arrow_forward_rounded,
                                    size: 17.sp,
                                    color: AppColors.white,
                                  ),
                                  onPressed: () => _onContinue(state),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    )
                  : const SizedBox.shrink(),
            );
          },
        ),
      ),
    );
  }
}
