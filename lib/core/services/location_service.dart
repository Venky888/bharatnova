import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class LocationService {
  static Future<String> getCity() async {
    try {
      ///  Check GPS
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();

      if (!serviceEnabled) {
        await Geolocator.openLocationSettings();
        return "Enable Location";
      }

      ///  Check permission
      LocationPermission permission = await Geolocator.checkPermission();

      /// FIRST TIME / DENIED
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();

        /// If still denied → user pressed "Deny"
        if (permission == LocationPermission.denied) {
          return "Permission Denied";
        }
      }

      /// DENIED FOREVER
      if (permission == LocationPermission.deniedForever) {
        await Geolocator.openAppSettings();
        return "Permission Permanently Denied";
      }

      /// GRANTED
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      List<Placemark> placemarks =
          await placemarkFromCoordinates(
            position.latitude,
            position.longitude,
          );

      return placemarks.first.locality ??
             placemarks.first.subAdministrativeArea ??
             "Unknown";

    } catch (e) {
      return "Error";
    }
  }
}