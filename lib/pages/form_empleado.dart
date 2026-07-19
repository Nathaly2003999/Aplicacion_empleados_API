import 'package:flutter/material.dart';
import '../models/empleado_model.dart';
import '../services/api_service.dart';

class FormEmpleado extends StatefulWidget {
  const FormEmpleado({
    super.key,
    this.empleado,
  });

  final EmpleadoModel? empleado;

  @override
  State<FormEmpleado> createState() => _FormEmpleadoState();
}

class _FormEmpleadoState extends State<FormEmpleado> {
  final _nombreController = TextEditingController();
  final _cargoController = TextEditingController();
  bool _guardando = false;
  String _error = '';

  bool get _esEdicion => widget.empleado != null;

  @override
  void initState() {
    super.initState();
    if (_esEdicion) {
      _nombreController.text = widget.empleado!.nombre ?? '';
      _cargoController.text = widget.empleado!.cargo ?? '';
    }
  }

  Future<void> _guardarDatos() async {
    final nombre = _nombreController.text.trim();
    final cargo = _cargoController.text.trim();

    if (nombre.isEmpty || cargo.isEmpty) {
      setState(() => _error = 'Todos los campos son obligatorios');
      return;
    }

    setState(() {
      _guardando = true;
      _error = '';
    });

    try {
      final empleado = EmpleadoModel(
        id: widget.empleado?.id,
        nombre: nombre,
        cargo: cargo,
      );

      // Usamos tu ApiService para crear o actualizar
      if (_esEdicion) {
        // Nota: Si necesitas actualizar, recuerda agregar el método update a tu ApiService
        await ApiService.update(widget.empleado!.id!, empleado);
      } else {
        await ApiService.create(empleado);
      }

      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _guardando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_esEdicion ? 'Editar Empleado' : 'Agregar Empleado'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            TextField(
              controller: _nombreController,
              decoration: const InputDecoration(labelText: 'Nombre del Empleado'),
            ),
            TextField(
              controller: _cargoController,
              decoration: const InputDecoration(labelText: 'Cargo'),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _guardando ? null : _guardarDatos,
              child: _guardando
                  ? const CircularProgressIndicator(color: Colors.white)
                  : Text(_esEdicion ? 'Guardar cambios' : 'Guardar'),
            ),
            if (_error.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text(_error, style: const TextStyle(color: Colors.red)),
            ],
          ],
        ),
      ),
    );
  }
}