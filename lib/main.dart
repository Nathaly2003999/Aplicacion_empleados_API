import 'package:flutter/material.dart';
import 'pages/lista_empleados.dart'; // Importa el archivo de tu lista

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Quita la etiqueta de 'debug'
      title: 'CRUD Empleados',
      theme: ThemeData(
        // Usamos tu preferencia de color rojo para el tema principal
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
        useMaterial3: true,
      ),
      // Aquí ponemos la lista como la página inicial
      home: ListaEmpleados(),
    );
  }
}