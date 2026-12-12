import 'dart:async';

import 'package:banky/core/error/failure.dart';
import 'package:banky/features/reservation/data/models/branch_model.dart';
import 'package:banky/features/reservation/data/repo/reservation_repository.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'branch_selection_state.dart';

class BranchSelectionCubit extends Cubit<BranchSelectionState> {
  final ReservationRepository reservationRepository;
  Timer? _searchDebounce;

  BranchSelectionCubit({required this.reservationRepository})
    : super(const BranchSelectionInitial());

  Future<void> loadInitial({
    String? preferredRegionId,
    String? preferredBranchId,
  }) async {
    if (!isClosed) emit(const BranchSelectionLoading());
    try {
      final regions = await reservationRepository.fetchRegions();
      if (regions.isEmpty) {
        if (!isClosed) {
          emit(const BranchSelectionFailure(message: 'No regions available'));
        }
        return;
      }
      final selectedRegionId =
          preferredRegionId != null &&
              regions.any((region) => region.id == preferredRegionId)
          ? preferredRegionId
          : regions.first.id;
      final branches = await reservationRepository.fetchBranches(
        region: selectedRegionId,
      );
      final selectedBranch = _resolveSelectedBranch(
        branches: branches,
        preferredBranchId: preferredBranchId,
      );
      if (!isClosed) {
        emit(
          BranchSelectionSuccess(
            regions: regions,
            branches: branches,
            selectedRegionId: selectedRegionId,
            selectedBranch: selectedBranch,
            searchQuery: '',
          ),
        );
      }
    } on ServerFailure catch (failure) {
      if (!isClosed) emit(BranchSelectionFailure(message: failure.message));
    }
  }

  Future<void> selectRegion(String regionId) async {
    final current = state;
    if (current is! BranchSelectionSuccess) return;
    if (!isClosed) {
      emit(
        current.copyWith(
          selectedRegionId: regionId,
          searchQuery: '',
          isRefreshingBranches: true,
          clearFailureMessage: true,
        ),
      );
    }
    await _loadBranches(
      regionId: regionId,
      search: null,
      preferredBranchId: current.selectedBranch?.id,
    );
  }

  void updateSearchQuery(String query) {
    final current = state;
    if (current is! BranchSelectionSuccess) return;
    if (!isClosed) {
      emit(current.copyWith(searchQuery: query, clearFailureMessage: true));
    }
    _searchDebounce?.cancel();
    _searchDebounce = Timer(const Duration(milliseconds: 350), () {
      if (isClosed) return;
      final latest = state;
      if (latest is! BranchSelectionSuccess) return;
      _loadBranches(
        regionId: latest.selectedRegionId,
        search: query.trim().isEmpty ? null : query.trim(),
        preferredBranchId: latest.selectedBranch?.id,
      );
    });
  }

  void clearSearch() {
    updateSearchQuery('');
  }

  void selectBranch(BranchModel branch) {
    final current = state;
    if (current is! BranchSelectionSuccess) return;
    if (!isClosed) {
      emit(current.copyWith(selectedBranch: branch, clearFailureMessage: true));
    }
  }

  Future<void> _loadBranches({
    required String regionId,
    required String? search,
    String? preferredBranchId,
  }) async {
    final current = state;
    if (current is! BranchSelectionSuccess) return;
    try {
      final branches = await reservationRepository.fetchBranches(
        region: search == null || search.isEmpty ? regionId : null,
        search: search,
      );
      final selectedBranch = _resolveSelectedBranch(
        branches: branches,
        preferredBranchId: preferredBranchId,
      );
      final latest = state;
      if (latest is! BranchSelectionSuccess) return;
      if (!isClosed) {
        emit(
          latest.copyWith(
            branches: branches,
            selectedBranch: selectedBranch,
            isRefreshingBranches: false,
            clearSelectedBranch: selectedBranch == null,
            clearFailureMessage: true,
          ),
        );
      }
    } on ServerFailure catch (failure) {
      final latest = state;
      if (latest is! BranchSelectionSuccess) {
        if (!isClosed) {
          emit(BranchSelectionFailure(message: failure.message));
        }
        return;
      }
      if (!isClosed) {
        emit(
          latest.copyWith(
            isRefreshingBranches: false,
            failureMessage: failure.message,
          ),
        );
      }
    }
  }

  BranchModel? _resolveSelectedBranch({
    required List<BranchModel> branches,
    String? preferredBranchId,
  }) {
    if (branches.isEmpty) return null;
    if (preferredBranchId != null) {
      for (final branch in branches) {
        if (branch.id == preferredBranchId) return branch;
      }
    }
    return branches.first;
  }

  @override
  Future<void> close() {
    _searchDebounce?.cancel();
    return super.close();
  }
}
