// ignore_for_file: library_private_types_in_public_api, unused_element, prefer_const_constructors

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  // ignore: override_on_non_overriding_member
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Navigation Activity',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const VistaA(), // Pantalla inicial
    );
  }
}
// Vista A
class VistaA extends StatefulWidget {
  const VistaA({super.key});

  @override
  _VistaAState createState() => _VistaAState();
}

class _VistaAState extends State<VistaA> {
   // Controladores para los campos de texto
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    // Liberar recursos de los controladores
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
  // Función para validar credenciales
  void _validateEmailAndPassword(BuildContext context) {
    final email = emailController.text;
    final password = passwordController.text;
    if (email == "Usuario" && password == "12345") {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const VistaB()),
      );
    }else{
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Credenciales incorrectas'),
          duration: Duration(seconds: 2),
        ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login Page'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 250.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
            //TITULO
            const Text(
              'Flutter',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            //EMAIL
            const SizedBox(height: 40,),
            TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  hintText: 'Email',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email),
                ),
              ),
            //PASSWORD
            const SizedBox(height: 40,),
            TextField(
                controller: passwordController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Password',
                  hintText: 'Password',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.lock),
                ),
              ),
            //BOTON FORGOTTED PASSWORD
            const SizedBox(height: 20,),
            ElevatedButton(
              onPressed: () {
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(builder: (context) => const VistaB()),
                // );
              },
              child: const Text('Forgot Password'),
            ),
            //BOTON LOGIN
            const SizedBox(height: 20,),
            ElevatedButton(
              onPressed: () => _validateEmailAndPassword(context),
              child: const Text('Login'),
            ),
          ])

        )
      ),
    );
  }
}

// Vista B
class VistaB extends StatefulWidget {
  const VistaB({super.key});

  @override
  _VistaBState createState() => _VistaBState();
}

class _VistaBState extends State<VistaB> {

  var contador = 0;
  void _sumar(){
    setState(() {
      contador ++;
    });
  }
  void _restar(){
    setState(() {
      contador --;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login Page'),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0), 
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [ 
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 200.0),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white, // Color de fondo (opcional)
                    border: Border.all(
                      color: Colors.black, // Color del borde
                      width: 1.0,         // Ancho del borde
                    ),
                  ),
                  child: const Padding(
                    padding: EdgeInsets.all(20.0), // Espaciado horizontal (izquierda y derecha)
                      child: Text(
                        'Bienvenid@!',
                        style: TextStyle(fontSize: 25, fontWeight: FontWeight.normal),
                        textAlign: TextAlign.justify, // Opcional: Para justificar el texto
                      ),
                ),
                ),
                const SizedBox(height: 50, width: 100),
                Image.network(
                      'https://as01.epimg.net/epik/imagenes/2020/06/28/portada/1593345651_114487_1593345905_noticia_normal_recorte1.jpg', // Imagen desde URL
                  height: 350,
                  width: 350,
                  fit: BoxFit.cover,
                ),
                const SizedBox(height: 50, width: 200,),
                Container (
                  margin: const EdgeInsets.symmetric(horizontal: 200.0),
                  decoration: BoxDecoration(
                    color: Colors.white, // Color de fondo (opcional)
                    border: Border.all(
                      color: Colors.black, // Color del borde
                      width: 1.0,         // Ancho del borde
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(20.0), // Espaciado horizontal (izquierda y derecha)
                      child: Text(
                        '$contador',
                        style: TextStyle(fontSize: 25, fontWeight: FontWeight.normal),
                        textAlign: TextAlign.justify, // Opcional: Para justificar el texto
                      ),
                ),
                ),
                const SizedBox(height: 50, width: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: _sumar,
                      child: const Text('+'),
                    ),
                    ElevatedButton(
                      onPressed: _restar,
                      child: const Text('-'),
                    ),
                  ],
                ),
                const SizedBox(height: 20, width: 20),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text('Regresar a la Pantalla Anterior'),
                ),
              ],
            ),
          ),
        )
      ),
    );
  }
}