import 'package:latlong2/latlong.dart';

/// This class handles all money-related calculations for rides.
/// It works similarly to Uber/InDrive by combining distance, time, and service type.
class FareCalculator {
  
  // -- CONSTANTS (The "Rules" of pricing) --
  
  static const double baseFare = 50.0;        // Starting price (Base fee)
  static const double ratePerKm = 35.0;      // Price for every 1 KM traveled
  static const double ratePerMinute = 2.0;    // Price for every 1 minute of estimated time
  static const int minimumFare = 100;        // The lowest price a driver will accept
  
  /// Calculates the recommended fare based on distance and service type.
  /// [distanceInKm] is the direct path between points.
  /// [serviceType] determines the multiplier (AC cars cost more than bikes).
  static int calculateFare({
    required double distanceInKm,
    required String serviceType,
  }) {
    // 1. ESTIMATE TIME
    // In a real city, cars move at about 25-30 km/h on average.
    // Time (min) = (Distance / Speed) * 60
    double estimatedTimeMinutes = (distanceInKm / 30) * 60;
    
    // 2. BASE CALCULATION (Distance + Time)
    // Formula: Base + (KM * Rate) + (Minutes * Rate)
    double calculatedTotal = baseFare + 
                             (distanceInKm * ratePerKm) + 
                             (estimatedTimeMinutes * ratePerMinute);
    
    // 3. SERVICE MULTIPLIER (Realistic Pricing tiers)
    double multiplier = 1.0;
    switch (serviceType.toLowerCase()) {
      case 'bike':
        multiplier = 0.8; // Bikes are cheaper (80% of standard)
        break;
      case 'cab':
      case 'mechanic':
        multiplier = 1.5; // Cabs/Mechanics are premium (150%)
        break;
      case 'recovery':
        multiplier = 3.5; // Heavy recovery trucks are very expensive (350%)
        break;
      default:
        multiplier = 1.0;
    }
    
    // 4. FINAL RESULT
    int finalFare = (calculatedTotal * multiplier).round();
    
    // 5. SAFETY CHECK (Ensure we never go below the minimum)
    if (finalFare < minimumFare) {
      return minimumFare;
    }
    
    return finalFare;
  }

  /// Estimates travel time for display purposes.
  static String estimateTime(double distanceInKm) {
    // Assumes 30km/h average city speed
    double minutes = (distanceInKm / 30) * 60;
    
    if (minutes < 1) return "1 min";
    return "${minutes.round()} mins";
  }
}
