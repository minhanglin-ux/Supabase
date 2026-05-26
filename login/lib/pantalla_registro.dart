import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class PantallaRegistro extends StatefulWidget {
  const PantallaRegistro({super.key});

  @override
  State<PantallaRegistro> createState() => _PantallaRegistroState();
}

class _PantallaRegistroState extends State<PantallaRegistro> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _cargando = false;


  //====================================
  //            Registrar
  //====================================
  Future<void> _hacerRegistro() async {
    setState(() { _cargando = true; });

    try {
      final res = await Supabase.instance.client.auth.signUp(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );

      if (!mounted) return;

      // Si no hay sesión, normalmente es porque el proyecto requiere confirmar email.
      if (res.user != null && res.session == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Cuenta creada. Revisa tu correo para verificarla y luego inicia sesión.'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pop(context);
        return;
      }

      if (res.user != null) {
        // Si sí hay sesión, intentamos crear el registro público.
        await Supabase.instance.client.from('souls').insert({
          'auth_uid': res.user!.id,
          'soul_trait': 'Determinación',
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('¡Alma creada! Inicia sesión para continuar.'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pop(context);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('No se pudo completar el registro.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    // Error al autentificar
    } on AuthException catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al registrar: ${error.message}'), backgroundColor: Colors.red),
        );
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
           SnackBar(content: Text('Ocurrió un error: $error'), backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) { setState(() { _cargando = false; }); }
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }


  //====================================
  //            Formulario
  //====================================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Al usar Navigator.push, Flutter pone automáticamente la flecha de "Atrás" en el AppBar
      appBar: AppBar(
        title: const Text('Crear Nueva Alma'),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Nuevo Email',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.email),
              ),
            ),
            const SizedBox(height: 20),
            
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Nueva Contraseña (min. 6 caracteres)',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.lock),
              ),
            ),
            const SizedBox(height: 30),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(15),
                backgroundColor: Colors.deepPurple, 
              ),
              onPressed: _cargando ? null : _hacerRegistro, 
              child: _cargando 
                  ? const CircularProgressIndicator(color: Colors.white) 
                  : const Text('REGISTRARSE', style: TextStyle(fontSize: 18, color: Colors.white)), 
            ),
          ],
        ),
      ),
    );
  }
}