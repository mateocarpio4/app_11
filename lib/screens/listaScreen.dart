import 'package:material_ui/material_ui.dart';

class Listascreen extends StatelessWidget{
  const Listascreen({super.key});

  @override
  Widget build (BuildContext context){
    return Scaffold(
      appBar: AppBar(),
      body: lista(),
    );
  }
}

Future <List> leer() async {
  return [];
}


Widget lista (){
  return FutureBuilder(future: leer(), builder: (context, snapshot){
    if (snapshot.hasData){
      final data = snapshot.data!;


      return ListView.builder(itemCount: data.length, itemBuilder: (context, index){
        final dinosaurio = data[index];

        return ListTile(
          title: Text(dinosaurio['nombre']),
        );
      });
    }else {
      return CircularProgressIndicator();
    }
  });
}
