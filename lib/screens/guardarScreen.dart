import 'package:app_fire/main.dart';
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


      ElevatedButton(onPressed: () => guardar(id.text, nombre.text, peso.text), child: Text("Guardar")),
    ],);
}

Future<void> guardar(String id, String nombre, String peso) async {
  try{
  await supabase
    .from('dinosaurio')
    .insert(
      {
        'id': id,
        'nombre': nombre, 
        'peso': double.parse(peso)
      });
  }catch (e) {
    debugPrint(e.toString());
  }
}
