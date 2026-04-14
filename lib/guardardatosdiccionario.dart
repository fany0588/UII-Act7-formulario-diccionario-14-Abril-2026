import 'claseempleado.dart';
import 'diccionarioempleado.dart';

class GuardarDatosDiccionario {
  static int _nextId = 1;

  static void guardarEmpleado({
    required String nombre,
    required String puesto,
    required double salario,
  }) {
    Empleado nuevoEmpleado = Empleado(
      id: _nextId,
      nombre: nombre,
      puesto: puesto,
      salario: salario,
    );
    datosEmpleado[_nextId] = nuevoEmpleado;
    _nextId++;
  }
}
