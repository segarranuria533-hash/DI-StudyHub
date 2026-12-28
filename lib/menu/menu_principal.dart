import 'dart:io';

import 'package:studyhub/menu/menu_estudiantes.dart';
import 'package:studyhub/menu/menu_cursos.dart';
import 'package:studyhub/menu/menu_matriculas.dart';
import 'package:studyhub/menu/menu_calificaciones.dart';

class MenuPrincipal {
  final MenuEstudiantes menuEstudiantes;
  final MenuCursos menuCursos;
  final MenuMatriculas menuMatriculas;
  final MenuCalificaciones menuCalificaciones;
  MenuPrincipal(
    this.menuEstudiantes,
    this.menuCursos,
    this.menuMatriculas,
    this.menuCalificaciones,
  );
  Future<void> mostrar() async {
    var opcion = '';

    do {
      print('\n================================');
      print('          STUDYHUB');
      print('================================');
      print('1. Gestionar estudiantes');
      print('2. Gestionar cursos');
      print('3. Gestionar matrículas');
      print('4. Gestionar calificaciones');
      print('5. Consultar estadísticas');
      print('0. Salir');
      print('================================');
      stdout.write('Selecciona una opción: ');

      opcion = stdin.readLineSync() ?? '';

      switch (opcion) {
        case '1':
          await menuEstudiantes.mostrar();
          break;
        case '2':
          await menuCursos.mostrar();
          break;
        case '3':
          await menuMatriculas.mostrar();
          break;
        case '4':
          await menuCalificaciones.mostrar();
          break;
        case '5':
          print('Estadísticas pendientes.');
          break;
        case '0':
          print('Saliendo de StudyHub...');
          break;
        default:
          print('Opción no válida. Inténtalo de nuevo.');
      }
    } while (opcion != '0');
  }
}
