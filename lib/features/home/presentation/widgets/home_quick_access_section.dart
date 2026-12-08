import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/core/widgets/custom_icon_container.dart';
import 'package:banky/core/widgets/custom_section_card.dart';
import 'package:banky/core/widgets/custom_status_badge.dart';
import 'package:banky/features/reservation/presentation/screens/branch_selection_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

/// Quick access grid featuring the nearest branch card and available services card.
class HomeQuickAccessSection extends StatelessWidget {
  const HomeQuickAccessSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeUtils.isDark(context);
    final primaryText = isDark
        ? AppColors.darkTextPrimary
        : AppColors.lightTextPrimary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          translate('home_quick_access'),
          style: AppStyles.textstyle16.copyWith(
            fontSize: 15.sp,
            fontWeight: FontWeight.w700,
            color: primaryText,
          ),
        ),
        SizedBox(height: 12.h),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Expanded(child: _NearestBranchCard()),
              SizedBox(width: 12.w),
              const Expanded(child: _AvailableServicesCard()),
            ],
          ),
        ),
      ],
    );
  }
}

class _NearestBranchCard extends StatelessWidget {
  const _NearestBranchCard();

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
      borderRadius: 18.r,
      padding: EdgeInsets.all(14.w),
      onTap: () {
        final router = GoRouter.maybeOf(context);
        if (router != null) {
          context.push(BranchSelectionScreen.routeName);
          return;
        }
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const BranchSelectionScreen()),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomIconContainer(
                size: 38.w,
                borderRadius: 10.r,
                backgroundColor: AppColors.skyBlueSoft,
                icon: Icons.near_me_outlined,
                iconColor: AppColors.skyBlue,
                iconSize: 19.sp,
              ),
              const Spacer(),
              const CustomStatusBadge(text: 'home_nearest_branch_distance'),
            ],
          ),
          SizedBox(height: 16.h),
          Text(
            translate('home_nearest_branch'),
            style: AppStyles.textstyle14Bold.copyWith(
              fontSize: 14.sp,
              color: primaryText,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            translate('home_nearest_branch_name'),
            style: AppStyles.textstyle12.copyWith(
              fontSize: 11.5.sp,
              fontWeight: FontWeight.w400,
              color: secondaryText,
            ),
          ),
          const Spacer(),
          SizedBox(height: 12.h),
          Row(
            children: [
              Container(
                width: 6.w,
                height: 6.w,
                decoration: const BoxDecoration(
                  color: AppColors.statusOpenGreen,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 6.w),
              Expanded(
                child: Text(
                  translate('home_nearest_branch_status'),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppStyles.textstyle12.copyWith(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.skyBlue,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AvailableServicesCard extends StatelessWidget {
  const _AvailableServicesCard();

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
      borderRadius: 18.r,
      padding: EdgeInsets.all(14.w),
      onTap: () {
        final router = GoRouter.maybeOf(context);
        if (router != null) {
          context.push(BranchSelectionScreen.routeName);
          return;
        }
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const BranchSelectionScreen()),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomIconContainer(
                size: 38.w,
                borderRadius: 10.r,
                backgroundColor: isDark
                    ? AppColors.darkInputFill
                    : AppColors.surfaceMuted,
                icon: Icons.category_outlined,
                iconColor: primaryText,
                iconSize: 19.sp,
              ),
              const Spacer(),
              Icon(
                Icons.chevron_right_rounded,
                size: 20.sp,
                color: primaryText,
              ),
            ],
          ),
          SizedBox(height: 16.h),
          Text(
            translate('home_available_services'),
            style: AppStyles.textstyle14Bold.copyWith(
              fontSize: 14.sp,
              color: primaryText,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            translate('home_available_services_subtitle'),
            style: AppStyles.textstyle12.copyWith(
              fontSize: 11.5.sp,
              fontWeight: FontWeight.w400,
              color: secondaryText,
            ),
          ),
          const Spacer(),
          SizedBox(height: 12.h),
          Text(
            translate('home_available_services_count'),
            style: AppStyles.textstyle12.copyWith(
              fontSize: 11.sp,
              fontWeight: FontWeight.w500,
              color: secondaryText,
            ),
          ),
        ],
      ),
    );
  }
}
