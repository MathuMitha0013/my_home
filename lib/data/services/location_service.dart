import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';

/// Parsed GPS coordinate pair returned by [LocationGateway].
@immutable
class GpsCoordinateResult {
  const GpsCoordinateResult({
    required this.latitude,
    required this.longitude,
  });

  final double latitude;
  final double longitude;

  String toFormattedString() {
    final latDir = latitude >= 0 ? 'N' : 'S';
    final lngDir = longitude >= 0 ? 'E' : 'W';
    return '${latitude.abs().toStringAsFixed(4)}° $latDir, '
        '${longitude.abs().toStringAsFixed(4)}° $lngDir';
  }
}

/// Parses and validates GPS strings like `11.0281, 77.1257` or `11.0281° N, 77.1257° E`.
abstract final class GpsCoordinateHelper {
  static GpsCoordinateResult? tryParse(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return null;
    final parts = trimmed.split(',');
    if (parts.length != 2) return null;

    final lat = _parseComponent(parts[0].trim(), positiveDir: 'N', negativeDir: 'S');
    final lng = _parseComponent(parts[1].trim(), positiveDir: 'E', negativeDir: 'W');
    if (lat == null || lng == null) return null;
    if (lat < -90 || lat > 90 || lng < -180 || lng > 180) return null;
    return GpsCoordinateResult(latitude: lat, longitude: lng);
  }

  static double? _parseComponent(
    String raw, {
    required String positiveDir,
    required String negativeDir,
  }) {
    var upper = raw.toUpperCase().replaceAll('°', '').trim();
    var sign = 1.0;
    if (upper.endsWith(negativeDir)) {
      sign = -1.0;
      upper = upper.substring(0, upper.length - 1).trim();
    } else if (upper.endsWith(positiveDir)) {
      upper = upper.substring(0, upper.length - 1).trim();
    }
    final parsed = double.tryParse(upper);
    if (parsed == null) return null;
    return parsed * sign;
  }
}

/// Abstract GPS capture gateway so widget tests can mock location offline cleanly.
abstract class LocationGateway {
  Future<GpsCoordinateResult?> captureCurrentPosition();
}

/// Real Android GPS implementation using `package:geolocator`.
class GeolocatorLocationGateway implements LocationGateway {
  const GeolocatorLocationGateway();

  @override
  Future<GpsCoordinateResult?> captureCurrentPosition() async {
    try {
      final enabled = await Geolocator.isLocationServiceEnabled();
      if (!enabled) return null;

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        return null;
      }

      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.medium,
          timeLimit: Duration(seconds: 8),
        ),
      );
      return GpsCoordinateResult(
        latitude: pos.latitude,
        longitude: pos.longitude,
      );
    } catch (_) {
      return null;
    }
  }
}
