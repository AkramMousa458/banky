import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/core/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Rounded search input built on [CustomTextField] to filter bank branches live.
class BranchSearchField extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback? onClear;

  const BranchSearchField({
    super.key,
    required this.controller,
    required this.onChanged,
    this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeUtils.isDark(context);
    final iconColor = isDark
        ? AppColors.darkTextSecondary
        : AppColors.lightTextSecondary;

    return CustomTextField(
      label: '',
      showLabel: false,
      hintText: translate('res_branch_search_hint'),
      controller: controller,
      onChanged: onChanged,
      borderRadius: 16.r,
      fillColor: isDark ? AppColors.darkCard : AppColors.white,
      focusedBorderColor: AppColors.skyBlue,
      prefixIcon: Icon(Icons.search_rounded, size: 20.sp, color: iconColor),
      suffixIcon: controller.text.isNotEmpty
          ? IconButton(
              onPressed: onClear,
              icon: Icon(Icons.close_rounded, size: 18.sp, color: iconColor),
            )
          : null,
    );
  }
}
