import 'package:banky/core/language/app_translations.dart';

/// Time period classification for appointment slots.
enum TimePeriod { morning, afternoon }

/// Selectable date chip model for Step 3.
class AppointmentDateModel {
  final String id;
  final String dayNameAr;
  final String dayNameEn;
  final String dayNumber;
  final String monthYearLabel;
  final bool isWorkingDay;
  final bool isAvailable;
  final int freeSlots;

  const AppointmentDateModel({
    required this.id,
    required this.dayNameAr,
    required this.dayNameEn,
    required this.dayNumber,
    required this.monthYearLabel,
    this.isWorkingDay = true,
    this.isAvailable = true,
    this.freeSlots = 0,
  });

  factory AppointmentDateModel.fromJson(Map<String, dynamic> json) {
    final date = json['date']?.toString() ?? '';
    final day = json['day'];
    return AppointmentDateModel(
      id: date,
      dayNameAr: json['dayNameAr']?.toString() ?? '',
      dayNameEn: json['dayNameEn']?.toString() ?? '',
      dayNumber: day?.toString() ?? '',
      monthYearLabel: _buildMonthYearLabel(date),
      isWorkingDay: json['isWorkingDay'] != false,
      isAvailable: json['available'] == true,
      freeSlots: json['freeSlots'] is num
          ? (json['freeSlots'] as num).toInt()
          : 0,
    );
  }

  factory AppointmentDateModel.placeholder() {
    return const AppointmentDateModel(
      id: '',
      dayNameAr: '',
      dayNameEn: '',
      dayNumber: '',
      monthYearLabel: '',
      isAvailable: false,
    );
  }

  /// Builds display fields from an ISO date (`yyyy-MM-dd`) when API labels are absent.
  factory AppointmentDateModel.fromIsoDate(String date) {
    final parsed = DateTime.tryParse(date);
    if (parsed == null) {
      return AppointmentDateModel(
        id: date,
        dayNameAr: '',
        dayNameEn: '',
        dayNumber: '',
        monthYearLabel: '',
      );
    }
    return AppointmentDateModel(
      id: date,
      dayNameAr: _weekdayNameAr(parsed.weekday),
      dayNameEn: _weekdayNameEn(parsed.weekday),
      dayNumber: '${parsed.day}',
      monthYearLabel: _buildMonthYearLabel(date),
    );
  }

  String get displayDayName {
    final isArabic = AppTranslations().currentLocale.languageCode == 'ar';
    final name = isArabic ? dayNameAr : dayNameEn;
    if (name.isNotEmpty) return name;
    final parsed = DateTime.tryParse(id);
    if (parsed == null) return '';
    return isArabic
        ? _weekdayNameAr(parsed.weekday)
        : _weekdayNameEn(parsed.weekday);
  }

  String get displayFullDate {
    final isArabic = AppTranslations().currentLocale.languageCode == 'ar';
    final dayName = displayDayName;
    final number = dayNumber.isNotEmpty
        ? dayNumber
        : _dayNumberFromId(id);
    final monthYear = monthYearLabel.isNotEmpty
        ? monthYearLabel
        : _buildMonthYearLabel(id);
    final datePart = '$number $monthYear'.trim();
    if (dayName.isNotEmpty && datePart.isNotEmpty) {
      return isArabic ? '$dayName، $datePart' : '$dayName, $datePart';
    }
    if (datePart.isNotEmpty) return datePart;
    if (dayName.isNotEmpty) return dayName;
    return id;
  }

  static String _dayNumberFromId(String date) {
    final parsed = DateTime.tryParse(date);
    if (parsed == null) return '';
    return '${parsed.day}';
  }

  static String _weekdayNameEn(int weekday) {
    const names = <String>[
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    return names[weekday - 1];
  }

  static String _weekdayNameAr(int weekday) {
    const names = <String>[
      'الإثنين',
      'الثلاثاء',
      'الأربعاء',
      'الخميس',
      'الجمعة',
      'السبت',
      'الأحد',
    ];
    return names[weekday - 1];
  }

  static String _buildMonthYearLabel(String date) {
    final parsed = DateTime.tryParse(date);
    if (parsed == null) return '';
    const monthsEn = <String>[
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    const monthsAr = <String>[
      'يناير',
      'فبراير',
      'مارس',
      'أبريل',
      'مايو',
      'يونيو',
      'يوليو',
      'أغسطس',
      'سبتمبر',
      'أكتوبر',
      'نوفمبر',
      'ديسمبر',
    ];
    final isArabic = AppTranslations().currentLocale.languageCode == 'ar';
    final monthName = isArabic
        ? monthsAr[parsed.month - 1]
        : monthsEn[parsed.month - 1];
    return '$monthName ${parsed.year}';
  }
}

/// Selectable time slot pill model for Step 3.
class TimeSlotModel {
  final String id;
  final String time;
  final TimePeriod period;
  final bool isAvailable;
  final int remaining;

  const TimeSlotModel({
    required this.id,
    required this.time,
    required this.period,
    this.isAvailable = true,
    this.remaining = 0,
  });

  factory TimeSlotModel.fromJson(Map<String, dynamic> json) {
    final time = json['time']?.toString() ?? '';
    final periodRaw = json['period']?.toString() ?? 'morning';
    return TimeSlotModel(
      id: time,
      time: time,
      period: periodRaw == 'afternoon'
          ? TimePeriod.afternoon
          : TimePeriod.morning,
      isAvailable: json['available'] == true,
      remaining: json['remaining'] is num
          ? (json['remaining'] as num).toInt()
          : 0,
    );
  }

  factory TimeSlotModel.placeholder() {
    return const TimeSlotModel(
      id: '',
      time: '',
      period: TimePeriod.morning,
      isAvailable: false,
    );
  }

  String get displayTime => time;

  String get periodShortKey => period == TimePeriod.morning
      ? 'res_morning_period_short'
      : 'res_afternoon_period_short';
}

/// Morning and afternoon slots returned for one day.
class DaySlotsModel {
  final String date;
  final List<TimeSlotModel> morning;
  final List<TimeSlotModel> afternoon;

  const DaySlotsModel({
    required this.date,
    required this.morning,
    required this.afternoon,
  });

  factory DaySlotsModel.fromJson(Map<String, dynamic> json) {
    final morningJson = json['morning'];
    final afternoonJson = json['afternoon'];
    return DaySlotsModel(
      date: json['date']?.toString() ?? '',
      morning: morningJson is List
          ? morningJson
                .whereType<Map>()
                .map(
                  (item) =>
                      TimeSlotModel.fromJson(Map<String, dynamic>.from(item)),
                )
                .toList()
          : const <TimeSlotModel>[],
      afternoon: afternoonJson is List
          ? afternoonJson
                .whereType<Map>()
                .map(
                  (item) =>
                      TimeSlotModel.fromJson(Map<String, dynamic>.from(item)),
                )
                .toList()
          : const <TimeSlotModel>[],
    );
  }
}
