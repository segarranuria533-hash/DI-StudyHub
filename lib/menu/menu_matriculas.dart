import 'dart:io';

import 'package:studyhub/repositories/matricula_repository.dart';
import 'package:studyhub/models/matricula.dart';

class MenuMatriculas {
  final MatriculaRepository repositorio;

  MenuMatriculas(this.repositorio);

  Future<void> mostrar() async {
    var opcion = '';

    do {
      print('\n================================');
      print('      GESTIÓN DE MATRÍCULAS');
      print('================================');
      print('1. Registrar matrícula');
      print('2. Listar matrículas');
      print('3. Buscar matrícula por ID');
      print('4. Buscar por estudiante');
      print('5. Modificar matrícula');
      print('6. Eliminar matrícula');
      print('7. Listar matrículas con nombre del curso');
      print('8. Consultar total de matrículas');
      print('0. Volver al menú principal');
      print('================================');

      stdout.write('Selecciona una opción: ');
      opcion = stdin.readLineSync() ?? '';

      switch (opcion) {
        case '1':
          stdout.write('ID del estudiante: ');
          final estudianteId = int.tryParse(stdin.readLineSync() ?? '');

          stdout.write('ID del curso: ');
          final cursoId = int.tryParse(stdin.readLineSync() ?? '');

          if (estudianteId == null ||
              estudianteId <= 0 ||
              cursoId == null ||
              cursoId <= 0) {
            print('Los identificadores deben ser números positivos.');
            break;
          }

          try {
            final matricula = Matricula(
              estudianteId: estudianteId,
              cursoId: cursoId,
              fechaMatricula: DateTime.now(),
              estado: 'activa',
            );

            await repositorio.insertar(matricula);

            print('Matrícula registrada correctamente.');
          } catch (e) {
            print('Error al registrar matrícula: $e');
          }
          break;
        case '2':
          try {
            final matriculas = await repositorio.listar();

            if (matriculas.isEmpty) {
              print('No hay matrículas registradas.');
            } else {
              print('\n--- LISTADO DE MATRÍCULAS ---');

              for (final matricula in matriculas) {
                print('--------------------------------');
                print('ID: ${matricula.id}');
                print('Estudiante ID: ${matricula.estudianteId}');
                print('Curso ID: ${matricula.cursoId}');
                print('Fecha: ${matricula.fechaMatricula}');
                print('Estado: ${matricula.estado}');
              }
            }
          } catch (e) {
            print('Error al listar matrículas: $e');
          }
          break;
        case '3':
          stdout.write('Introduce el ID de la matrícula: ');
          final id = int.tryParse(stdin.readLineSync() ?? '');

          if (id == null || id <= 0) {
            print('ID no válido.');
            break;
          }

          try {
            final matricula = await repositorio.obtenerPorId(id);

            if (matricula == null) {
              print('No se encontró la matrícula.');
            } else {
              print('\n--- MATRÍCULA ENCONTRADA ---');
              print('ID: ${matricula.id}');
              print('Estudiante ID: ${matricula.estudianteId}');
              print('Curso ID: ${matricula.cursoId}');
              print('Fecha: ${matricula.fechaMatricula}');
              print('Estado: ${matricula.estado}');
            }
          } catch (e) {
            print('Error al buscar matrícula: $e');
          }
          break;
        case '4':
          stdout.write('Introduce el ID del estudiante: ');
          final estudianteId = int.tryParse(stdin.readLineSync() ?? '');

          if (estudianteId == null || estudianteId <= 0) {
            print('ID de estudiante no válido.');
            break;
          }

          try {
            final matriculas = await repositorio.buscarPorEstudiante(
              estudianteId,
            );

            if (matriculas.isEmpty) {
              print('Este estudiante no tiene matrículas.');
            } else {
              print('\n--- MATRÍCULAS DEL ESTUDIANTE ---');

              for (final matricula in matriculas) {
                print('--------------------------------');
                print('Matrícula ID: ${matricula.id}');
                print('Curso ID: ${matricula.cursoId}');
                print('Fecha: ${matricula.fechaMatricula}');
                print('Estado: ${matricula.estado}');
              }
            }
          } catch (e) {
            print('Error al buscar matrículas: $e');
          }
          break;
        case '5':
          stdout.write('Introduce el ID de la matrícula: ');
          final id = int.tryParse(stdin.readLineSync() ?? '');

          if (id == null || id <= 0) {
            print('ID no válido.');
            break;
          }

          try {
            final existente = await repositorio.obtenerPorId(id);

            if (existente == null) {
              print('No se encontró la matrícula.');
              break;
            }

            print('Estudiante actual: ${existente.estudianteId}');
            print('Curso actual: ${existente.cursoId}');
            print('Estado actual: ${existente.estado}');

            stdout.write('Nuevo ID del estudiante: ');
            final estudianteId = int.tryParse(stdin.readLineSync() ?? '');

            stdout.write('Nuevo ID del curso: ');
            final cursoId = int.tryParse(stdin.readLineSync() ?? '');

            stdout.write('Nuevo estado (activa, cancelada, finalizada): ');
            final estado = stdin.readLineSync() ?? '';

            if (estudianteId == null ||
                estudianteId <= 0 ||
                cursoId == null ||
                cursoId <= 0) {
              print('Los identificadores deben ser positivos.');
              break;
            }

            final actualizada = Matricula(
              id: id,
              estudianteId: estudianteId,
              cursoId: cursoId,
              fechaMatricula: existente.fechaMatricula,
              estado: estado,
            );

            await repositorio.actualizar(actualizada);

            print('Matrícula actualizada correctamente.');
          } catch (e) {
            print('Error al modificar matrícula: $e');
          }
          break;
        case '6':
          stdout.write('Introduce el ID de la matrícula: ');
          final id = int.tryParse(stdin.readLineSync() ?? '');

          if (id == null || id <= 0) {
            print('ID no válido.');
            break;
          }

          try {
            final matricula = await repositorio.obtenerPorId(id);

            if (matricula == null) {
              print('No se encontró la matrícula.');
              break;
            }

            print('Matrícula ID: ${matricula.id}');
            print('Estudiante ID: ${matricula.estudianteId}');
            print('Curso ID: ${matricula.cursoId}');
            print('Estado: ${matricula.estado}');

            stdout.write('¿Seguro que deseas eliminarla? (s/n): ');
            final confirmacion = stdin.readLineSync() ?? '';

            if (confirmacion.toLowerCase() == 's') {
              await repositorio.eliminar(id);
              print('Matrícula eliminada correctamente.');
            } else {
              print('Eliminación cancelada.');
            }
          } catch (e) {
            print('Error al eliminar matrícula: $e');
          }
          break;
        case '7':
          try {
            final matriculas = await repositorio.listarConCursos();

            if (matriculas.isEmpty) {
              print('No hay matrículas registradas.');
            } else {
              print('\n--- MATRÍCULAS Y CURSOS ---');

              for (final matricula in matriculas) {
                final curso = matricula['cursos'];

                print('--------------------------------');
                print('Matrícula ID: ${matricula['id']}');
                print('Estudiante ID: ${matricula['estudiante_id']}');
                print('Curso: ${curso?['nombre'] ?? 'No disponible'}');
                print('Estado: ${matricula['estado']}');
              }
            }
          } catch (e) {
            print('Error al consultar matrículas y cursos: $e');
          }
          break;
        case '8':
          try {
            final total = await repositorio.contarMatriculas();
            print('\n--- ESTADÍSTICA DE MATRÍCULAS ---');
            print('Total de matrículas registradas: $total');
          } catch (e) {
            print('Error al contar matrículas: $e');
          }
          break;
        case '0':
          print('Volviendo al menú principal...');
          break;
        default:
          print('Opción no válida. Inténtalo de nuevo.');
      }
    } while (opcion != '0');
  }
}
