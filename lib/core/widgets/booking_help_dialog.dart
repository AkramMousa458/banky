import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/services/url_launcher_service.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/core/widgets/custom_button.dart';
import 'package:banky/core/widgets/custom_icon_container.dart';
import 'package:banky/core/widgets/custom_info_banner.dart';
import 'package:banky/core/widgets/custom_section_card.dart';
import 'package:banky/features/service_guide/presentation/screens/service_guide_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

/// Informational help and support dialog triggered from [BookingAppBar].
class BookingHelpDialog extends StatelessWidget {
  const BookingHelpDialog({super.key});

  static Future<void> show(BuildContext context) {
    return showDialog<void>(
      context: context,
      builder: (_) => const BookingHelpDialog(),
    );
  }

  void _openUserGuide(BuildContext context) {
    Navigator.of(context).pop();
    final router = GoRouter.maybeOf(context);
    if (router != null) {
      context.push(ServiceGuideScreen.routeName);
      return;
    }
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => const ServiceGuideScreen()));
  }

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeUtils.isDark(context);
    final primaryText = isDark
        ? AppColors.darkTextPrimary
        : AppColors.lightTextPrimary;
    final secondaryText = isDark
        ? AppColors.darkTextSecondary
        : AppColors.lightTextSecondary;

    return Dialog(
      backgroundColor: isDark ? AppColors.darkCard : AppColors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22.r)),
      insetPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
      child: Padding(
        padding: EdgeInsets.all(18.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                CustomIconContainer(
                  size: 42.w,
                  borderRadius: 12.r,
                  backgroundColor: AppColors.skyBlueSoft,
                  icon: Icons.support_agent_rounded,
                  iconColor: AppColors.navy,
                  iconSize: 22.sp,
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        translate('help_dialog_title'),
                        style: AppStyles.textstyle16.copyWith(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w700,
                          color: primaryText,
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        translate('help_dialog_subtitle'),
                        style: AppStyles.textstyle12.copyWith(
                          fontSize: 11.5.sp,
                          color: secondaryText,
                        ),
                      ),
                    ],
                  ),
                ),
                CustomIconContainer(
                  isCircle: true,
                  size: 32.w,
                  backgroundColor: isDark
                      ? AppColors.darkInputFill
                      : AppColors.surfaceMuted,
                  icon: Icons.close_rounded,
                  iconColor: secondaryText,
                  iconSize: 18.sp,
                  onTap: () => Navigator.of(context).pop(),
                ),
              ],
            ),
            SizedBox(height: 14.h),
            CustomInfoBanner(
              messageKey: 'help_dialog_info',
              backgroundColor: isDark
                  ? AppColors.darkInputFill
                  : AppColors.surfaceMuted,
            ),
            SizedBox(height: 14.h),
            _HelpActionTile(
              icon: Icons.call_rounded,
              iconBg: AppColors.statusOpenGreen.withValues(alpha: 0.14),
              iconColor: AppColors.statusOpenGreen,
              titleKey: 'help_call_center_title',
              subtitleKey: 'help_call_center_sub',
              onTap: () {
                Navigator.of(context).pop();
                UrlLauncherService.launchCall('19623');
              },
            ),
            SizedBox(height: 10.h),
            _HelpActionTile(
              icon: Icons.menu_book_outlined,
              iconBg: AppColors.skyBlueSoft,
              iconColor: AppColors.skyBlue,
              titleKey: 'help_user_guide_title',
              subtitleKey: 'help_user_guide_sub',
              onTap: () => _openUserGuide(context),
            ),
            SizedBox(height: 10.h),
            _HelpActionTile(
              icon: Icons.language_rounded,
              iconBg: isDark ? AppColors.darkInputFill : AppColors.surfaceMuted,
              iconColor: primaryText,
              titleKey: 'help_website_title',
              subtitleKey: 'help_website_sub',
              onTap: () {
                Navigator.of(context).pop();
                UrlLauncherService.launchExternalUrl('https://www.nbe.com.eg');
              },
            ),
            SizedBox(height: 16.h),
            CustomButton(
              text: 'res_close',
              height: 46.h,
              borderRadius: 12.r,
              backgroundColor: AppColors.navy,
              textColor: AppColors.white,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        ),
      ),
    );
  }
}

class _HelpActionTile extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String titleKey;
  final String subtitleKey;
  final VoidCallback onTap;

  const _HelpActionTile({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.titleKey,
    required this.subtitleKey,
    required this.onTap,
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

    return CustomSectionCard(
      onTap: onTap,
      borderRadius: 14.r,
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 11.h),
      boxShadow: const [],
      child: Row(
        children: [
          CustomIconContainer(
            size: 38.w,
            borderRadius: 10.r,
            backgroundColor: iconBg,
            icon: icon,
            iconColor: iconColor,
            iconSize: 19.sp,
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  translate(titleKey),
                  style: AppStyles.textstyle14Bold.copyWith(
                    fontSize: 13.sp,
                    color: primaryText,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  translate(subtitleKey),
                  style: AppStyles.textstyle10.copyWith(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w400,
                    color: secondaryText,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 6.w),
          Icon(
            Icons.chevron_right_rounded,
            size: 18.sp,
            color: secondaryText,
          ),
        ],
      ),
    );
  }
}
