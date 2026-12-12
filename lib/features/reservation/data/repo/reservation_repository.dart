import 'package:banky/core/error/failure.dart';
import 'package:banky/core/utils/local_storage.dart';
import 'package:banky/features/reservation/data/data_sources/reservation_remote_data_source.dart';
import 'package:banky/features/reservation/data/models/appointment_slot_model.dart';
import 'package:banky/features/reservation/data/models/booking_model.dart';
import 'package:banky/features/reservation/data/models/booking_service_model.dart';
import 'package:banky/features/reservation/data/models/branch_model.dart';
import 'package:dio/dio.dart';

abstract class ReservationRepository {
  Future<List<RegionFilterModel>> fetchRegions();
  Future<List<BranchModel>> fetchBranches({String? region, String? search});
  Future<BranchModel> fetchNearestBranch({
    required double lat,
    required double lng,
  });
  Future<List<BookingServiceModel>> fetchServices();
  Future<List<AppointmentDateModel>> fetchDates({
    required int branchId,
    required String serviceId,
  });
  Future<DaySlotsModel> fetchSlots({
    required int branchId,
    required String serviceId,
    required String date,
  });
  Future<BookingModel> createBooking(NewBookingRequest request);
  Future<List<BookingModel>> fetchBookings({
    required String phone,
    bool? upcoming,
  });
  Future<BookingModel> fetchBooking(String reference);
  Future<BookingModel> cancelBooking(String reference);
  String? getStoredCustomerPhone();
}

class ReservationRepositoryImpl implements ReservationRepository {
  final ReservationRemoteDataSource remoteDataSource;
  final LocalStorage localStorage;

  ReservationRepositoryImpl({
    required this.remoteDataSource,
    required this.localStorage,
  });

  @override
  Future<List<RegionFilterModel>> fetchRegions() {
    return _guard(remoteDataSource.fetchRegions);
  }

  @override
  Future<List<BranchModel>> fetchBranches({String? region, String? search}) {
    return _guard(
      () => remoteDataSource.fetchBranches(region: region, search: search),
    );
  }

  @override
  Future<BranchModel> fetchNearestBranch({
    required double lat,
    required double lng,
  }) {
    return _guard(
      () => remoteDataSource.fetchNearestBranch(lat: lat, lng: lng),
    );
  }

  @override
  Future<List<BookingServiceModel>> fetchServices() {
    return _guard(remoteDataSource.fetchServices);
  }

  @override
  Future<List<AppointmentDateModel>> fetchDates({
    required int branchId,
    required String serviceId,
  }) {
    return _guard(
      () => remoteDataSource.fetchDates(
        branchId: branchId,
        serviceId: serviceId,
      ),
    );
  }

  @override
  Future<DaySlotsModel> fetchSlots({
    required int branchId,
    required String serviceId,
    required String date,
  }) {
    return _guard(
      () => remoteDataSource.fetchSlots(
        branchId: branchId,
        serviceId: serviceId,
        date: date,
      ),
    );
  }

  @override
  Future<BookingModel> createBooking(NewBookingRequest request) async {
    final booking = await _guard(() => remoteDataSource.createBooking(request));
    await localStorage.saveCustomerPhone(booking.phone);
    return booking;
  }

  @override
  Future<List<BookingModel>> fetchBookings({
    required String phone,
    bool? upcoming,
  }) async {
    final bookings = await _guard(
      () => remoteDataSource.fetchBookings(phone: phone, upcoming: upcoming),
    );
    if (phone.trim().isNotEmpty) {
      await localStorage.saveCustomerPhone(phone.trim());
    }
    return bookings;
  }

  @override
  Future<BookingModel> fetchBooking(String reference) {
    return _guard(() => remoteDataSource.fetchBooking(reference));
  }

  @override
  Future<BookingModel> cancelBooking(String reference) {
    return _guard(() => remoteDataSource.cancelBooking(reference));
  }

  @override
  String? getStoredCustomerPhone() => localStorage.customerPhone;

  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on DioException catch (error) {
      throw ServerFailure.fromDioError(error);
    } catch (error) {
      if (error is ServerFailure) rethrow;
      throw ServerFailure(message: ApiErrorMessages.unexpectedError);
    }
  }
}
