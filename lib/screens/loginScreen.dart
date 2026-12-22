import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';

class Loginscreen extends StatefulWidget {
  const Loginscreen({super.key});

  @override
  State<Loginscreen> createState() => _LoginscreenState();
}

class _LoginscreenState extends State<Loginscreen> {
  final _correo = TextEditingController();
  final _contrasenia = TextEditingController();
  bool _cargando = false;

  @override
  void dispose() {
    _correo.dispose();
    _contrasenia.dispose();
    super.dispose();
  }

  Future<void> login() async {
    final correo = _correo.text.trim();
    final contrasenia = _contrasenia.text;
    if (correo.isEmpty || contrasenia.isEmpty) {
      _mostrarError('Ingresa tu correo y contraseña.');
      return;
    }

    setState(() => _cargando = true);
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: correo,
        password: contrasenia,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).clearSnackBars();
      Navigator.pushNamed(context, '/guardar');
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;
      final mensaje = switch (e.code) {
        'invalid-email' => 'Revisa el formato del correo.',
        'invalid-credential' ||
        'user-not-found' ||
        'wrong-password' => 'Correo o contraseña incorrectos.',
        'network-request-failed' => 'Revisa tu conexión a internet.',
        _ => 'No se pudo iniciar sesión. Inténtalo de nuevo.',
      };
      _mostrarError(mensaje);
    } finally {
      if (mounted) setState(() => _cargando = false);
    }
  }

  void _mostrarError(String mensaje) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(mensaje)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          TextField(
            controller: _correo,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(labelText: 'Correo'),
          ),
          TextField(
            controller: _contrasenia,
            obscureText: true,
            decoration: const InputDecoration(labelText: 'Contraseña'),
          ),
          FilledButton(
            onPressed: _cargando ? null : login,
            child: const Text('Login'),
          ),
        ],
      ),
    );
  }
}
