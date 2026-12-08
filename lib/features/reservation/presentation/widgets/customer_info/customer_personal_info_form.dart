import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/core/widgets/custom_section_card.dart';
import 'package:banky/core/widgets/custom_status_badge.dart';
import 'package:banky/core/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Personal information form card for full name, Egyptian mobile number, and optional National ID.
class CustomerPersonalInfoForm extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController nameController;
  final TextEditingController phoneController;
  final TextEditingController nationalIdController;

  const CustomerPersonalInfoForm({
    super.key,
    required this.formKey,
    required this.nameController,
    required this.phoneController,
    required this.nationalIdController,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeUtils.isDark(context);
    final primaryText = isDark
        ? AppColors.darkTextPrimary
        : AppColors.lightTextPrimary;
    final secondaryText = isDark
        ? AppColors.darkTextSecondary
        : AppColors.lightTextSecondary;
    final inputFill = isDark
        ? AppColors.darkInputFill
        : AppColors.surfaceMuted;

    return CustomSectionCard(
      borderRadius: 20.r,
      padding: EdgeInsets.all(16.w),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(
                  Icons.badge_outlined,
                  size: 20.sp,
                  color: AppColors.skyBlue,
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: Text(
                    translate('res_personal_info_title'),
                    style: AppStyles.textstyle16.copyWith(
                      fontSize: 15.5.sp,
                      fontWeight: FontWeight.w700,
                      color: primaryText,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            CustomTextField(
              label: translate('res_full_name_label'),
              hintText: translate('res_full_name_hint'),
              controller: nameController,
              isRequired: true,
              fillColor: inputFill,
              borderColor: AppColors.transparent,
              focusedBorderColor: AppColors.skyBlue,
              prefixIcon: Icon(
                Icons.person_outline_rounded,
                size: 19.sp,
                color: secondaryText,
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return translate('res_full_name_error');
                }
                return null;
              },
            ),
            SizedBox(height: 16.h),
            RichText(
              text: TextSpan(
                text: translate('res_mobile_label'),
                style: AppStyles.textstyle14.copyWith(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                  color: primaryText,
                ),
                children: [
                  TextSpan(
                    text: ' *',
                    style: AppStyles.textstyle14.copyWith(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColors.error500,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 8.h),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 50.h,
                  padding: EdgeInsets.symmetric(horizontal: 12.w),
                  decoration: BoxDecoration(
                    color: inputFill,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  alignment: Alignment.center,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('🇪🇬', style: TextStyle(fontSize: 16.sp)),
                      SizedBox(width: 6.w),
                      Text(
                        '+20',
                        textDirection: TextDirection.ltr,
                        style: AppStyles.textstyle14Bold.copyWith(
                          fontSize: 13.sp,
                          color: primaryText,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: CustomTextField(
                    label: '',
                    showLabel: false,
                    hintText: translate('res_mobile_hint'),
                    controller: phoneController,
                    keyboardType: TextInputType.phone,
                    textDirection: TextDirection.ltr,
                    maxLength: 13,
                    fillColor: inputFill,
                    borderColor: AppColors.transparent,
                    focusedBorderColor: AppColors.skyBlue,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[\d\s]')),
                    ],
                    prefixIcon: Icon(
                      Icons.smartphone_rounded,
                      size: 19.sp,
                      color: secondaryText,
                    ),
                    validator: (value) {
                      final digits = (value ?? '').replaceAll(RegExp(r'\s+'), '');
                      if (digits.length != 11 || !digits.startsWith('01')) {
                        return translate('res_mobile_error');
                      }
                      return null;
                    },
                  ),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            Row(
              children: [
                Icon(
                  Icons.sms_outlined,
                  size: 15.sp,
                  color: AppColors.skyBlue,
                ),
                SizedBox(width: 6.w),
                Expanded(
                  child: Text(
                    translate('res_sms_helper_note'),
                    style: AppStyles.textstyle10.copyWith(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.skyBlue,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            CustomTextField(
              label: translate('res_national_id_label'),
              hintText: translate('res_national_id_hint'),
              controller: nationalIdController,
              keyboardType: TextInputType.number,
              textDirection: TextDirection.ltr,
              maxLength: 14,
              fillColor: inputFill,
              borderColor: AppColors.transparent,
              focusedBorderColor: AppColors.skyBlue,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              labelTrailing: CustomStatusBadge(
                text: 'res_optional_badge',
                backgroundColor: isDark
                    ? AppColors.darkInputFill
                    : AppColors.buttonMuted,
                textColor: secondaryText,
                borderRadius: 8.r,
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                textStyle: AppStyles.textstyle10.copyWith(
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w600,
                  color: secondaryText,
                ),
              ),
              prefixIcon: Icon(
                Icons.pin_outlined,
                size: 19.sp,
                color: secondaryText,
              ),
              validator: (value) {
                final trimmed = (value ?? '').trim();
                if (trimmed.isNotEmpty && trimmed.length != 14) {
                  return translate('res_national_id_error');
                }
                return null;
              },
            ),
          ],
        ),
      ),
    );
  }
}
