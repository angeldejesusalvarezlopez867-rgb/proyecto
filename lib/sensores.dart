import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';

class SensoresProductor {
  static final ImagePicker _picker = ImagePicker();

  static Future<XFile?> seleccionarFoto(ImageSource origen) async {
    return _picker.pickImage(
      source: origen,
      imageQuality: 80,
      maxWidth: 1280,
    );
  }

  static Future<Position> obtenerUbicacionActual() async {
    final servicioActivo = await Geolocator.isLocationServiceEnabled();
    if (!servicioActivo) {
      throw Exception('El GPS del dispositivo está desactivado.');
    }

    var permiso = await Geolocator.checkPermission();
    if (permiso == LocationPermission.denied) {
      permiso = await Geolocator.requestPermission();
    }

    if (permiso == LocationPermission.denied) {
      throw Exception('Permiso de ubicación denegado.');
    }

    if (permiso == LocationPermission.deniedForever) {
      throw Exception(
        'Permiso de ubicación denegado permanentemente. Actívalo en ajustes.',
      );
    }

    return Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
      ),
    );
  }
}