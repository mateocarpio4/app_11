import 'package:app_fire/screens/guardarScreen.dart';
import 'package:app_fire/screens/listaScreen.dart';
import 'package:app_fire/screens/loginScreen.dart';
import 'package:app_fire/screens/registroScreen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:supabase_flutter/supabase_flutter.dart';



Future<void> main() async {
  await Supabase.initialize(
    url: 'https://aagdmkjytzqswoiokboi.supabase.co',
    publishableKey: 'sb_publishable_LGi5i-KyT7nyEihbYbTH1w_BhvWpHm2',
  );

  runApp(AppFire());
}

// Get a reference your Supabase client
final supabase = Supabase.instance.client;

class AppFire extends StatelessWidget {
  const AppFire({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/',

      routes: {
        '/': (context) => Loginscreen(),
        '/registro': (context) => Registroscreen(),
        '/guardar': (context) => Guardarscreen(),
        '/leer': (context) => Listascreen(),
      },
    );
  }
}
