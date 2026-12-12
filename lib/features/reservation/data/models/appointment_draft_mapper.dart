import 'package:banky/features/appointments/data/models/appointment_history_model.dart';
import 'package:banky/features/reservation/data/models/appointment_slot_model.dart';
import 'package:banky/features/reservation/data/models/booking_model.dart';
import 'package:banky/features/reservation/data/models/booking_service_model.dart';
import 'package:banky/features/reservation/data/models/branch_model.dart';
import 'package:banky/features/reservation/data/models/reservation_draft.dart';

/// Maps appointment history (+ optional booking details) into a [ReservationDraft].
abstract class AppointmentDraftMapper {
  static ReservationDraft fromHistory({
    required AppointmentHistoryModel appointment,
    BookingModel? booking,
  }) {
    return ReservationDraft(
      selectedRegionId: booking?.branch?.regionId ?? '',
      branch:
          booking?.branch ??
          BranchModel.placeholder().copyWith(
            id: appointment.branchId,
            nameAr: appointment.branchName,
            nameEn: appointment.branchName,
            addressAr: appointment.branchAddress,
          ),
      service:
          booking?.service ??
          BookingServiceModel(
            id: appointment.serviceId,
            nameAr: appointment.serviceTitle,
            nameEn: appointment.serviceTitle,
            descriptionAr: '',
            averageMinutes: 0,
            isVip: appointment.isVip,
          ),
      date: AppointmentDateModel.fromIsoDate(
        appointment.date.isNotEmpty ? appointment.date : appointment.dateLabel,
      ),
      timeSlot: TimeSlotModel(
        id: appointment.timeLabel,
        time: appointment.timeLabel,
        period: TimePeriod.morning,
      ),
      customerName: appointment.fullName,
      phoneNumber: appointment.phone,
      referenceNumber: appointment.referenceCode,
      digitalCode: appointment.referenceCode,
    );
  }
}
