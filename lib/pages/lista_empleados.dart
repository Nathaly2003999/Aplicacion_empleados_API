import 'package:flutter/material.dart';
import '../models/empleado_model.dart';
import '../services/api_service.dart';
import 'detalle_empleado.dart';
import 'form_empleado.dart';

class ListaEmpleados extends StatefulWidget {
  @override
  _ListaEmpleadosState createState() => _ListaEmpleadosState();
}

class _ListaEmpleadosState extends State<ListaEmpleados> {
  late Future<List<EmpleadoModel>> _listaEmpleados;

  @override
  void initState() {
    super.initState();
    _cargarDatos();
  }

  void _cargarDatos() {
    setState(() {
      _listaEmpleados = ApiService.getAll().then((lista) => lista.reversed.toList());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA), // Fondo gris claro muy profesional
      appBar: AppBar(
        title: const Text("Gestión de Personal", 
            style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.2, color: Colors.black)),
        elevation: 0,
        backgroundColor: Colors.white,
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.black,
        onPressed: () async {
          await Navigator.push(context, MaterialPageRoute(builder: (_) => FormEmpleado()));
          _cargarDatos();
        },
        label: const Text("AGREGAR", style: TextStyle(letterSpacing: 2, fontWeight: FontWeight.bold)),
        icon: const Icon(Icons.add_circle_outline),
      ),
      body: FutureBuilder<List<EmpleadoModel>>(
        future: _listaEmpleados,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) 
            return const Center(child: CircularProgressIndicator(color: Colors.red));
          if (snapshot.hasError) return Center(child: Text("Error al cargar: ${snapshot.error}"));
          
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              final emp = snapshot.data![index];
              return Container(
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Colors.red.withOpacity(0.3), width: 2),
                  boxShadow: [
                    BoxShadow(color: Colors.red.withOpacity(0.05), blurRadius: 20, offset: const Offset(0, 10)),
                  ],
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.red.shade50,
                      child: Text(emp.nombre![0].toUpperCase(), 
                          style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: InkWell(
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetalleEmpleado(empleado: emp))),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(emp.nombre!, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                            Text(emp.cargo!, style: TextStyle(color: Colors.grey.shade600)),
                          ],
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.edit_note, color: Colors.blueGrey), 
                      onPressed: () async {
                        await Navigator.push(context, MaterialPageRoute(builder: (_) => FormEmpleado(empleado: emp)));
                        _cargarDatos();
                      }
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_forever, color: Colors.red), 
                      onPressed: () => _confirmarEliminar(emp)
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  void _confirmarEliminar(EmpleadoModel emp) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Eliminar Empleado"),
        content: Text("¿Seguro que deseas eliminar a ${emp.nombre}?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancelar")),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
            onPressed: () async {
              await ApiService.delete(emp.id!);
              Navigator.pop(context);
              _cargarDatos();
            },
            child: const Text("Eliminar"),
          ),
        ],
      ),
    );
  }
}