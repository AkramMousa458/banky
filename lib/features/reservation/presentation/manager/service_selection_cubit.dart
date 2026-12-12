import 'package:banky/core/error/failure.dart';
import 'package:banky/features/reservation/data/models/booking_service_model.dart';
import 'package:banky/features/reservation/data/repo/reservation_repository.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'service_selection_state.dart';

class ServiceSelectionCubit extends Cubit<ServiceSelectionState> {
  final ReservationRepository reservationRepository;

  ServiceSelectionCubit({required this.reservationRepository})
    : super(const ServiceSelectionInitial());

  Future<void> loadServices({String? preferredServiceId}) async {
    if (!isClosed) emit(const ServiceSelectionLoading());
    try {
      final services = await reservationRepository.fetchServices();
      if (services.isEmpty) {
        if (!isClosed) {
          emit(const ServiceSelectionFailure(message: 'No services available'));
        }
        return;
      }
      final selectedService = _resolveSelectedService(
        services: services,
        preferredServiceId: preferredServiceId,
      );
      if (!isClosed) {
        emit(
          ServiceSelectionSuccess(
            services: services,
            selectedService: selectedService,
          ),
        );
      }
    } on ServerFailure catch (failure) {
      if (!isClosed) emit(ServiceSelectionFailure(message: failure.message));
    }
  }

  void selectService(BookingServiceModel service) {
    final current = state;
    if (current is! ServiceSelectionSuccess) return;
    if (!isClosed) emit(current.copyWith(selectedService: service));
  }

  BookingServiceModel _resolveSelectedService({
    required List<BookingServiceModel> services,
    String? preferredServiceId,
  }) {
    if (preferredServiceId != null && preferredServiceId.isNotEmpty) {
      for (final service in services) {
        if (service.id == preferredServiceId) return service;
      }
    }
    return services.first;
  }
}
