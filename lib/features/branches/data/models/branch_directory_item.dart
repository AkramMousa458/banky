import 'package:banky/features/reservation/data/models/branch_model.dart';

/// Directory metadata wrapping a [BranchModel] for the Branches tab list.
class BranchDirectoryItem {
  final BranchModel branch;
  final String workingHoursKey;
  final String waitStatusKey;
  final bool hasVipLounge;

  const BranchDirectoryItem({
    required this.branch,
    this.workingHoursKey = 'branches_hours',
    this.waitStatusKey = 'branches_wait_light',
    this.hasVipLounge = false,
  });
}
