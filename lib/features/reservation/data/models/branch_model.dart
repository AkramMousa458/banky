import 'package:flutter/material.dart';

/// Governorate / region filter chip item for branch selection.
class RegionFilterModel {
  final String id;
  final String labelKey;

  const RegionFilterModel({required this.id, required this.labelKey});
}

/// Branch option displayed in Step 1 and summarized across subsequent reservation screens.
class BranchModel {
  final String id;
  final String regionId;
  final String nameKey;
  final String areaKey;
  final String shortAddressKey;
  final String fullAddressKey;
  final bool isNearest;
  final IconData icon;

  const BranchModel({
    required this.id,
    required this.regionId,
    required this.nameKey,
    required this.areaKey,
    required this.shortAddressKey,
    required this.fullAddressKey,
    this.isNearest = false,
    this.icon = Icons.business_rounded,
  });
}
