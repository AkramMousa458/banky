import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/service_locator.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/core/widgets/booking_app_bar.dart';
import 'package:banky/core/widgets/custom_button.dart';
import 'package:banky/core/widgets/custom_info_banner.dart';
import 'package:banky/core/widgets/custom_section_card.dart';
import 'package:banky/core/widgets/custom_step_progress_header.dart';
import 'package:banky/features/reservation/data/models/reservation_draft.dart';
import 'package:banky/features/reservation/presentation/manager/branch_selection_cubit.dart';
import 'package:banky/features/reservation/presentation/screens/service_selection_screen.dart';
import 'package:banky/features/reservation/presentation/widgets/branch_selection/branch_search_field.dart';
import 'package:banky/features/reservation/presentation/widgets/branch_selection/region_filter_chips_bar.dart';
import 'package:banky/features/reservation/presentation/widgets/branch_selection/selectable_branch_card.dart';
import 'package:banky/features/reservation/presentation/widgets/reservation_footer_container.dart';
import 'package:banky/features/reservation/presentation/widgets/reservation_header_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

/// Step 1 of 4: Branch Selection screen with governorate filter chips and live search.
class BranchSelectionScreen extends StatefulWidget {
  final ReservationDraft? initialDraft;
  final bool showBackButton;

  const BranchSelectionScreen({
    super.key,
    this.initialDraft,
    this.showBackButton = true,
  });

  static const String routeName = '/reservation-branch';

  @override
  State<BranchSelectionScreen> createState() => _BranchSelectionScreenState();
}

class _BranchSelectionScreenState extends State<BranchSelectionScreen> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onContinue(BranchSelectionSuccess state) {
    final selectedBranch = state.selectedBranch;
    if (selectedBranch == null) return;
    final updatedDraft = (widget.initialDraft ?? ReservationDraft.initial())
        .copyWith(
          selectedRegionId: state.selectedRegionId,
          branch: selectedBranch,
        );
    final router = GoRouter.maybeOf(context);
    if (router != null) {
      context.push(ServiceSelectionScreen.routeName, extra: updatedDraft);
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ServiceSelectionScreen(draft: updatedDraft),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeUtils.isDark(context);
    final draft = widget.initialDraft;

    return BlocProvider(
      create: (_) => locator<BranchSelectionCubit>()
        ..loadInitial(
          preferredRegionId: draft?.selectedRegionId.isNotEmpty == true
              ? draft!.selectedRegionId
              : null,
          preferredBranchId: draft?.branch.id.isNotEmpty == true
              ? draft!.branch.id
              : null,
        ),
      child: Scaffold(
        backgroundColor: isDark
            ? AppColors.darkScaffold
            : AppColors.lightScaffold,
        appBar: BookingAppBar(
          showBackButton: widget.showBackButton,
          titleKey: 'res_app_bar_branch_title',
          subtitleKey: 'res_app_bar_subtitle',
        ),
        body: BlocBuilder<BranchSelectionCubit, BranchSelectionState>(
          builder: (context, state) {
            if (state is BranchSelectionLoading ||
                state is BranchSelectionInitial) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is BranchSelectionFailure) {
              return _ErrorView(
                message: state.message,
                onRetry: () => context.read<BranchSelectionCubit>().loadInitial(
                  preferredRegionId: draft?.selectedRegionId,
                  preferredBranchId: draft?.branch.id,
                ),
              );
            }
            if (state is! BranchSelectionSuccess) {
              return const SizedBox.shrink();
            }
            final branches = state.branches;
            return Column(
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
                        const CustomStepProgressHeader(
                          currentStep: 1,
                          stepLabelKey: 'res_step_1_of_4',
                          trailingLabelKey: 'res_step_1_trailing',
                          activeColor: AppColors.navy,
                        ),
                        SizedBox(height: 18.h),
                        const ReservationHeaderTitle(
                          titleKey: 'res_branch_headline',
                          subtitleKey: 'res_branch_subtitle',
                        ),
                        SizedBox(height: 16.h),
                        RegionFilterChipsBar(
                          regions: state.regions,
                          selectedRegionId: state.selectedRegionId,
                          onSelected: (regionId) {
                            _searchController.clear();
                            context.read<BranchSelectionCubit>().selectRegion(
                              regionId,
                            );
                          },
                        ),
                        SizedBox(height: 14.h),
                        BranchSearchField(
                          controller: _searchController,
                          onChanged: (value) => context
                              .read<BranchSelectionCubit>()
                              .updateSearchQuery(value),
                          onClear: () {
                            _searchController.clear();
                            context.read<BranchSelectionCubit>().clearSearch();
                          },
                        ),
                        SizedBox(height: 16.h),
                        if (state.isRefreshingBranches)
                          Padding(
                            padding: EdgeInsets.symmetric(vertical: 24.h),
                            child: const Center(
                              child: CircularProgressIndicator(),
                            ),
                          )
                        else if (branches.isEmpty)
                          CustomSectionCard(
                            padding: EdgeInsets.symmetric(
                              horizontal: 16.w,
                              vertical: 28.h,
                            ),
                            child: Column(
                              children: [
                                Icon(
                                  Icons.location_off_outlined,
                                  size: 32.sp,
                                  color: isDark
                                      ? AppColors.darkTextSecondary
                                      : AppColors.lightTextSecondary,
                                ),
                                SizedBox(height: 10.h),
                                Text(
                                  translate('res_branch_empty'),
                                  textAlign: TextAlign.center,
                                  style: AppStyles.textstyle14.copyWith(
                                    color: isDark
                                        ? AppColors.darkTextSecondary
                                        : AppColors.lightTextSecondary,
                                  ),
                                ),
                              ],
                            ),
                          )
                        else
                          for (int i = 0; i < branches.length; i++) ...[
                            SelectableBranchCard(
                              branch: branches[i],
                              isSelected:
                                  branches[i].id == state.selectedBranch?.id,
                              onTap: () => context
                                  .read<BranchSelectionCubit>()
                                  .selectBranch(branches[i]),
                            ),
                            if (i != branches.length - 1)
                              SizedBox(height: 12.h),
                          ],
                        if (state.failureMessage != null) ...[
                          SizedBox(height: 12.h),
                          Text(
                            state.failureMessage!,
                            style: AppStyles.textstyle12.copyWith(
                              color: AppColors.error500,
                            ),
                          ),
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
                        messageKey: 'res_branch_footer_note',
                        backgroundColor: AppColors.transparent,
                        borderColor: AppColors.transparent,
                        padding: EdgeInsets.symmetric(
                          horizontal: 4.w,
                          vertical: 2.h,
                        ),
                      ),
                      SizedBox(height: 10.h),
                      CustomButton(
                        text: 'res_continue',
                        height: 52.h,
                        borderRadius: 14.r,
                        backgroundColor: AppColors.navy,
                        textColor: AppColors.white,
                        trailingIcon: Icon(
                          Icons.arrow_forward_rounded,
                          size: 18.sp,
                          color: AppColors.white,
                        ),
                        onPressed: state.selectedBranch == null
                            ? null
                            : () => _onContinue(state),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorView({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              message.isEmpty ? translate('res_load_failed') : message,
              textAlign: TextAlign.center,
              style: AppStyles.textstyle14,
            ),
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
        ),
      ),
    );
  }
}
