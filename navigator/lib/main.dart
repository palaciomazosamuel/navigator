import 'package:flutter/material.dart';

void main() {
  runApp(MyApp()); // Inicia la aplicación
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Inicio(), // Primera pantalla
    );
  }
}

class Inicio extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Inicio")),
      body: Center(
        child: ElevatedButton(
          child: Text("Ir al Contador"),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Contador()),
            );
          },
        ),
      ),
    );
  }
}

class Contador extends StatefulWidget {
  @override
  _ContadorState createState() => _ContadorState();
}

class _ContadorState extends State<Contador> {
  int numero = 0; // empieza en 0

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Contador")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("$numero", style: TextStyle(fontSize: 40)),

            ElevatedButton(
              child: Text("Sumar 1"),
              onPressed: () {
                setState(() {
                  numero++; // aumenta el número
                });
              },
            ),

            ElevatedButton(
              child: Text("Volver al Inicio"),
              onPressed: () {
                Navigator.pop(context); // vuelve a la pantalla anterior
              },
            ),
          ],
        ),
      ),
    );
  }
}
