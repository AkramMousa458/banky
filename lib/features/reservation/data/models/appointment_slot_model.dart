/// Time period classification for appointment slots.
enum TimePeriod { morning, afternoon }

/// Selectable date chip model for Step 3.
class AppointmentDateModel {
  final String id;
  final String dayNameKey;
  final String dayNumber;
  final String fullDateKey;
  final String monthYearKey;
  final bool isAvailable;

  const AppointmentDateModel({
    required this.id,
    required this.dayNameKey,
    required this.dayNumber,
    required this.fullDateKey,
    required this.monthYearKey,
    this.isAvailable = true,
  });
}

/// Selectable time slot pill model for Step 3.
class TimeSlotModel {
  final String id;
  final String timeKey;
  final TimePeriod period;
  final bool isAvailable;

  const TimeSlotModel({
    required this.id,
    required this.timeKey,
    required this.period,
    this.isAvailable = true,
  });

  String get periodShortKey => period == TimePeriod.morning
      ? 'res_morning_period_short'
      : 'res_afternoon_period_short';
}
