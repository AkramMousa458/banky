import 'package:banky/core/language/app_translations.dart';
import 'package:flutter/material.dart';

/// Governorate / region filter chip item for branch selection.
class RegionFilterModel {
  final String id;
  final String nameAr;
  final String nameEn;

  const RegionFilterModel({
    required this.id,
    required this.nameAr,
    required this.nameEn,
  });

  factory RegionFilterModel.fromJson(Map<String, dynamic> json) {
    return RegionFilterModel(
      id: json['id']?.toString() ?? '',
      nameAr: json['nameAr']?.toString() ?? '',
      nameEn: json['nameEn']?.toString() ?? '',
    );
  }

  String get displayName {
    final isArabic = AppTranslations().currentLocale.languageCode == 'ar';
    return isArabic ? nameAr : nameEn;
  }
}

/// Branch option displayed in Step 1 and summarized across subsequent reservation screens.
class BranchModel {
  final String id;
  final String regionId;
  final String nameAr;
  final String nameEn;
  final String areaAr;
  final String addressAr;
  final double? lat;
  final double? lng;
  final bool isMain;
  final bool isNearest;
  final double? distanceKm;
  final IconData icon;

  const BranchModel({
    required this.id,
    required this.regionId,
    required this.nameAr,
    required this.nameEn,
    required this.areaAr,
    required this.addressAr,
    this.lat,
    this.lng,
    this.isMain = false,
    this.isNearest = false,
    this.distanceKm,
    this.icon = Icons.business_rounded,
  });

  factory BranchModel.fromJson(Map<String, dynamic> json) {
    final isMain = json['isMain'] == true;
    final distanceKm = json['distanceKm'] is num
        ? (json['distanceKm'] as num).toDouble()
        : null;
    return BranchModel(
      id: json['id']?.toString() ?? '',
      regionId: json['regionId']?.toString() ?? '',
      nameAr: json['nameAr']?.toString() ?? '',
      nameEn: json['nameEn']?.toString() ?? '',
      areaAr: json['areaAr']?.toString() ?? '',
      addressAr: json['addressAr']?.toString() ?? '',
      lat: json['lat'] is num ? (json['lat'] as num).toDouble() : null,
      lng: json['lng'] is num ? (json['lng'] as num).toDouble() : null,
      isMain: isMain,
      isNearest: distanceKm != null || isMain,
      distanceKm: distanceKm,
      icon: isMain
          ? Icons.account_balance_rounded
          : Icons.apartment_rounded,
    );
  }

  factory BranchModel.placeholder() {
    return const BranchModel(
      id: '',
      regionId: '',
      nameAr: '',
      nameEn: '',
      areaAr: '',
      addressAr: '',
    );
  }

  int get apiId => int.tryParse(id) ?? 0;

  String get displayName {
    final isArabic = AppTranslations().currentLocale.languageCode == 'ar';
    return isArabic ? nameAr : nameEn;
  }

  String get displayArea => areaAr;

  String get displayAddress => addressAr;

  BranchModel copyWith({
    String? id,
    String? regionId,
    String? nameAr,
    String? nameEn,
    String? areaAr,
    String? addressAr,
    double? lat,
    double? lng,
    bool? isMain,
    bool? isNearest,
    double? distanceKm,
    IconData? icon,
  }) {
    return BranchModel(
      id: id ?? this.id,
      regionId: regionId ?? this.regionId,
      nameAr: nameAr ?? this.nameAr,
      nameEn: nameEn ?? this.nameEn,
      areaAr: areaAr ?? this.areaAr,
      addressAr: addressAr ?? this.addressAr,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      isMain: isMain ?? this.isMain,
      isNearest: isNearest ?? this.isNearest,
      distanceKm: distanceKm ?? this.distanceKm,
      icon: icon ?? this.icon,
    );
  }
}
