import 'package:banky/features/reservation/data/models/appointment_slot_model.dart';
import 'package:banky/features/reservation/data/models/booking_service_model.dart';
import 'package:banky/features/reservation/data/models/branch_model.dart';
import 'package:flutter/material.dart';

/// Static UI preview data for the reservation steps (1-4), review, and success screens.
abstract class ReservationMockData {
  static const List<RegionFilterModel> regions = [
    RegionFilterModel(id: 'cairo', labelKey: 'res_region_cairo'),
    RegionFilterModel(id: 'alex', labelKey: 'res_region_alex'),
    RegionFilterModel(id: 'giza', labelKey: 'res_region_giza'),
    RegionFilterModel(id: 'delta', labelKey: 'res_region_delta'),
    RegionFilterModel(id: 'upper', labelKey: 'res_region_upper'),
  ];

  static const List<BranchModel> branches = [
    BranchModel(
      id: 'cairo_main',
      regionId: 'cairo',
      nameKey: 'res_branch_cairo_main_name',
      areaKey: 'res_branch_cairo_main_area',
      shortAddressKey: 'res_branch_cairo_main_addr',
      fullAddressKey: 'res_branch_cairo_main_full_addr',
      isNearest: true,
      icon: Icons.account_balance_rounded,
    ),
    BranchModel(
      id: 'corniche',
      regionId: 'cairo',
      nameKey: 'res_branch_corniche_name',
      areaKey: 'res_branch_corniche_area',
      shortAddressKey: 'res_branch_corniche_addr',
      fullAddressKey: 'res_branch_corniche_full_addr',
      icon: Icons.apartment_rounded,
    ),
    BranchModel(
      id: 'nasr_city',
      regionId: 'cairo',
      nameKey: 'res_branch_nasr_name',
      areaKey: 'res_branch_nasr_area',
      shortAddressKey: 'res_branch_nasr_addr',
      fullAddressKey: 'res_branch_nasr_full_addr',
      icon: Icons.apartment_rounded,
    ),
    BranchModel(
      id: 'heliopolis',
      regionId: 'cairo',
      nameKey: 'res_branch_heliopolis_name',
      areaKey: 'res_branch_heliopolis_area',
      shortAddressKey: 'res_branch_heliopolis_addr',
      fullAddressKey: 'res_branch_heliopolis_full_addr',
      icon: Icons.apartment_rounded,
    ),
    BranchModel(
      id: 'tagamoa',
      regionId: 'cairo',
      nameKey: 'res_branch_tagamoa_name',
      areaKey: 'res_branch_tagamoa_area',
      shortAddressKey: 'res_branch_tagamoa_addr',
      fullAddressKey: 'res_branch_tagamoa_full_addr',
      icon: Icons.apartment_rounded,
    ),
    BranchModel(
      id: 'alex_main',
      regionId: 'alex',
      nameKey: 'res_branch_alex_main_name',
      areaKey: 'res_branch_alex_main_area',
      shortAddressKey: 'res_branch_alex_main_addr',
      fullAddressKey: 'res_branch_alex_main_full_addr',
      isNearest: true,
      icon: Icons.account_balance_rounded,
    ),
    BranchModel(
      id: 'smouha',
      regionId: 'alex',
      nameKey: 'res_branch_smouha_name',
      areaKey: 'res_branch_smouha_area',
      shortAddressKey: 'res_branch_smouha_addr',
      fullAddressKey: 'res_branch_smouha_full_addr',
      icon: Icons.apartment_rounded,
    ),
    BranchModel(
      id: 'dokki',
      regionId: 'giza',
      nameKey: 'res_branch_giza_dokki_name',
      areaKey: 'res_branch_giza_dokki_area',
      shortAddressKey: 'res_branch_giza_dokki_addr',
      fullAddressKey: 'res_branch_giza_dokki_full_addr',
      isNearest: true,
      icon: Icons.account_balance_rounded,
    ),
    BranchModel(
      id: 'mohandessin',
      regionId: 'giza',
      nameKey: 'res_branch_mohandessin_name',
      areaKey: 'res_branch_mohandessin_area',
      shortAddressKey: 'res_branch_mohandessin_addr',
      fullAddressKey: 'res_branch_mohandessin_full_addr',
      icon: Icons.apartment_rounded,
    ),
    BranchModel(
      id: 'mansoura',
      regionId: 'delta',
      nameKey: 'res_branch_mansoura_name',
      areaKey: 'res_branch_mansoura_area',
      shortAddressKey: 'res_branch_mansoura_addr',
      fullAddressKey: 'res_branch_mansoura_full_addr',
      isNearest: true,
      icon: Icons.account_balance_rounded,
    ),
    BranchModel(
      id: 'aswan',
      regionId: 'upper',
      nameKey: 'res_branch_aswan_name',
      areaKey: 'res_branch_aswan_area',
      shortAddressKey: 'res_branch_aswan_addr',
      fullAddressKey: 'res_branch_aswan_full_addr',
      isNearest: true,
      icon: Icons.account_balance_rounded,
    ),
  ];

