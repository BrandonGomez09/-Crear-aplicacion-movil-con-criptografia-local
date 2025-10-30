import 'package:flutter/material.dart';
import '../services/storage_service.dart'; // Importamos nuestro servicio
import 'home_page.dart'; // Importamos la página a la que navegaremos

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // Controladores para leer el texto de los campos
  final TextEditingController _emailController =
  TextEditingController(text: 'BrandonGomez@correo.com');
  final TextEditingController _passwordController =
  TextEditingController(text: '123456');

  // Instancia de nuestro servicio
  final StorageService _storageService = StorageService();

  bool _isLoading = false;

  /// Método para simular el inicio de sesión
  Future<void> _simularLogin() async {
    // 1. Mostramos un indicador de carga
    setState(() {
      _isLoading = true;
    });

    // 2. Simulamos una espera de 1 segundo (como si fuera una llamada a API)
    await Future.delayed(const Duration(seconds: 1));

    // 3. ¡Aquí ocurre la magia!
    // Creamos un token y un nombre falsos
    final String tokenFalso = 'TOKEN_JWT_SIMULADO_${DateTime.now().millisecondsSinceEpoch}';
    final String nombreFalso = 'Brandon Gomez'; // Puedes cambiarlo por tu nombre

    // 4. Guardamos los datos usando nuestro servicio
    await _storageService.guardarDatosSesion(tokenFalso, nombreFalso);

    print('¡Login exitoso! Token guardado: $tokenFalso');

    // 5. Ocultamos el indicador de carga
    setState(() {
      _isLoading = false;
    });

    // 6. Navegamos a la pantalla Home y la reemplazamos
    // Usamos 'pushReplacement' para que el usuario no pueda "regresar" a la pantalla de login
    if (mounted) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const HomePage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Inicio de Sesión'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email),
                ),
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _passwordController,
                decoration: const InputDecoration(
                  labelText: 'Contraseña',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.lock),
                ),
                obscureText: true,
              ),
              const SizedBox(height: 30),

              // Si está cargando, muestra el círculo, si no, muestra el botón
              _isLoading
                  ? const CircularProgressIndicator()
                  : ElevatedButton.icon(
                icon: const Icon(Icons.login),
                label: const Text('Iniciar Sesión'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: _simularLogin,
              ),
            ],
          ),
        ),
      ),
    );
  }
}