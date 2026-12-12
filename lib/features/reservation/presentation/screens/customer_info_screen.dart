import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_navigator.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/core/widgets/booking_app_bar.dart';
import 'package:banky/core/widgets/custom_button.dart';
import 'package:banky/core/widgets/custom_step_progress_header.dart';
import 'package:banky/features/reservation/data/models/reservation_draft.dart';
import 'package:banky/features/reservation/presentation/screens/booking_review_screen.dart';
import 'package:banky/features/reservation/presentation/widgets/customer_info/appointment_ticket_summary_card.dart';
import 'package:banky/features/reservation/presentation/widgets/customer_info/customer_personal_info_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Step 4 of 4: Customer Information screen.
class CustomerInfoScreen extends StatefulWidget {
  final ReservationDraft? draft;

  const CustomerInfoScreen({super.key, this.draft});

  static const String routeName = '/reservation-customer-info';

  @override
  State<CustomerInfoScreen> createState() => _CustomerInfoScreenState();
}

class _CustomerInfoScreenState extends State<CustomerInfoScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _phoneController;
  late final TextEditingController _nationalIdController;
  late ReservationDraft _draft;

  @override
  void initState() {
    super.initState();
    _draft = widget.draft ?? ReservationDraft.initial();
    _nameController = TextEditingController(text: _draft.customerName);
    _phoneController = TextEditingController(text: _draft.phoneNumber);
    _nationalIdController = TextEditingController(text: _draft.nationalId);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _nationalIdController.dispose();
    super.dispose();
  }

  void _onProceedToReview() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final updatedDraft = _draft.copyWith(
      customerName: _nameController.text.trim(),
      phoneNumber: _phoneController.text.trim(),
      nationalId: _nationalIdController.text.trim(),
    );
    pushNamedOrPage(
      context: context,
      routeName: BookingReviewScreen.routeName,
      extra: updatedDraft,
      page: BookingReviewScreen(draft: updatedDraft),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeUtils.isDark(context);
    final secondaryText = isDark
        ? AppColors.darkTextSecondary
        : AppColors.lightTextSecondary;

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.darkScaffold
          : AppColors.lightScaffold,
      appBar: const BookingAppBar(
        showBackButton: true,
        titleKey: 'res_app_bar_customer_title',
        subtitleKey: 'res_app_bar_subtitle',
      ),
      body: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const CustomStepProgressHeader(
              currentStep: 4,
              stepLabelKey: 'res_step_4_of_4',
              trailingLabelKey: 'res_step_4_trailing',
              activeColor: AppColors.skyBlue,
            ),
            SizedBox(height: 16.h),
            CustomerPersonalInfoForm(
              formKey: _formKey,
              nameController: _nameController,
              phoneController: _phoneController,
              nationalIdController: _nationalIdController,
            ),
            SizedBox(height: 16.h),
            AppointmentTicketSummaryCard(draft: _draft),
            SizedBox(height: 18.h),
            CustomButton(
              text: 'res_proceed_to_review',
              height: 52.h,
              borderRadius: 14.r,
              backgroundColor: AppColors.navy,
              textColor: AppColors.white,
              onPressed: _onProceedToReview,
            ),
            SizedBox(height: 10.h),
            TextButton(
              onPressed: () => Navigator.of(context).maybePop(),
              child: Text(
                translate('res_back_to_edit_appointment'),
                style: AppStyles.textstyle12.copyWith(
                  fontSize: 12.5.sp,
                  fontWeight: FontWeight.w600,
                  color: secondaryText,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
