import 'package:banky/features/reservation/data/datasources/reservation_mock_data.dart';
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
    this.digitalCode = 'NBE-8942-CAI',
    this.referenceNumber = 'NBE-84920',
  });

  factory ReservationDraft.initial({String? preselectedServiceId}) {
    final defaultBranch = ReservationMockData.branches.first;
    final defaultService = preselectedServiceId == null
        ? ReservationMockData.services.first
        : ReservationMockData.services.firstWhere(
            (item) => item.id == preselectedServiceId,
            orElse: () => ReservationMockData.services.first,
          );
    final defaultDate = ReservationMockData.dates[1];
    final defaultSlot = ReservationMockData.morningSlots[1];

    return ReservationDraft(
      selectedRegionId: defaultBranch.regionId,
      branch: defaultBranch,
      service: defaultService,
      date: defaultDate,
      timeSlot: defaultSlot,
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
