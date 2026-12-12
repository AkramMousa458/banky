import 'package:banky/features/reservation/data/models/appointment_slot_model.dart';
import 'package:banky/features/reservation/data/models/booking_service_model.dart';
import 'package:banky/features/reservation/data/models/branch_model.dart';

/// Immutable UI draft holding user selections across steps 1-4, review, and success screens.
class ReservationDraft {
  final String selectedRegionId;
  final BranchModel branch;
  final BookingServiceModel service;
  final AppointmentDateModel date;
  final TimeSlotModel timeSlot;
  final String customerName;
  final String phoneNumber;
  final String nationalId;
  final bool sendSmsNotification;
  final String digitalCode;
  final String referenceNumber;

  const ReservationDraft({
    required this.selectedRegionId,
    required this.branch,
    required this.service,
    required this.date,
    required this.timeSlot,
    this.customerName = '',
    this.phoneNumber = '',
    this.nationalId = '',
    this.sendSmsNotification = true,
    this.digitalCode = '',
    this.referenceNumber = '',
  });

  factory ReservationDraft.initial({String? preselectedServiceId}) {
    final service = preselectedServiceId == null
        ? BookingServiceModel.placeholder()
        : BookingServiceModel.placeholder().copyWithId(preselectedServiceId);
    return ReservationDraft(
      selectedRegionId: '',
      branch: BranchModel.placeholder(),
      service: service,
      date: AppointmentDateModel.placeholder(),
      timeSlot: TimeSlotModel.placeholder(),
    );
  }

  ReservationDraft copyWith({
    String? selectedRegionId,
    BranchModel? branch,
    BookingServiceModel? service,
    AppointmentDateModel? date,
    TimeSlotModel? timeSlot,
    String? customerName,
    String? phoneNumber,
    String? nationalId,
    bool? sendSmsNotification,
    String? digitalCode,
    String? referenceNumber,
  }) {
    return ReservationDraft(
      selectedRegionId: selectedRegionId ?? this.selectedRegionId,
      branch: branch ?? this.branch,
      service: service ?? this.service,
      date: date ?? this.date,
      timeSlot: timeSlot ?? this.timeSlot,
      customerName: customerName ?? this.customerName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      nationalId: nationalId ?? this.nationalId,
      sendSmsNotification: sendSmsNotification ?? this.sendSmsNotification,
      digitalCode: digitalCode ?? this.digitalCode,
      referenceNumber: referenceNumber ?? this.referenceNumber,
    );
  }
}

extension on BookingServiceModel {
  BookingServiceModel copyWithId(String id) {
    return BookingServiceModel(
      id: id,
      nameAr: nameAr,
      nameEn: nameEn,
      descriptionAr: descriptionAr,
      averageMinutes: averageMinutes,
      isVip: isVip,
      icon: icon,
    );
  }
}
