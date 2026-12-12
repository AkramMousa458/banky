class Endpoint {
  static const String regions = 'regions';
  static const String branches = 'branches';
  static const String nearestBranch = 'branches/nearest';
  static String branchById(int id) => 'branches/$id';
  static String branchDates(int id) => 'branches/$id/dates';
  static String branchSlots(int id) => 'branches/$id/slots';
  static const String services = 'services';
  static String serviceById(String id) => 'services/$id';
  static const String bookings = 'bookings';
  static String bookingByReference(String reference) => 'bookings/$reference';
  static String bookingQr(String reference) => 'bookings/$reference/qr';
  static String cancelBooking(String reference) =>
      'bookings/$reference/cancel';
}
