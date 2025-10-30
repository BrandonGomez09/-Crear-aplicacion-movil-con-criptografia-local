import 'package:flutter/material.dart';
import '../services/storage_service.dart'; // Importamos nuestro servicio
import 'home_page.dart'; // Importamos la pantalla Home
import 'login_page.dart'; // Importamos la pantalla Login

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  // Instancia de nuestro servicio
  final StorageService _storageService = StorageService();

  @override
  void initState() {
    super.initState();
    // Apenas la pantalla se carga, llamamos a nuestro verificador
    _verificarSesion();
  }

  /// Verifica si existe un token y navega a la pantalla correspondiente
  Future<void> _verificarSesion() async {
    // 1. Simulamos un pequeño retraso (como si cargáramos configuraciones)
    // Esto es para que el splash screen sea visible y no un simple "flash"
    await Future.delayed(const Duration(seconds: 2));

    // 2. Leemos el token de forma segura
    final String? token = await _storageService.leerToken();

    // 3. Tomamos la decisión
    if (token != null) {
      // ----- CASO A: SÍ hay un token -----
      print('Token encontrado. Navegando a Home...');
      // Usamos 'pushReplacement' para que el usuario no pueda "regresar" al Splash
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const HomePage()),
        );
      }
    } else {
      // ----- CASO B: NO hay un token -----
      print('Token no encontrado. Navegando a Login...');
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const LoginPage()),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Esta es una pantalla de carga muy simple
    return const Scaffold(
      backgroundColor: Colors.blueAccent, // Color de fondo
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(
              color: Colors.white, // Color del círculo de carga
            ),
            SizedBox(height: 20),
            Text(
              'Verificando sesión...',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }
}