import 'package:flutter/material.dart';
import '../services/storage_service.dart'; // Importamos nuestro servicio
import 'login_page.dart'; // Importamos la página de login para el logout

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Instancia de nuestro servicio
  final StorageService _storageService = StorageService();

  String _nombreUsuario = 'Cargando...';
  String _token = 'Cargando...';
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    // Cuando la pantalla se carga, leemos los datos guardados
    _cargarDatosDeUsuario();
  }

  /// Lee los datos del almacenamiento seguro
  Future<void> _cargarDatosDeUsuario() async {
    final nombre = await _storageService.leerNombre();
    final token = await _storageService.leerToken();

    setState(() {
      _nombreUsuario = nombre ?? 'No se encontró nombre';
      _token = token ?? 'No se encontró token';
      _isLoading = false;
    });
  }

  /// Borra los datos y regresa al login
  Future<void> _cerrarSesion() async {
    // 1. Borramos los datos usando nuestro servicio
    await _storageService.borrarTodosLosDatos();

    print('¡Sesión cerrada! Datos borrados.');

    // 2. Navegamos de regreso a la pantalla Login y la reemplazamos
    // Usamos 'pushReplacement' para que el usuario no pueda "regresar" a la pantalla Home
    if (mounted) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const LoginPage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pantalla Principal (Home)'),
        backgroundColor: Colors.green,
        actions: [
          // Botón de Cerrar Sesión en la barra superior
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Cerrar Sesión',
            onPressed: _cerrarSesion,
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: _isLoading
              ? const CircularProgressIndicator() // Muestra esto mientras cargan los datos
              : Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '¡Bienvenido, $_nombreUsuario!',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              const Text(
                'Datos guardados de forma segura:',
                style: TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 10),
              Text(
                'Token: $_token',
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                  fontFamily: 'monospace', // Para que se vea como código
                ),
              ),
              const SizedBox(height: 40),
              // Botón de Cerrar Sesión (alternativa)
              ElevatedButton.icon(
                icon: const Icon(Icons.logout),
                label: const Text('Cerrar Sesión'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: _cerrarSesion,
              ),
            ],
          ),
        ),
      ),
    );
  }
}