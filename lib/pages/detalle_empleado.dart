import 'package:flutter/material.dart';
import '../models/empleado_model.dart';
import '../services/api_service.dart';

class DetalleEmpleado extends StatefulWidget {
  final EmpleadoModel empleado;
  DetalleEmpleado({required this.empleado});

  @override
  _DetalleEmpleadoState createState() => _DetalleEmpleadoState();
}

class _DetalleEmpleadoState extends State<DetalleEmpleado> {
  late Future<List<dynamic>> _listaHorarios;

  @override
  void initState() {
    super.initState();
    _listaHorarios = ApiService.getHorarios(widget.empleado.id!);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text("Detalle de Empleado", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Header con info del empleado
          Container(
            padding: const EdgeInsets.all(24),
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
            ),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.red.shade50,
                  child: Text(widget.empleado.nombre![0].toUpperCase(), 
                      style: const TextStyle(fontSize: 32, color: Colors.red, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(height: 16),
                Text(widget.empleado.nombre!, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                Text(widget.empleado.cargo!, style: const TextStyle(fontSize: 18, color: Colors.grey)),
              ],
            ),
          ),
          
          const Padding(
            padding: EdgeInsets.all(20.0),
            child: Text("Horarios y Funciones", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ),

          // Lista de Horarios
          Expanded(
            child: FutureBuilder<List<dynamic>>(
              future: _listaHorarios,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) 
                  return const Center(child: CircularProgressIndicator(color: Colors.red));
                if (!snapshot.hasData || snapshot.data!.isEmpty) 
                  return const Center(child: Text("No tiene horarios asignados"));
                
                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: snapshot.data!.length,
                  itemBuilder: (context, index) {
                    final h = snapshot.data![index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(color: Colors.red.withOpacity(0.2)),
                      ),
                      child: ListTile(
                        leading: const Icon(Icons.access_time, color: Colors.red),
                        title: Text(h['funcion_principal'] ?? 'Sin función', 
                            style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text("${h['dia_semana']} | ${h['hora_entrada']} - ${h['hora_salida']}"),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}