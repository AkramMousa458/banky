import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/core/widgets/booking_app_bar.dart';
import 'package:banky/core/widgets/custom_button.dart';
import 'package:banky/core/widgets/custom_info_banner.dart';
import 'package:banky/core/widgets/custom_section_card.dart';
import 'package:banky/core/widgets/custom_step_progress_header.dart';
import 'package:banky/features/reservation/data/datasources/reservation_mock_data.dart';
import 'package:banky/features/reservation/data/models/branch_model.dart';
import 'package:banky/features/reservation/data/models/reservation_draft.dart';
import 'package:banky/features/reservation/presentation/screens/service_selection_screen.dart';
import 'package:banky/features/reservation/presentation/widgets/branch_selection/branch_search_field.dart';
import 'package:banky/features/reservation/presentation/widgets/branch_selection/region_filter_chips_bar.dart';
import 'package:banky/features/reservation/presentation/widgets/branch_selection/selectable_branch_card.dart';
import 'package:banky/features/reservation/presentation/widgets/reservation_footer_container.dart';
import 'package:banky/features/reservation/presentation/widgets/reservation_header_title.dart';
import 'package:flutter/material.dart';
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
  late String _selectedRegionId;
  late BranchModel _selectedBranch;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    final draft = widget.initialDraft ?? ReservationDraft.initial();
    _searchController = TextEditingController();
    _selectedRegionId = draft.selectedRegionId;
    _selectedBranch = draft.branch;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<BranchModel> get _filteredBranches {
    final query = _searchQuery.trim().toLowerCase();
    return ReservationMockData.branches.where((branch) {
      if (query.isNotEmpty) {
        final name = translate(branch.nameKey).toLowerCase();
        final area = translate(branch.areaKey).toLowerCase();
        final addr = translate(branch.shortAddressKey).toLowerCase();
        return name.contains(query) ||
            area.contains(query) ||
            addr.contains(query);
      }
      return branch.regionId == _selectedRegionId;
    }).toList();
  }

  void _onRegionSelected(String regionId) {
    setState(() {
      _selectedRegionId = regionId;
      final regionBranches = ReservationMockData.branches
          .where((b) => b.regionId == regionId)
          .toList();
      if (regionBranches.isNotEmpty &&
          !regionBranches.any((b) => b.id == _selectedBranch.id)) {
        _selectedBranch = regionBranches.first;
      }
    });
  }

  void _onContinue() {
    final updatedDraft = (widget.initialDraft ?? ReservationDraft.initial())
        .copyWith(
          selectedRegionId: _selectedRegionId,
          branch: _selectedBranch,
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
    final branches = _filteredBranches;

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.darkScaffold
          : AppColors.lightScaffold,
      appBar: BookingAppBar(
        showBackButton: widget.showBackButton,
        titleKey: 'res_app_bar_branch_title',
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
                    regions: ReservationMockData.regions,
                    selectedRegionId: _selectedRegionId,
                    onSelected: _onRegionSelected,
                  ),
                  SizedBox(height: 14.h),
                  BranchSearchField(
                    controller: _searchController,
                    onChanged: (value) => setState(() => _searchQuery = value),
                    onClear: () {
                      _searchController.clear();
                      setState(() => _searchQuery = '');
                    },
                  ),
                  SizedBox(height: 16.h),
                  if (branches.isEmpty)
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
                        isSelected: branches[i].id == _selectedBranch.id,
                        onTap: () =>
                            setState(() => _selectedBranch = branches[i]),
                      ),
                      if (i != branches.length - 1) SizedBox(height: 12.h),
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
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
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
                  onPressed: _onContinue,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
