part of 'booking_success_cubit.dart';

sealed class BookingSuccessState extends Equatable {
  const BookingSuccessState();

  @override
  List<Object?> get props => [];
}

class BookingSuccessInitial extends BookingSuccessState {
  const BookingSuccessInitial();
}

class BookingSuccessCancelling extends BookingSuccessState {
  const BookingSuccessCancelling();
}

class BookingSuccessCancelled extends BookingSuccessState {
  final BookingModel booking;

  const BookingSuccessCancelled({required this.booking});

  @override
  List<Object?> get props => [booking];
}

class BookingSuccessCancelFailure extends BookingSuccessState {
  final String message;

  const BookingSuccessCancelFailure({required this.message});

  @override
  List<Object?> get props => [message];
}
