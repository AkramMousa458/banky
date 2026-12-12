import 'package:banky/core/services/api_service.dart';
import 'package:banky/core/utils/endpoint.dart';
import 'package:banky/features/reservation/data/models/appointment_slot_model.dart';
import 'package:banky/features/reservation/data/models/booking_model.dart';
import 'package:banky/features/reservation/data/models/booking_service_model.dart';
import 'package:banky/features/reservation/data/models/branch_model.dart';

abstract class ReservationRemoteDataSource {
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
}

class ReservationRemoteDataSourceImpl implements ReservationRemoteDataSource {
  final ApiService apiService;

  ReservationRemoteDataSourceImpl({required this.apiService});

  @override
  Future<List<RegionFilterModel>> fetchRegions() async {
    final response = await apiService.get(endPoint: Endpoint.regions);
    return _parseList(response, RegionFilterModel.fromJson);
  }

  @override
  Future<List<BranchModel>> fetchBranches({
    String? region,
    String? search,
  }) async {
    final queryParameters = <String, dynamic>{};
    if (region != null && region.isNotEmpty) {
      queryParameters['region'] = region;
    }
    if (search != null && search.trim().isNotEmpty) {
      queryParameters['search'] = search.trim();
    }
    final response = await apiService.get(
      endPoint: Endpoint.branches,
      queryParameters: queryParameters.isEmpty ? null : queryParameters,
    );
    return _parseList(response, BranchModel.fromJson);
  }

  @override
  Future<BranchModel> fetchNearestBranch({
    required double lat,
    required double lng,
  }) async {
    final response = await apiService.get(
      endPoint: Endpoint.nearestBranch,
      queryParameters: <String, dynamic>{'lat': lat, 'lng': lng},
    );
    return BranchModel.fromJson(_asMap(response));
  }

  @override
  Future<List<BookingServiceModel>> fetchServices() async {
    final response = await apiService.get(endPoint: Endpoint.services);
    return _parseList(response, BookingServiceModel.fromJson);
  }

  @override
  Future<List<AppointmentDateModel>> fetchDates({
    required int branchId,
    required String serviceId,
  }) async {
    final response = await apiService.get(
      endPoint: Endpoint.branchDates(branchId),
      queryParameters: <String, dynamic>{'serviceId': serviceId},
    );
    return _parseList(response, AppointmentDateModel.fromJson);
  }

  @override
  Future<DaySlotsModel> fetchSlots({
    required int branchId,
    required String serviceId,
    required String date,
  }) async {
    final response = await apiService.get(
      endPoint: Endpoint.branchSlots(branchId),
      queryParameters: <String, dynamic>{
        'serviceId': serviceId,
        'date': date,
      },
    );
    return DaySlotsModel.fromJson(_asMap(response));
  }

  @override
  Future<BookingModel> createBooking(NewBookingRequest request) async {
    final response = await apiService.post(
      endPoint: Endpoint.bookings,
      data: request.toJson(),
    );
    return BookingModel.fromJson(_asMap(response));
  }

  @override
  Future<List<BookingModel>> fetchBookings({
    required String phone,
    bool? upcoming,
  }) async {
    final queryParameters = <String, dynamic>{'phone': phone};
    if (upcoming != null) {
      queryParameters['upcoming'] = upcoming;
    }
    final response = await apiService.get(
      endPoint: Endpoint.bookings,
      queryParameters: queryParameters,
    );
    return _parseList(response, BookingModel.fromJson);
  }

  @override
  Future<BookingModel> fetchBooking(String reference) async {
    final response = await apiService.get(
      endPoint: Endpoint.bookingByReference(reference),
    );
    return BookingModel.fromJson(_asMap(response));
  }

  @override
  Future<BookingModel> cancelBooking(String reference) async {
    final response = await apiService.patch(
      endPoint: Endpoint.cancelBooking(reference),
      data: <String, dynamic>{},
    );
    return BookingModel.fromJson(_asMap(response));
  }

  List<T> _parseList<T>(
    dynamic response,
    T Function(Map<String, dynamic> json) mapper,
  ) {
    if (response is! List) return <T>[];
    return response
        .whereType<Map>()
        .map((item) => mapper(Map<String, dynamic>.from(item)))
        .toList();
  }

  Map<String, dynamic> _asMap(dynamic response) {
    if (response is Map<String, dynamic>) return response;
    if (response is Map) return Map<String, dynamic>.from(response);
    return <String, dynamic>{};
  }
}
