import 'package:firebase_database/firebase_database.dart';
import 'package:material_ui/material_ui.dart';

class Listascreen extends StatelessWidget {
  const Listascreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(), body: lista());
  }
}

//LEER DESDE FIRIBASE

Future<List> leer() async {
  final snapshot = await FirebaseDatabase.instance.ref("dinosaurios/").get();

  if (!snapshot.exists) {
    return [];
  }

  return snapshot.children.map((dinosaurio) {
    final data = Map.from(dinosaurio.value as Map);

    return {
      'id': dinosaurio.key,
      'nombre': data['nombre'],
      'peso': data['peso'],
    };
  }).toList();
}

Widget lista() {
  return FutureBuilder(
    future: leer(),
    builder: (context, snapshot) {
      if (snapshot.hasData) {
        final data = snapshot.data!;

        return ListView.builder(
          itemCount: data.length,
          itemBuilder: (context, index) {
            final dinosaurio = data[index];

            return Card(
              child: ListTile(
                title: Text(dinosaurio['nombre']),
                trailing: Text(dinosaurio['peso'].toString()),
                onTap: () => eliminar(dinosaurio['id'], context),
              ),
            );
          },
        );
      } else {
        return CircularProgressIndicator();
      }
    },
  );
}

Future<void> eliminar(String id, BuildContext context) async {
  DatabaseReference ref = FirebaseDatabase.instance.ref("dinosaurios/$id");

  showDialog(
    context: context,
    builder: ((context) => AlertDialog(
      title: Text("Advertencia"),
      content: Text("Deseas eliminar este elemento?"),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text("No")),
        FilledButton.icon(
          onPressed: () async {
            await ref.remove();

            if (!context.mounted) return;

            final navigator = Navigator.of(context);
            navigator.pop();
            navigator.pushReplacementNamed('/leer');
          },
          label: Text("Si"),
          icon: Icon(Icons.delete),
        ),
      ],
    )),
  );
}
