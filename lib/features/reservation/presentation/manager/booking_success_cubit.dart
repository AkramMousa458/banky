import 'package:banky/core/error/failure.dart';
import 'package:banky/features/reservation/data/models/booking_model.dart';
import 'package:banky/features/reservation/data/repo/reservation_repository.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'booking_success_state.dart';

class BookingSuccessCubit extends Cubit<BookingSuccessState> {
  final ReservationRepository reservationRepository;

  BookingSuccessCubit({required this.reservationRepository})
    : super(const BookingSuccessInitial());

  Future<void> cancelBooking({required String reference}) async {
    final trimmedReference = reference.trim();
    if (trimmedReference.isEmpty) {
      if (!isClosed) {
        emit(const BookingSuccessCancelFailure(message: 'Booking not found'));
      }
      return;
    }
    if (!isClosed) emit(const BookingSuccessCancelling());
    try {
      final booking = await reservationRepository.cancelBooking(
        trimmedReference,
      );
      if (!isClosed) emit(BookingSuccessCancelled(booking: booking));
    } on ServerFailure catch (failure) {
      if (!isClosed) {
        emit(BookingSuccessCancelFailure(message: failure.message));
      }
    }
  }
}
