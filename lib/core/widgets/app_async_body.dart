import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Shared loading / failure+retry / success shell for API-backed screens.
class AppAsyncBody extends StatelessWidget {
  final bool isLoading;
  final String? failureMessage;
  final VoidCallback? onRetry;
  final Widget child;

  const AppAsyncBody({
    super.key,
    required this.isLoading,
    required this.child,
    this.failureMessage,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (failureMessage != null) {
      return Center(
        child: Padding(
          padding: EdgeInsets.all(24.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                failureMessage!.isEmpty
                    ? translate('res_load_failed')
                    : failureMessage!,
                textAlign: TextAlign.center,
                style: AppStyles.textstyle14,
              ),
              if (onRetry != null) ...[
                SizedBox(height: 16.h),
                CustomButton(
                  text: 'retry',
                  height: 46.h,
                  borderRadius: 12.r,
                  backgroundColor: AppColors.navy,
                  textColor: AppColors.white,
                  onPressed: onRetry,
                ),
              ],
            ],
          ),
        ),
      );
    }
    return child;
  }
}
