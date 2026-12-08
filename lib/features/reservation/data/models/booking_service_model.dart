import 'package:flutter/material.dart';

/// Banking service option displayed in Step 2 of the reservation flow.
class BookingServiceModel {
  final String id;
  final String titleKey;
  final String descriptionKey;
  final IconData icon;
  final String? badgeKey;
  final IconData? badgeIcon;
  final bool isVip;

  const BookingServiceModel({
    required this.id,
    required this.titleKey,
    required this.descriptionKey,
    required this.icon,
    this.badgeKey,
    this.badgeIcon,
    this.isVip = false,
  });
}
