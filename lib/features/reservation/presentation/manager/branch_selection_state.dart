part of 'branch_selection_cubit.dart';

sealed class BranchSelectionState extends Equatable {
  const BranchSelectionState();

  @override
  List<Object?> get props => [];
}

class BranchSelectionInitial extends BranchSelectionState {
  const BranchSelectionInitial();
}

class BranchSelectionLoading extends BranchSelectionState {
  const BranchSelectionLoading();
}

class BranchSelectionSuccess extends BranchSelectionState {
  final List<RegionFilterModel> regions;
  final List<BranchModel> branches;
  final String selectedRegionId;
  final BranchModel? selectedBranch;
  final String searchQuery;
  final bool isRefreshingBranches;
  final String? failureMessage;

  const BranchSelectionSuccess({
    required this.regions,
    required this.branches,
    required this.selectedRegionId,
    required this.selectedBranch,
    required this.searchQuery,
    this.isRefreshingBranches = false,
    this.failureMessage,
  });

  BranchSelectionSuccess copyWith({
    List<RegionFilterModel>? regions,
    List<BranchModel>? branches,
    String? selectedRegionId,
    BranchModel? selectedBranch,
    String? searchQuery,
    bool? isRefreshingBranches,
    String? failureMessage,
    bool clearSelectedBranch = false,
    bool clearFailureMessage = false,
  }) {
    return BranchSelectionSuccess(
      regions: regions ?? this.regions,
      branches: branches ?? this.branches,
      selectedRegionId: selectedRegionId ?? this.selectedRegionId,
      selectedBranch: clearSelectedBranch
          ? null
          : (selectedBranch ?? this.selectedBranch),
      searchQuery: searchQuery ?? this.searchQuery,
      isRefreshingBranches:
          isRefreshingBranches ?? this.isRefreshingBranches,
      failureMessage: clearFailureMessage
          ? null
          : (failureMessage ?? this.failureMessage),
    );
  }

  @override
  List<Object?> get props => [
    regions,
    branches,
    selectedRegionId,
    selectedBranch,
    searchQuery,
    isRefreshingBranches,
    failureMessage,
  ];
}

class BranchSelectionFailure extends BranchSelectionState {
  final String message;

  const BranchSelectionFailure({required this.message});

  @override
  List<Object?> get props => [message];
}
