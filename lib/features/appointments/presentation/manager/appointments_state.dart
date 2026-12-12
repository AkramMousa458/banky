part of 'appointments_cubit.dart';

sealed class AppointmentsState extends Equatable {
  const AppointmentsState();

  @override
  List<Object?> get props => [];
}

class AppointmentsInitial extends AppointmentsState {
  const AppointmentsInitial();
}

class AppointmentsLoading extends AppointmentsState {
  const AppointmentsLoading();
}

class AppointmentsSuccess extends AppointmentsState {
  final List<AppointmentHistoryModel> appointments;
  final String phone;

  const AppointmentsSuccess({
    required this.appointments,
    required this.phone,
  });

  @override
  List<Object?> get props => [appointments, phone];
}

class AppointmentsFailure extends AppointmentsState {
  final String message;

  const AppointmentsFailure({required this.message});

  @override
  List<Object?> get props => [message];
}
