import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
extension GeocodingExtension on LocationService {

  Future<String> getCityFromPosition(
      double lat, double lon) async {

    List<Placemark> placemarks =
        await placemarkFromCoordinates(lat, lon);

    final place = placemarks.first;

    return place.locality ?? "Unknown city";
  }
}

class LocationService {
  //Check Gps if it on or off
  Future<void> _checkSevices() async {
    bool enable = await Geolocator.isLocationServiceEnabled();
    if(!enable){
      throw(
        Exception('Location service is off')
      );
    }
  }
  // Check Gps and Permisson
  Future<void> _checkPermisson() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if(permission == LocationPermission.denied){
      permission = await Geolocator.requestPermission();
    }
    if(permission == LocationPermission.denied){
      throw(
        Exception(
          'Location permission denied'
        )
      );
    }
  }
  // Get curent location of useer
  Future<Position> getCurrentLocation() async {
    await _checkSevices();
    await _checkPermisson();
    return await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
      accuracy: LocationAccuracy.high,
      )
    );
  }
}
