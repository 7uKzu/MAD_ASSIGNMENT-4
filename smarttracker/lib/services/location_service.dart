import 'package:geolocator/geolocator.dart';

class LocationService {
  Future<Position> getLiveLocation() async {
    final perm = await Geolocator.requestPermission();
    return Geolocator.getCurrentPosition();
  }
}
