import 'package:easy_localization/easy_localization.dart';

/// Booking / pet statuses come back from the API in mixed spellings
/// ("work_started", "work started", "Assigned"). Normalise them once and
/// translate, so no raw API token ever reaches the UI.
String normalizeStatus(String status) =>
    status.toLowerCase().trim().replaceAll(RegExp(r'[\s-]+'), '_');

/// Translated label for a pet or booking status.
///
/// [isCompleted] is used only when the API sends an empty status.
String statusLabel(String status, {bool isCompleted = false}) {
  final key = normalizeStatus(status);

  switch (key) {
    case '':
      return isCompleted ? 'status_completed'.tr() : 'status_pending'.tr();
    case 'pending':
      return 'status_pending'.tr();
    case 'assigned':
      return 'status_assigned'.tr();
    case 'work_started':
    case 'in_progress':
    case 'started':
      return 'status_work_started'.tr();
    case 'completed':
    case 'complete':
      return 'status_completed'.tr();
    case 'cancelled':
    case 'canceled':
      return 'status_cancelled'.tr();
    default:
      // Unknown status — show it readably rather than raw.
      return status.replaceAll('_', ' ').toUpperCase();
  }
}
