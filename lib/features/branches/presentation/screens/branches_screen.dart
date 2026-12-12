import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/service_locator.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/core/widgets/booking_app_bar.dart';
import 'package:banky/core/widgets/custom_button.dart';
import 'package:banky/core/widgets/custom_section_card.dart';
import 'package:banky/features/branches/data/models/branch_directory_item.dart';
import 'package:banky/features/branches/presentation/widgets/branch_directory_card.dart';
import 'package:banky/features/reservation/data/models/reservation_draft.dart';
import 'package:banky/features/reservation/presentation/manager/branch_selection_cubit.dart';
import 'package:banky/features/reservation/presentation/screens/service_selection_screen.dart';
import 'package:banky/features/reservation/presentation/widgets/branch_selection/branch_search_field.dart';
import 'package:banky/features/reservation/presentation/widgets/branch_selection/region_filter_chips_bar.dart';
import 'package:banky/features/reservation/presentation/widgets/reservation_header_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

/// Branches tab screen displaying NBE branches filtered by region and search query.
class BranchesScreen extends StatefulWidget {
  const BranchesScreen({super.key});

  @override
  State<BranchesScreen> createState() => _BranchesScreenState();
}

class _BranchesScreenState extends State<BranchesScreen> {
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

  void _bookAtBranch(BranchDirectoryItem item) {
    final draft = ReservationDraft.initial().copyWith(
      selectedRegionId: item.branch.regionId,
      branch: item.branch,
    );
    final router = GoRouter.maybeOf(context);
    if (router != null) {
      context.push(ServiceSelectionScreen.routeName, extra: draft);
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => ServiceSelectionScreen(draft: draft)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeUtils.isDark(context);
    final secondaryText = isDark
        ? AppColors.darkTextSecondary
        : AppColors.lightTextSecondary;

    return BlocProvider(
      create: (_) => locator<BranchSelectionCubit>()..loadInitial(),
      child: Scaffold(
        backgroundColor: isDark
            ? AppColors.darkScaffold
            : AppColors.lightScaffold,
        appBar: const BookingAppBar(
          titleKey: 'branches_app_bar_title',
          subtitleKey: 'branches_app_bar_subtitle',
        ),
        body: BlocBuilder<BranchSelectionCubit, BranchSelectionState>(
          builder: (context, state) {
            if (state is BranchSelectionLoading ||
                state is BranchSelectionInitial) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is BranchSelectionFailure) {
              return Center(
                child: Padding(
                  padding: EdgeInsets.all(24.w),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        state.message.isEmpty
                            ? translate('res_load_failed')
                            : state.message,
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
                        onPressed: () =>
                            context.read<BranchSelectionCubit>().loadInitial(),
                      ),
                    ],
                  ),
                ),
              );
            }
            if (state is! BranchSelectionSuccess) {
              return const SizedBox.shrink();
            }
            final items = state.branches
                .map((branch) => BranchDirectoryItem(branch: branch))
                .toList(growable: false);
            return SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const ReservationHeaderTitle(
                    titleKey: 'branches_header_title',
                    subtitleKey: 'branches_header_subtitle',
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
                  SizedBox(height: 12.h),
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
                  SizedBox(height: 12.h),
                  Text(
                    '${items.length} ${translate('branches_count_suffix')}',
                    style: AppStyles.textstyle12.copyWith(
                      fontSize: 11.5.sp,
                      fontWeight: FontWeight.w600,
                      color: secondaryText,
                    ),
                  ),
                  SizedBox(height: 12.h),
                  if (state.isRefreshingBranches)
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 28.h),
                      child: const Center(child: CircularProgressIndicator()),
                    )
                  else if (items.isEmpty)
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
                            color: secondaryText,
                          ),
                          SizedBox(height: 10.h),
                          Text(
                            translate('res_branch_empty'),
                            textAlign: TextAlign.center,
                            style: AppStyles.textstyle14.copyWith(
                              color: secondaryText,
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    for (int i = 0; i < items.length; i++) ...[
                      BranchDirectoryCard(
                        item: items[i],
                        onBookPressed: () => _bookAtBranch(items[i]),
                      ),
                      if (i != items.length - 1) SizedBox(height: 12.h),
                    ],
                  SizedBox(height: 16.h),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