  static const List<BookingServiceModel> services = [
    BookingServiceModel(
      id: 'customer_service',
      titleKey: 'res_srv_customer_title',
      descriptionKey: 'res_srv_customer_desc',
      icon: Icons.account_balance_wallet_outlined,
      badgeKey: 'res_srv_customer_badge',
      badgeIcon: Icons.access_time_rounded,
    ),
    BookingServiceModel(
      id: 'teller',
      titleKey: 'res_srv_teller_title',
      descriptionKey: 'res_srv_teller_desc',
      icon: Icons.payments_outlined,
      badgeKey: 'res_srv_teller_badge',
      badgeIcon: Icons.bolt_rounded,
    ),
    BookingServiceModel(
      id: 'cards',
      titleKey: 'res_srv_cards_title',
      descriptionKey: 'res_srv_cards_desc',
      icon: Icons.credit_card_outlined,
    ),
    BookingServiceModel(
      id: 'vip',
      titleKey: 'res_srv_vip_title',
      descriptionKey: 'res_srv_vip_desc',
      icon: Icons.workspace_premium_outlined,
      badgeKey: 'res_srv_vip_badge',
      isVip: true,
    ),
    BookingServiceModel(
      id: 'sme',
      titleKey: 'res_srv_sme_title',
      descriptionKey: 'res_srv_sme_desc',
      icon: Icons.domain_rounded,
    ),
  ];

  static const List<AppointmentDateModel> dates = [
    AppointmentDateModel(
      id: '2024-10-27',
      dayNameKey: 'res_day_sun',
      dayNumber: '27',
      fullDateKey: 'res_date_sun_27_full',
      monthYearKey: 'res_month_oct_2024',
    ),
    AppointmentDateModel(
      id: '2024-10-28',
      dayNameKey: 'res_day_mon',
      dayNumber: '28',
      fullDateKey: 'res_date_mon_28_full',
      monthYearKey: 'res_month_oct_2024',
    ),
    AppointmentDateModel(
      id: '2024-10-29',
      dayNameKey: 'res_day_tue',
      dayNumber: '29',
      fullDateKey: 'res_date_tue_29_full',
      monthYearKey: 'res_month_oct_2024',
    ),
    AppointmentDateModel(
      id: '2024-10-30',
      dayNameKey: 'res_day_wed',
      dayNumber: '30',
      fullDateKey: 'res_date_wed_30_full',
      monthYearKey: 'res_month_oct_2024',
    ),
    AppointmentDateModel(
      id: '2024-10-31',
      dayNameKey: 'res_day_thu',
      dayNumber: '31',
      fullDateKey: 'res_date_thu_31_full',
      monthYearKey: 'res_month_oct_2024',
    ),
  ];

  static const List<TimeSlotModel> morningSlots = [
    TimeSlotModel(
      id: '0930',
      timeKey: 'res_slot_0930',
      period: TimePeriod.morning,
    ),
    TimeSlotModel(
      id: '1000',
      timeKey: 'res_slot_1000',
      period: TimePeriod.morning,
    ),
    TimeSlotModel(
      id: '1030',
      timeKey: 'res_slot_1030',
      period: TimePeriod.morning,
    ),
    TimeSlotModel(
      id: '1115',
      timeKey: 'res_slot_1115',
      period: TimePeriod.morning,
    ),
    TimeSlotModel(
      id: '1200',
      timeKey: 'res_slot_1200',
      period: TimePeriod.morning,
      isAvailable: false,
    ),
    TimeSlotModel(
      id: '1245',
      timeKey: 'res_slot_1245',
      period: TimePeriod.morning,
      isAvailable: false,
    ),
  ];

  static const List<TimeSlotModel> afternoonSlots = [
    TimeSlotModel(
      id: '0130',
      timeKey: 'res_slot_0130',
      period: TimePeriod.afternoon,
    ),
    TimeSlotModel(
      id: '0215',
      timeKey: 'res_slot_0215',
      period: TimePeriod.afternoon,
    ),
    TimeSlotModel(
      id: '0300',
      timeKey: 'res_slot_0300',
      period: TimePeriod.afternoon,
    ),
  ];
}
