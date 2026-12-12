part of 'booking_review_cubit.dart';

sealed class BookingReviewState extends Equatable {
  const BookingReviewState();

  @override
  List<Object?> get props => [];
}

class BookingReviewInitial extends BookingReviewState {
  const BookingReviewInitial();
}

class BookingReviewSubmitting extends BookingReviewState {
  const BookingReviewSubmitting();
}

class BookingReviewSuccess extends BookingReviewState {
  final BookingModel booking;

  const BookingReviewSuccess({required this.booking});

  @override
  List<Object?> get props => [booking];
}

class BookingReviewFailure extends BookingReviewState {
  final String message;

  const BookingReviewFailure({required this.message});

  @override
  List<Object?> get props => [message];
}
