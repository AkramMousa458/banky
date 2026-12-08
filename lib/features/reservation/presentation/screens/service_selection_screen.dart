import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/core/widgets/booking_app_bar.dart';
import 'package:banky/core/widgets/custom_button.dart';
import 'package:banky/core/widgets/custom_info_banner.dart';
import 'package:banky/core/widgets/custom_step_progress_header.dart';
import 'package:banky/features/reservation/data/datasources/reservation_mock_data.dart';
import 'package:banky/features/reservation/data/models/booking_service_model.dart';
import 'package:banky/features/reservation/data/models/reservation_draft.dart';
import 'package:banky/features/reservation/presentation/screens/appointment_selection_screen.dart';
import 'package:banky/features/reservation/presentation/widgets/reservation_footer_container.dart';
import 'package:banky/features/reservation/presentation/widgets/reservation_header_title.dart';
import 'package:banky/features/reservation/presentation/widgets/service_selection/selectable_service_card.dart';
import 'package:banky/features/reservation/presentation/widgets/service_selection/selected_branch_banner.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

/// Step 2 of 4: Service Selection screen with selected branch summary and service radio cards.
class ServiceSelectionScreen extends StatefulWidget {
  final ReservationDraft? draft;

  const ServiceSelectionScreen({super.key, this.draft});

  static const String routeName = '/reservation-service';

  @override
  State<ServiceSelectionScreen> createState() => _ServiceSelectionScreenState();
}

class _ServiceSelectionScreenState extends State<ServiceSelectionScreen> {
  late ReservationDraft _draft;
  late BookingServiceModel _selectedService;

  @override
  void initState() {
    super.initState();
    _draft = widget.draft ?? ReservationDraft.initial();
    _selectedService = _draft.service;
  }

  void _onPrevious() {
    Navigator.of(context).maybePop();
  }

  void _onContinue() {
    final updatedDraft = _draft.copyWith(service: _selectedService);
    final router = GoRouter.maybeOf(context);
    if (router != null) {
      context.push(AppointmentSelectionScreen.routeName, extra: updatedDraft);
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => AppointmentSelectionScreen(draft: updatedDraft),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeUtils.isDark(context);
    final primaryText = isDark
        ? AppColors.darkTextPrimary
        : AppColors.lightTextPrimary;

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.darkScaffold
          : AppColors.lightScaffold,
      appBar: const BookingAppBar(
        showBackButton: true,
        titleKey: 'res_app_bar_service_title',
        subtitleKey: 'res_app_bar_subtitle',
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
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
                    onChangePressed: _onPrevious,
                  ),
                  SizedBox(height: 18.h),
                  const ReservationHeaderTitle(
                    titleKey: 'res_service_headline',
                    subtitleKey: 'res_service_subtitle',
                  ),
                  SizedBox(height: 14.h),
                  CustomInfoBanner(
                    messageKey: 'res_service_privacy_note',
                    icon: Icons.verified_user_outlined,
                    iconColor: AppColors.skyBlue,
                    wrapIconInCircle: true,
                    iconBackgroundColor: AppColors.skyBlueSoft,
                    backgroundColor: isDark
                        ? AppColors.darkCard
                        : AppColors.surfaceMuted,
                  ),
                  SizedBox(height: 16.h),
                  for (
                    int i = 0;
                    i < ReservationMockData.services.length;
                    i++
                  ) ...[
                    SelectableServiceCard(
                      service: ReservationMockData.services[i],
                      isSelected:
                          ReservationMockData.services[i].id ==
                          _selectedService.id,
                      onTap: () => setState(
                        () =>
                            _selectedService = ReservationMockData.services[i],
                      ),
                    ),
                    if (i != ReservationMockData.services.length - 1)
                      SizedBox(height: 12.h),
                  ],
                  SizedBox(height: 12.h),
                ],
              ),
            ),
          ),
          ReservationFooterContainer(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomInfoBanner(
                  messageKey: 'res_service_footer_note',
                  backgroundColor: AppColors.transparent,
                  borderColor: AppColors.transparent,
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                ),
                SizedBox(height: 10.h),
                Row(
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
                        onPressed: _onPrevious,
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Expanded(
                      flex: 7,
                      child: CustomButton(
                        text: 'res_continue_to_appointment',
                        height: 50.h,
                        borderRadius: 14.r,
                        backgroundColor: AppColors.navy,
                        textColor: AppColors.white,
                        trailingIcon: Icon(
                          Icons.arrow_forward_rounded,
                          size: 17.sp,
                          color: AppColors.white,
                        ),
                        onPressed: _onContinue,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
