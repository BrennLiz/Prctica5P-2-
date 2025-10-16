import 'package:flutter/material.dart';
import 'package:practica5/widget/pagina2.dart';


/*class Pagina extends StatefulWidget {
  const Pagina({super.key});
  @override
  State<StatefulWidget> createState() {
    return Clase();
  }
}
class Clase extends State<Pagina>{
  final TextEditingController usuario = TextEditingController();
  final TextEditingController password = TextEditingController();

  void validar(){
    String u = usuario.text;
    String p = password.text;

    if(u.isNotEmpty || u.isNotEmpty){//si el usuario no estan vacio
      if(u == 'admin' && p == '12345'){
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Correcto')),
        );
        //print('Correcto');//consola
      }else{
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Usuario incorrecto')),
        );
      }
    }else{
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error, Datos vacios')),
      );
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Practica 5'),
        backgroundColor: const Color.fromARGB(255, 118, 75, 127),
      ),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Card(
          elevation: 50,
          shadowColor: Colors.deepPurple,
          margin: EdgeInsets.all(10),
          child: ListView(
            scrollDirection: Axis.horizontal,
            
              children: [
                SizedBox(
                  width: 200,
                  height: 200,
                  child: CircleAvatar(
                    backgroundImage: AssetImage('assets/usuario.png'),
                    radius: 50,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 15,right: 15),
                  child: TextField(
                    controller: usuario,
                    style: TextStyle(
                      fontSize: 18,
                      fontFamily: 'Arial Arrow',
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 15,right: 15),
                  child: TextField(
                    controller: password,
                    style: TextStyle(
                      fontSize: 18,
                      fontFamily: 'Arial Arrow',
                    ),
                  ),
                ),
                SizedBox(height: 20,),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: validar, 
                    child: Text('Aceptar')
                    ),
                )
              ],
            
          ),
        ),
      ),
    );
  }
}*/

class Pagina extends StatefulWidget {
  const Pagina({super.key});

  @override
  State<StatefulWidget> createState() {
    return _Pagina1State();
  }
}

class _Pagina1State extends State<Pagina> {
  final TextEditingController usuario = TextEditingController();
  final TextEditingController password = TextEditingController();

  void validar() {
    String u = usuario.text;
    String p = password.text;

    if (u.isNotEmpty && p.isNotEmpty) {
      if (u == 'admin' && p == '12345') {
        Navigator.push( //envio de datos por medio de ventanas
          context, 
          MaterialPageRoute(
            builder: (context) => Pagina2( //ventana a cambiarme
              usuario: u,// lo que se muestra en la otra ventana y es la que enviamos a ala pagina 2
            ),
            ),
          );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Usuario o contraseña incorrectos')),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Datos vacíos')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Practica 5'),
        backgroundColor: const Color.fromARGB(255, 110, 10, 163),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Card(
            elevation: 10,
            shadowColor: Colors.black,
            margin: const EdgeInsets.all(20),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: AssetImage('assets/usuario.png'),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: usuario,
                    decoration: const InputDecoration(
                      labelText: 'Usuario',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: password,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'Contraseña',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: validar,
                      child: const Text('Aceptar'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}