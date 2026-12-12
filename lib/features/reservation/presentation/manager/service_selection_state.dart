part of 'service_selection_cubit.dart';

sealed class ServiceSelectionState extends Equatable {
  const ServiceSelectionState();

  @override
  List<Object?> get props => [];
}

class ServiceSelectionInitial extends ServiceSelectionState {
  const ServiceSelectionInitial();
}

class ServiceSelectionLoading extends ServiceSelectionState {
  const ServiceSelectionLoading();
}

class ServiceSelectionSuccess extends ServiceSelectionState {
  final List<BookingServiceModel> services;
  final BookingServiceModel selectedService;

  const ServiceSelectionSuccess({
    required this.services,
    required this.selectedService,
  });

  ServiceSelectionSuccess copyWith({
    List<BookingServiceModel>? services,
    BookingServiceModel? selectedService,
  }) {
    return ServiceSelectionSuccess(
      services: services ?? this.services,
      selectedService: selectedService ?? this.selectedService,
    );
  }

  @override
  List<Object?> get props => [services, selectedService];
}

class ServiceSelectionFailure extends ServiceSelectionState {
  final String message;

  const ServiceSelectionFailure({required this.message});

  @override
  List<Object?> get props => [message];
}
