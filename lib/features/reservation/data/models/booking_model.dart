import 'package:banky/features/reservation/data/models/booking_service_model.dart';
import 'package:banky/features/reservation/data/models/branch_model.dart';

/// Request body for creating a booking.
class NewBookingRequest {
  final int branchId;
  final String serviceId;
  final String date;
  final String time;
  final String fullName;
  final String phone;
  final String nationalId;
  final bool sendSms;

  const NewBookingRequest({
    required this.branchId,
    required this.serviceId,
    required this.date,
    required this.time,
    required this.fullName,
    required this.phone,
    required this.nationalId,
    this.sendSms = true,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'branchId': branchId,
      'serviceId': serviceId,
      'date': date,
      'time': time,
      'fullName': fullName,
      'phone': phone,
      'nationalId': nationalId,
      'sendSms': sendSms,
    };
  }
}

/// Booking entity returned by the bookings API.
class BookingModel {
  final String reference;
  final int branchId;
  final String serviceId;
  final String date;
  final String time;
  final String fullName;
  final String phone;
  final String? nationalId;
  final bool sendSms;
  final String status;
  final String? createdAt;
  final String? updatedAt;
  final BranchModel? branch;
  final BookingServiceModel? service;
  final String? dateLabelAr;
  final bool isUpcoming;
  final String? qrCodeUrl;

  const BookingModel({
    required this.reference,
    required this.branchId,
    required this.serviceId,
    required this.date,
    required this.time,
    required this.fullName,
    required this.phone,
    this.nationalId,
    this.sendSms = true,
    required this.status,
    this.createdAt,
    this.updatedAt,
    this.branch,
    this.service,
    this.dateLabelAr,
    this.isUpcoming = false,
    this.qrCodeUrl,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    final branchJson = json['branch'];
    final serviceJson = json['service'];
    return BookingModel(
      reference: json['reference']?.toString() ?? '',
      branchId: json['branchId'] is num
          ? (json['branchId'] as num).toInt()
          : int.tryParse(json['branchId']?.toString() ?? '') ?? 0,
      serviceId: json['serviceId']?.toString() ?? '',
      date: json['date']?.toString() ?? '',
      time: json['time']?.toString() ?? '',
      fullName: json['fullName']?.toString() ?? '',
      phone: json['phone']?.toString() ?? '',
      nationalId: json['nationalId']?.toString(),
      sendSms: json['sendSms'] != false,
      status: json['status']?.toString() ?? 'confirmed',
      createdAt: json['createdAt']?.toString(),
      updatedAt: json['updatedAt']?.toString(),
      branch: branchJson is Map
          ? BranchModel.fromJson(Map<String, dynamic>.from(branchJson))
          : null,
      service: serviceJson is Map
          ? BookingServiceModel.fromJson(Map<String, dynamic>.from(serviceJson))
          : null,
      dateLabelAr: json['dateLabelAr']?.toString(),
      isUpcoming: json['isUpcoming'] == true,
      qrCodeUrl: json['qrCodeUrl']?.toString(),
    );
  }

  bool get isCancelled => status == 'cancelled';
}
