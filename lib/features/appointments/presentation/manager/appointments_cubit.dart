import 'package:banky/core/error/failure.dart';
import 'package:banky/features/appointments/data/models/appointment_history_model.dart';
import 'package:banky/features/reservation/data/models/booking_model.dart';
import 'package:banky/features/reservation/data/repo/reservation_repository.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'appointments_state.dart';

class AppointmentsCubit extends Cubit<AppointmentsState> {
  final ReservationRepository reservationRepository;

  AppointmentsCubit({required this.reservationRepository})
    : super(const AppointmentsInitial());

  Future<void> loadAppointments({
    String? phoneOverride,
    bool? upcoming,
  }) async {
    if (!isClosed) emit(const AppointmentsLoading());
    final phone =
        phoneOverride?.trim().isNotEmpty == true
            ? phoneOverride!.trim()
            : reservationRepository.getStoredCustomerPhone();
    if (phone == null || phone.trim().isEmpty) {
      if (!isClosed) {
        emit(
          const AppointmentsSuccess(
            appointments: <AppointmentHistoryModel>[],
            phone: '',
          ),
        );
      }
      return;
    }
    try {
      final bookings = await reservationRepository.fetchBookings(
        phone: phone,
        upcoming: upcoming,
      );
      final appointments = bookings
          .map(_mapBookingToHistory)
          .toList(growable: false);
      if (!isClosed) {
        emit(AppointmentsSuccess(appointments: appointments, phone: phone));
      }
    } on ServerFailure catch (failure) {
      if (!isClosed) emit(AppointmentsFailure(message: failure.message));
    }
  }

  Future<BookingModel?> fetchBookingDetails(String reference) async {
    try {
      return await reservationRepository.fetchBooking(reference);
    } on ServerFailure {
      return null;
    }
  }

  AppointmentHistoryModel _mapBookingToHistory(BookingModel booking) {
    final status = booking.isCancelled
        ? AppointmentStatus.cancelled
        : (booking.isUpcoming
              ? AppointmentStatus.upcoming
              : AppointmentStatus.completed);
    return AppointmentHistoryModel(
      id: booking.reference,
      referenceCode: booking.reference,
      branchId: booking.branchId.toString(),
      branchName: booking.branch?.displayName ?? '',
      branchAddress: booking.branch?.displayAddress ?? '',
      serviceId: booking.serviceId,
      serviceTitle: booking.service?.displayName ?? booking.serviceId,
      dateLabel: booking.dateLabelAr ?? booking.date,
      timeLabel: booking.time,
      status: status,
      isVip: booking.service?.isVip ?? false,
      fullName: booking.fullName,
      phone: booking.phone,
      date: booking.date,
    );
  }
}
