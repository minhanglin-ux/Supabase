import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'screens/search/search.dart';
import 'pantalla_registro.dart';


class PantallaLogin extends StatefulWidget {
  const PantallaLogin({super.key});

  @override
  State<PantallaLogin> createState() => _PantallaLoginState();
}

class _PantallaLoginState extends State<PantallaLogin> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  
  bool _cargando = false;

            
  //----------------------------------------
  //     Funcion que realiza el login
  //----------------------------------------
  Future<void> _hacerLogin() async {
    setState(() {
      _cargando = true; // Empezamos a cargar
    });

    try {
      // manda mail a supabase
      await Supabase.instance.client.auth.signInWithPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );

      // devuelve a la página principal si se tiene exito
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Login esxitoso'), backgroundColor: Colors.green),
        );
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const Search()),
        );
      }
      // si falla por cosas del login (mala contraseña, usuario no existe)
    } on AuthException catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error del portero: ${error.message}'), backgroundColor: Colors.red),
        );
      }
      // Si falla por otra cosa
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Ocurrió un error inesperado.'), backgroundColor: Colors.red),
        );
      }
    } finally {
      // quitamos la rueda de carga al terminar el trycach uitamos la ruedita de carga
      if (mounted) {
        setState(() {
          _cargando = false; 
        });
      }
    }
  }

  // Limpiamos la basura al salir
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  //=======================================================
  //                  PANTALLA DE LOGIN
  //=======================================================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Entrada al Subsuelo')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [

            //---------------------------------------------
            //            Campo de Email
            //---------------------------------------------
            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.email), // Un iconito para que quede pro
              ),
            ),
            const SizedBox(height: 20),
            
            //---------------------------------------------
            //  `         Campo de Contraseña
            //---------------------------------------------
            TextField(
              controller: _passwordController,
              obscureText: true, // ¡ESTO ES CLAVE! Oculta el texto con puntitos
              decoration: const InputDecoration(
                labelText: 'Contraseña',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.lock),
              ),
            ),
            const SizedBox(height: 30),

            //---------------------------------------------
            //  `         El Botón de Login
            //---------------------------------------------
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(15),
                backgroundColor: Colors.purple,
              ),
              onPressed: _cargando ? null : _hacerLogin, // Con esto lo que le decimos es que si está cargando, pues que no haga nada...
              child: _cargando 
                  ? const CircularProgressIndicator(color: Colors.white) 
                  : const Text('ENTRAR', style: TextStyle(fontSize: 18, color: Colors.white)), 
            ),
            const SizedBox(height: 15),

            //-------------------------------------------------
            //  Botón que lleva a la pantalla de registro 
            //--------------------------------------------------
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const PantallaRegistro()),
                );
              },
              child: const Text(
                '¿No tienes cuenta? Regístrate aquí',
                style: TextStyle(color: Colors.deepPurple, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}