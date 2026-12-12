import 'package:banky/core/error/failure.dart';
import 'package:banky/features/reservation/data/models/appointment_slot_model.dart';
import 'package:banky/features/reservation/data/repo/reservation_repository.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'appointment_selection_state.dart';

class AppointmentSelectionCubit extends Cubit<AppointmentSelectionState> {
  final ReservationRepository reservationRepository;

  AppointmentSelectionCubit({required this.reservationRepository})
    : super(const AppointmentSelectionInitial());

  Future<void> loadDates({
    required int branchId,
    required String serviceId,
    String? preferredDateId,
    String? preferredSlotId,
  }) async {
    if (!isClosed) emit(const AppointmentSelectionLoading());
    try {
      final dates = await reservationRepository.fetchDates(
        branchId: branchId,
        serviceId: serviceId,
      );
      final availableDates = dates
          .where((date) => date.isAvailable)
          .toList(growable: false);
      if (availableDates.isEmpty) {
        if (!isClosed) {
          emit(
            const AppointmentSelectionFailure(
              message: 'No available dates for this branch and service',
            ),
          );
        }
        return;
      }
      final selectedDate = _resolveSelectedDate(
        dates: availableDates,
        preferredDateId: preferredDateId,
      );
      if (!isClosed) {
        emit(
          AppointmentSelectionSuccess(
            dates: availableDates,
            selectedDate: selectedDate,
            morningSlots: const <TimeSlotModel>[],
            afternoonSlots: const <TimeSlotModel>[],
            selectedSlot: null,
            isLoadingSlots: true,
          ),
        );
      }
      await loadSlots(
        branchId: branchId,
        serviceId: serviceId,
        date: selectedDate.id,
        preferredSlotId: preferredSlotId,
      );
    } on ServerFailure catch (failure) {
      if (!isClosed) {
        emit(AppointmentSelectionFailure(message: failure.message));
      }
    }
  }

  Future<void> selectDate({
    required AppointmentDateModel date,
    required int branchId,
    required String serviceId,
  }) async {
    final current = state;
    if (current is! AppointmentSelectionSuccess) return;
    if (!isClosed) {
      emit(
        current.copyWith(
          selectedDate: date,
          clearSelectedSlot: true,
          morningSlots: const <TimeSlotModel>[],
          afternoonSlots: const <TimeSlotModel>[],
          isLoadingSlots: true,
          clearFailureMessage: true,
        ),
      );
    }
    await loadSlots(
      branchId: branchId,
      serviceId: serviceId,
      date: date.id,
    );
  }

  Future<void> loadSlots({
    required int branchId,
    required String serviceId,
    required String date,
    String? preferredSlotId,
  }) async {
    final current = state;
    if (current is! AppointmentSelectionSuccess) return;
    try {
      final slots = await reservationRepository.fetchSlots(
        branchId: branchId,
        serviceId: serviceId,
        date: date,
      );
      final selectedSlot = _resolveSelectedSlot(
        morning: slots.morning,
        afternoon: slots.afternoon,
        preferredSlotId: preferredSlotId,
      );
      final latest = state;
      if (latest is! AppointmentSelectionSuccess) return;
      if (!isClosed) {
        emit(
          latest.copyWith(
            morningSlots: slots.morning,
            afternoonSlots: slots.afternoon,
            selectedSlot: selectedSlot,
            isLoadingSlots: false,
            clearSelectedSlot: selectedSlot == null,
            clearFailureMessage: true,
          ),
        );
      }
    } on ServerFailure catch (failure) {
      final latest = state;
      if (latest is! AppointmentSelectionSuccess) {
        if (!isClosed) {
          emit(AppointmentSelectionFailure(message: failure.message));
        }
        return;
      }
      if (!isClosed) {
        emit(
          latest.copyWith(
            isLoadingSlots: false,
            failureMessage: failure.message,
          ),
        );
      }
    }
  }

  void selectSlot(TimeSlotModel slot) {
    final current = state;
    if (current is! AppointmentSelectionSuccess) return;
    if (!slot.isAvailable) return;
    if (!isClosed) {
      emit(current.copyWith(selectedSlot: slot, clearFailureMessage: true));
    }
  }

  AppointmentDateModel _resolveSelectedDate({
    required List<AppointmentDateModel> dates,
    String? preferredDateId,
  }) {
    if (preferredDateId != null && preferredDateId.isNotEmpty) {
      for (final date in dates) {
        if (date.id == preferredDateId) return date;
      }
    }
    return dates.first;
  }

  TimeSlotModel? _resolveSelectedSlot({
    required List<TimeSlotModel> morning,
    required List<TimeSlotModel> afternoon,
    String? preferredSlotId,
  }) {
    final allSlots = <TimeSlotModel>[...morning, ...afternoon];
    if (preferredSlotId != null && preferredSlotId.isNotEmpty) {
      for (final slot in allSlots) {
        if (slot.id == preferredSlotId && slot.isAvailable) return slot;
      }
    }
    for (final slot in allSlots) {
      if (slot.isAvailable) return slot;
    }
    return null;
  }
}
