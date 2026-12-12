import 'package:banky/core/error/failure.dart';
import 'package:banky/features/reservation/data/models/booking_model.dart';
import 'package:banky/features/reservation/data/models/reservation_draft.dart';
import 'package:banky/features/reservation/data/repo/reservation_repository.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'booking_review_state.dart';

class BookingReviewCubit extends Cubit<BookingReviewState> {
  final ReservationRepository reservationRepository;

  BookingReviewCubit({required this.reservationRepository})
    : super(const BookingReviewInitial());

  Future<void> confirmBooking({
    required ReservationDraft draft,
    required bool sendSms,
  }) async {
    if (!isClosed) emit(const BookingReviewSubmitting());
    try {
      final booking = await reservationRepository.createBooking(
        NewBookingRequest(
          branchId: draft.branch.apiId,
          serviceId: draft.service.id,
          date: draft.date.id,
          time: draft.timeSlot.time,
          fullName: draft.customerName.trim(),
          phone: draft.phoneNumber.trim(),
          nationalId: draft.nationalId.trim(),
          sendSms: sendSms,
        ),
      );
      if (!isClosed) emit(BookingReviewSuccess(booking: booking));
    } on ServerFailure catch (failure) {
      if (!isClosed) emit(BookingReviewFailure(message: failure.message));
    }
  }
}
