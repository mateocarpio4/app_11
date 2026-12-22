import 'package:app_fire/screens/guardarScreen.dart';
import 'package:app_fire/screens/listaScreen.dart';
import 'package:app_fire/screens/loginScreen.dart';
import 'package:app_fire/screens/registroScreen.dart';
import 'package:material_ui/material_ui.dart';

//firebase con flutter
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(AppFire());
}

class AppFire extends StatelessWidget {
  const AppFire({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/guardar',

      routes: {
        '/': (context) => Loginscreen(),
        '/registro': (context) => Registroscreen(),
        '/guardar': (context) => Guardarscreen(),
        '/leer': (context) => Listascreen(),
      },
    );
  }
}
