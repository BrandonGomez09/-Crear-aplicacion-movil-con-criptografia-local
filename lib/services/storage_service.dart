import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class StorageService {
  // 1. Creamos la instancia del storage
  final _storage = const FlutterSecureStorage();

  // ----- Nombres de las Claves (Keys) -----
  // Es una buena práctica tener los nombres de las claves en un solo lugar
  // para no equivocarnos al escribirlas.
  final String _keySessionToken = 'session_token';
  final String _keyUserName = 'user_name'; // Simularemos guardar el nombre

  // ----- MÉTODOS PÚBLICOS -----

  /// Guarda el token de sesión y el nombre de usuario de forma segura
  Future<void> guardarDatosSesion(String token, String nombre) async {
    try {
      await _storage.write(key: _keySessionToken, value: token);
      await _storage.write(key: _keyUserName, value: nombre);
    } catch (e) {
      print('Error al guardar datos de sesión: $e');
    }
  }

  /// Lee el token de sesión guardado
  Future<String?> leerToken() async {
    try {
      return await _storage.read(key: _keySessionToken);
    } catch (e) {
      print('Error al leer el token: $e');
      return null;
    }
  }

  /// Lee el nombre de usuario guardado
  Future<String?> leerNombre() async {
    try {
      return await _storage.read(key: _keyUserName);
    } catch (e) {
      print('Error al leer el nombre: $e');
      return null;
    }
  }

  /// Borra todos los datos de sesión (para el Logout)
  Future<void> borrarTodosLosDatos() async {
    try {
      // .deleteAll() es más eficiente si tenemos muchos datos que borrar
      await _storage.deleteAll();
    } catch (e) {
      print('Error al borrar los datos: $e');
    }
  }
}