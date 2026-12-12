import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/core/widgets/custom_button.dart';
import 'package:banky/core/widgets/custom_icon_container.dart';
import 'package:banky/core/widgets/custom_section_card.dart';
import 'package:banky/core/widgets/custom_status_badge.dart';
import 'package:banky/features/reservation/data/models/reservation_draft.dart';
import 'package:banky/features/reservation/presentation/screens/branch_selection_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

/// Displays featured branch services with instant booking actions and VIP highlight.
class HomeFeaturedServicesSection extends StatelessWidget {
  const HomeFeaturedServicesSection({super.key});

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
      padding: EdgeInsets.all(16.w),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  translate('home_featured_services'),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppStyles.textstyle14Bold.copyWith(
                    fontSize: 14.5.sp,
                    color: primaryText,
                  ),
                ),
              ),
              SizedBox(width: 8.w),
              Text(
                translate('home_instant_booking'),
                style: AppStyles.textstyle12.copyWith(
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w500,
                  color: secondaryText,
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          const _FeaturedServiceTile(
            icon: Icons.account_balance_wallet_outlined,
            titleKey: 'home_service_open_account',
            subtitleKey: 'home_service_open_account_sub',
            serviceId: 'customer-service',
          ),
          SizedBox(height: 14.h),
          const _FeaturedServiceTile(
            icon: Icons.payments_outlined,
            titleKey: 'home_service_cash_ops',
            subtitleKey: 'home_service_cash_ops_sub',
            serviceId: 'teller',
          ),
          SizedBox(height: 14.h),
          const _FeaturedServiceTile(
            icon: Icons.star_border_rounded,
            titleKey: 'home_service_vip',
            subtitleKey: 'home_service_vip_sub',
            serviceId: 'platinum',
            isVip: true,
          ),
        ],
      ),
    );
  }
}

class _FeaturedServiceTile extends StatelessWidget {
  final IconData icon;
  final String titleKey;
  final String subtitleKey;
  final String serviceId;
  final bool isVip;

  const _FeaturedServiceTile({
    required this.icon,
    required this.titleKey,
    required this.subtitleKey,
    required this.serviceId,
    this.isVip = false,
  });

  void _openBooking(BuildContext context) {
    final draft = ReservationDraft.initial(preselectedServiceId: serviceId);
    final router = GoRouter.maybeOf(context);
    if (router != null) {
      context.push(BranchSelectionScreen.routeName, extra: draft);
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BranchSelectionScreen(initialDraft: draft),
      ),
    );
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

    final content = Row(
      children: [
        Expanded(
          child: Material(
            color: AppColors.transparent,
            child: InkWell(
              onTap: () => _openBooking(context),
              borderRadius: BorderRadius.circular(12.r),
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 2.h),
                child: Row(
                  children: [
                    CustomIconContainer(
                      size: 44.w,
                      isCircle: isVip,
                      borderRadius: 12.r,
                      backgroundColor: isVip
                          ? AppColors.vipIconBackground
                          : (isDark
                                ? AppColors.darkInputFill
                                : AppColors.surfaceMuted),
                      icon: icon,
                      iconColor: isVip ? AppColors.navy : primaryText,
                      iconSize: 21.sp,
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Wrap(
                            crossAxisAlignment: WrapCrossAlignment.center,
                            spacing: 6.w,
                            runSpacing: 4.h,
                            children: [
                              Text(
                                translate(titleKey),
                                style: AppStyles.textstyle14Bold.copyWith(
                                  fontSize: 13.sp,
                                  color: isVip && !isDark
                                      ? AppColors.navy
                                      : primaryText,
                                ),
                              ),
                              if (isVip)
                                CustomStatusBadge(
                                  text: 'home_vip_badge',
                                  backgroundColor:
                                      AppColors.vipBadgeBackground,
                                  textColor: AppColors.vipText,
                                  borderRadius: 6.r,
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 6.w,
                                    vertical: 2.h,
                                  ),
                                  textStyle: AppStyles.textstyle10.copyWith(
                                    fontSize: 9.5.sp,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.vipText,
                                  ),
                                ),
                            ],
                          ),
                          SizedBox(height: 3.h),
                          Text(
                            translate(subtitleKey),
                            style: AppStyles.textstyle12.copyWith(
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w400,
                              color: secondaryText,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        SizedBox(width: 8.w),
        CustomButton(
          text: 'home_book_action',
          width: 58.w,
          height: 34.h,
          borderRadius: 10.r,
          backgroundColor: isVip
              ? AppColors.navy
              : (isDark ? AppColors.darkInputFill : AppColors.buttonMuted),
          textColor: isVip ? AppColors.white : primaryText,
          textStyle: AppStyles.textstyle12.copyWith(
            fontSize: 12.sp,
            fontWeight: FontWeight.w700,
            color: isVip ? AppColors.white : primaryText,
          ),
          onPressed: () => _openBooking(context),
        ),
      ],
    );

    if (!isVip) return content;

    return Container(
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        color: isDark
            ? AppColors.vipText.withValues(alpha: 0.16)
            : AppColors.vipBackground,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: isDark
              ? AppColors.vipBorder.withValues(alpha: 0.35)
              : AppColors.vipBorder,
        ),
      ),
      child: content,
    );
  }
}
