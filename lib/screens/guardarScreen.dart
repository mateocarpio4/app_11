import 'package:firebase_database/firebase_database.dart';
import 'package:material_ui/material_ui.dart';

class Guardarscreen extends StatelessWidget{
  const Guardarscreen({super.key});

  @override
  Widget build (BuildContext context){
    return Scaffold(
      appBar: AppBar(),
      body: formulario2(),

    );
  }
}

Widget formulario2(){
  TextEditingController id = TextEditingController();
  TextEditingController nombre = TextEditingController();
  TextEditingController peso = TextEditingController();

  return Column( 
    children: [
      TextField(controller: id,),
      TextField(controller: nombre,),
      TextField(controller: peso,),


      ElevatedButton(onPressed: ()=> guardar(id.text, nombre.text, peso.text), child: Text("Guardar")),
    ],);
}

Future<void> guardar(id, nombre, peso) async {
  final clave = id.trim();
  if (clave.isEmpty || clave.contains('/')) return;
  DatabaseReference ref = FirebaseDatabase.instance.ref("dinosaurios/$clave");

await ref.set({
  "nombre": nombre,
  "peso": double.parse(peso)
});
}
