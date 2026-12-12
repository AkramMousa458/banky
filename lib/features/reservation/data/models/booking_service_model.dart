import 'package:banky/core/language/app_translations.dart';
import 'package:flutter/material.dart';

/// Banking service option displayed in Step 2 of the reservation flow.
class BookingServiceModel {
  final String id;
  final String nameAr;
  final String nameEn;
  final String descriptionAr;
  final int averageMinutes;
  final bool isVip;
  final IconData icon;

  const BookingServiceModel({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    required this.descriptionAr,
    required this.averageMinutes,
    this.isVip = false,
    this.icon = Icons.miscellaneous_services_outlined,
  });

  factory BookingServiceModel.fromJson(Map<String, dynamic> json) {
    final id = json['id']?.toString() ?? '';
    final isVip = json['isVip'] == true;
    final averageMinutes = json['averageMinutes'] is num
        ? (json['averageMinutes'] as num).toInt()
        : 0;
    return BookingServiceModel(
      id: id,
      nameAr: json['nameAr']?.toString() ?? '',
      nameEn: json['nameEn']?.toString() ?? '',
      descriptionAr: json['descriptionAr']?.toString() ?? '',
      averageMinutes: averageMinutes,
      isVip: isVip,
      icon: _iconForService(id),
    );
  }

  factory BookingServiceModel.placeholder() {
    return const BookingServiceModel(
      id: '',
      nameAr: '',
      nameEn: '',
      descriptionAr: '',
      averageMinutes: 0,
    );
  }

  String get displayName {
    final isArabic = AppTranslations().currentLocale.languageCode == 'ar';
    return isArabic ? nameAr : nameEn;
  }

  String get displayDescription => descriptionAr;

  String? get durationBadge {
    if (isVip) return null;
    if (averageMinutes <= 0) return null;
    return '~$averageMinutes min';
  }

  static IconData _iconForService(String id) {
    switch (id) {
      case 'customer-service':
        return Icons.account_balance_wallet_outlined;
      case 'teller':
        return Icons.payments_outlined;
      case 'cards':
        return Icons.credit_card_outlined;
      case 'platinum':
        return Icons.workspace_premium_outlined;
      case 'sme':
        return Icons.domain_rounded;
      default:
        return Icons.miscellaneous_services_outlined;
    }
  }
}
