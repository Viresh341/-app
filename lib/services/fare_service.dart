class FareService {
  static const double baseFare = 30;
  static const double perKm = 7;

  static double calculateFare(double distanceKm) {
    return baseFare + (distanceKm * perKm);
  }
}
