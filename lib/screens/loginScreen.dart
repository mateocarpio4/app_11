import 'package:app_fire/main.dart' show supabase;
import 'package:material_ui/material_ui.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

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
    if (_cargando) return;

    final correo = _correo.text.trim();
    final contrasenia = _contrasenia.text;
    final avisos = ScaffoldMessenger.of(context);
    avisos.clearSnackBars();
    if (correo.isEmpty || contrasenia.isEmpty) {
      avisos.showSnackBar(
        const SnackBar(content: Text('Ingresa tu correo y contraseña.')),
      );
      return;
    }

    setState(() => _cargando = true);
    try {
      final respuesta = await supabase.auth.signInWithPassword(
        email: correo,
        password: contrasenia,
      );
      if (!mounted) return;
      if (respuesta.session == null) {
        avisos.showSnackBar(
          const SnackBar(content: Text('No se pudo iniciar sesión.')),
        );
        return;
      }

      Navigator.pushReplacementNamed(context, '/guardar');
    } on AuthException catch (error) {
      if (!mounted) return;
      final mensaje = switch (error.code) {
        'invalid_credentials' => 'Correo o contraseña incorrectos.',
        'email_not_confirmed' => 'Confirma tu correo antes de iniciar sesión.',
        'over_request_rate_limit' => 'Espera un momento antes de reintentar.',
        _ when error is AuthRetryableFetchException =>
          'Revisa tu conexión a internet e inténtalo de nuevo.',
        _ => 'No se pudo iniciar sesión. Inténtalo de nuevo.',
      };
      avisos.showSnackBar(SnackBar(content: Text(mensaje)));
    } finally {
      if (mounted) setState(() => _cargando = false);
    }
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
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(labelText: 'Correo'),
          ),
          TextField(
            controller: _contrasenia,
            obscureText: true,
            onSubmitted: (_) => login(),
            decoration: const InputDecoration(labelText: 'Contraseña'),
          ),
          FilledButton(
            onPressed: _cargando ? null : login,
            child: Text(_cargando ? 'Ingresando…' : 'Login'),
          ),
        ],
      ),
    );
  }
}
