import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}


class _LoginScreenState extends State<LoginScreen> {


  TextEditingController usuario = TextEditingController();
  TextEditingController password = TextEditingController();


  String usuarioCorrecto = "agus";
  String passwordCorrecta = "1234";



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [


            TextField(
              controller: usuario,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Usuario",
              ),
            ),


            SizedBox(height: 20),


            TextField(
              controller: password,
              obscureText: true,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Contraseña",
              ),
            ),


            SizedBox(height: 20),


            ElevatedButton(
              onPressed: () {


                String user = usuario.text;
                String pass = password.text;

              if (usuario.text.isEmpty || password.text.isEmpty) {

                ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Por favor completa todos los campos")),
                );

              }
                else if (user == usuarioCorrecto && pass == passwordCorrecta) {


                  context.go('/home');
                  ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Contraseña corrrecta")),
                  );

                } else {



                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Error en login"))
                  );


                }


              },
              child: Text("Ingresar"),
            ),


            SizedBox(height: 20),



          ],
        ),
      ),
    );
  }
}
