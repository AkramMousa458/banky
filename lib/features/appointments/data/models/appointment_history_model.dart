/// Status of a branch appointment in the user's history.
enum AppointmentStatus { upcoming, completed, cancelled }

/// UI model representing a past or upcoming branch appointment record.
class AppointmentHistoryModel {
  final String id;
  final String referenceCode;
  final String branchId;
  final String branchName;
  final String branchAddress;
  final String serviceId;
  final String serviceTitle;
  final String dateLabel;
  final String timeLabel;
  final AppointmentStatus status;
  final bool isVip;
  final String fullName;
  final String phone;
  final String date;

  const AppointmentHistoryModel({
    required this.id,
    required this.referenceCode,
    required this.branchId,
    required this.branchName,
    required this.branchAddress,
    required this.serviceId,
    required this.serviceTitle,
    required this.dateLabel,
    required this.timeLabel,
    required this.status,
    this.isVip = false,
    this.fullName = '',
    this.phone = '',
    this.date = '',
  });
}
