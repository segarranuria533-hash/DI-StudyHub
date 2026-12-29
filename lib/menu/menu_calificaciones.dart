import 'dart:io';

import 'package:studyhub/repositories/calificacion_repository.dart';
import 'package:studyhub/models/calificacion.dart';

class MenuCalificaciones {
  final CalificacionRepository repositorio;

  MenuCalificaciones(this.repositorio);

  Future<void> mostrar() async {
    var opcion = '';

    do {
      print('\n================================');
      print('    GESTIÓN DE CALIFICACIONES');
      print('================================');
      print('1. Registrar calificación');
      print('2. Listar calificaciones');
      print('3. Buscar calificación por ID');
      print('4. Buscar por matrícula');
      print('5. Modificar calificación');
      print('6. Eliminar calificación');
      print('7. Buscar por nota mínima');
      print('8. Buscar por matrícula y nota mínima');
      print('9. Calcular nota media');
      print('10. Calcular porcentaje de aprobados');
      print('11. Calcular media ponderada');
      print('12. Consultar estado de una matrícula');
      print('13. Mostrar clasificación de estudiantes');

      print('0. Volver al menú principal');
      print('================================');

      stdout.write('Selecciona una opción: ');
      opcion = stdin.readLineSync() ?? '';

      switch (opcion) {
        case '1':
          stdout.write('ID de la matrícula: ');
          final matriculaId = int.tryParse(stdin.readLineSync() ?? '');

          stdout.write('Nombre de la evaluación: ');
          final nombre = stdin.readLineSync() ?? '';

          stdout.write('Nota (0-10): ');
          final nota = double.tryParse(stdin.readLineSync() ?? '');

          stdout.write('Ponderación (0-100): ');
          final ponderacion = double.tryParse(stdin.readLineSync() ?? '');

          if (matriculaId == null ||
              matriculaId <= 0 ||
              nombre.trim().isEmpty ||
              nota == null ||
              ponderacion == null) {
            print('Datos incorrectos. Revisa los valores.');
            break;
          }

          try {
            final calificacion = Calificacion(
              matriculaId: matriculaId,
              nombreEvaluacion: nombre,
              nota: nota,
              ponderacion: ponderacion,
            );

            await repositorio.insertar(calificacion);
            print('CALIFICACIÓN REGISTRADA CORRECTAMENTE.');
          } catch (e) {
            print('Error al registrar calificación: $e');
          }
          break;

        case '2':
          try {
            final calificaciones = await repositorio.listar();

            print('\n--- LISTADO DE CALIFICACIONES ---');

            if (calificaciones.isEmpty) {
              print('No hay calificaciones registradas.');
            }

            for (final c in calificaciones) {
              print('--------------------------------');
              print('ID: ${c.id}');
              print('Matrícula ID: ${c.matriculaId}');
              print('Evaluación: ${c.nombreEvaluacion}');
              print('Nota: ${c.nota}');
              print('Ponderación: ${c.ponderacion}%');
            }
          } catch (e) {
            print('Error al listar calificaciones: $e');
          }
          break;

        case '3':
          stdout.write('Introduce el ID de la calificación: ');
          final id = int.tryParse(stdin.readLineSync() ?? '');

          if (id == null || id <= 0) {
            print('ID no válido.');
            break;
          }

          try {
            final c = await repositorio.obtenerPorId(id);

            if (c == null) {
              print('No se encontró la calificación.');
            } else {
              print('\n--- CALIFICACIÓN ENCONTRADA ---');
              print('ID: ${c.id}');
              print('Matrícula ID: ${c.matriculaId}');
              print('Evaluación: ${c.nombreEvaluacion}');
              print('Nota: ${c.nota}');
              print('Ponderación: ${c.ponderacion}%');
            }
          } catch (e) {
            print('Error al buscar calificación: $e');
          }
          break;

        case '4':
          stdout.write('ID de la matrícula: ');
          final matriculaId = int.tryParse(stdin.readLineSync() ?? '');

          if (matriculaId == null || matriculaId <= 0) {
            print('ID de matrícula no válido.');
            break;
          }

          try {
            final resultados = await repositorio.buscarPorMatricula(
              matriculaId,
            );

            print('\n--- CALIFICACIONES DE LA MATRÍCULA ---');

            if (resultados.isEmpty) {
              print('No hay calificaciones para esta matrícula.');
            }

            for (final c in resultados) {
              print('ID: ${c.id} | ${c.nombreEvaluacion} | Nota: ${c.nota}');
            }
          } catch (e) {
            print('Error al buscar por matrícula: $e');
          }
          break;

        case '5':
          stdout.write('ID de la calificación que deseas modificar: ');
          final id = int.tryParse(stdin.readLineSync() ?? '');

          if (id == null || id <= 0) {
            print('ID no válido.');
            break;
          }

          try {
            final existente = await repositorio.obtenerPorId(id);

            if (existente == null) {
              print('No se encontró la calificación.');
              break;
            }

            print('Evaluación actual: ${existente.nombreEvaluacion}');
            print('Nota actual: ${existente.nota}');
            print('Ponderación actual: ${existente.ponderacion}');

            stdout.write('Nuevo ID de matrícula: ');
            final matriculaId = int.tryParse(stdin.readLineSync() ?? '');

            stdout.write('Nuevo nombre de evaluación: ');
            final nombre = stdin.readLineSync() ?? '';

            stdout.write('Nueva nota: ');
            final nota = double.tryParse(stdin.readLineSync() ?? '');

            stdout.write('Nueva ponderación: ');
            final ponderacion = double.tryParse(stdin.readLineSync() ?? '');

            if (matriculaId == null ||
                matriculaId <= 0 ||
                nombre.trim().isEmpty ||
                nota == null ||
                ponderacion == null) {
              print('Datos incorrectos.');
              break;
            }

            final actualizada = Calificacion(
              id: id,
              matriculaId: matriculaId,
              nombreEvaluacion: nombre,
              nota: nota,
              ponderacion: ponderacion,
            );

            await repositorio.actualizar(actualizada);
            print('CALIFICACIÓN MODIFICADA CORRECTAMENTE.');
          } catch (e) {
            print('Error al modificar calificación: $e');
          }
          break;

        case '6':
          stdout.write('ID de la calificación que deseas eliminar: ');
          final id = int.tryParse(stdin.readLineSync() ?? '');

          if (id == null || id <= 0) {
            print('ID no válido.');
            break;
          }

          try {
            final existente = await repositorio.obtenerPorId(id);

            if (existente == null) {
              print('No se encontró la calificación.');
              break;
            }

            print('Evaluación: ${existente.nombreEvaluacion}');
            stdout.write('¿Confirmas la eliminación? (s/n): ');
            final confirmacion = (stdin.readLineSync() ?? '').toLowerCase();

            if (confirmacion == 's') {
              await repositorio.eliminar(id);
              print('CALIFICACIÓN ELIMINADA.');
            } else {
              print('Eliminación cancelada.');
            }
          } catch (e) {
            print('Error al eliminar calificación: $e');
          }
          break;

        case '7':
          stdout.write('Introduce la nota mínima: ');
          final nota = double.tryParse(stdin.readLineSync() ?? '');

          if (nota == null || nota < 0 || nota > 10) {
            print('Introduce una nota entre 0 y 10.');
            break;
          }

          try {
            final resultados = await repositorio.buscarPorNotaMinima(nota);

            print('\n--- CALIFICACIONES ENCONTRADAS ---');

            if (resultados.isEmpty) {
              print('No hay calificaciones con esa nota mínima.');
            }

            for (final c in resultados) {
              print('${c.nombreEvaluacion}: ${c.nota}');
            }
          } catch (e) {
            print('Error al filtrar calificaciones: $e');
          }
          break;
        case '8':
          stdout.write('Introduce el ID de la matrícula: ');
          final matriculaId = int.tryParse(stdin.readLineSync() ?? '');

          stdout.write('Introduce la nota mínima: ');
          final notaMinima = double.tryParse(
            (stdin.readLineSync() ?? '').replaceAll(',', '.'),
          );

          if (matriculaId == null ||
              matriculaId <= 0 ||
              notaMinima == null ||
              notaMinima < 0 ||
              notaMinima > 10) {
            print('Introduce una matrícula y una nota válidas.');
            break;
          }

          try {
            final calificaciones = await repositorio
                .buscarPorMatriculaYNotaMinima(matriculaId, notaMinima);

            if (calificaciones.isEmpty) {
              print('No hay calificaciones que cumplan ambos criterios.');
            } else {
              print('\n--- CALIFICACIONES FILTRADAS ---');

              for (final calificacion in calificaciones) {
                print('--------------------------------');
                print('ID: ${calificacion.id}');
                print('Evaluación: ${calificacion.nombreEvaluacion}');
                print('Nota: ${calificacion.nota}');
                print('Matrícula: ${calificacion.matriculaId}');
              }
            }
          } catch (e) {
            print('Error al realizar la búsqueda: $e');
          }
          break;
        case '9':
          try {
            final media = await repositorio.calcularNotaMedia();

            print('\n--- ESTADÍSTICA DE CALIFICACIONES ---');
            print('Nota media: ${media.toStringAsFixed(2)}');
          } catch (e) {
            print('Error al calcular la nota media: $e');
          }
          break;
        case '10':
          try {
            final porcentaje = await repositorio.calcularPorcentajeAprobados();
            print('\n--- ESTADÍSTICA DE APROBADOS ---');
            print('Porcentaje de aprobados: ${porcentaje.toStringAsFixed(2)}%');
          } catch (e) {
            print('Error al calcular el porcentaje de aprobados: $e');
          }
          break;

        case '11':
          stdout.write('Introduce el ID de la matrícula: ');
          final matriculaId = int.tryParse(stdin.readLineSync() ?? '');

          if (matriculaId == null || matriculaId <= 0) {
            print('ID de matrícula no válido.');
            break;
          }

          try {
            final media = await repositorio.calcularMediaPonderada(matriculaId);

            print('\n--- MEDIA PONDERADA ---');
            print('Matrícula: $matriculaId');
            print('Media ponderada: ${media.toStringAsFixed(2)}');
          } catch (e) {
            print('Error al calcular la media ponderada: $e');
          }
          break;

        case '12':
          stdout.write('Introduce el ID de la matrícula: ');
          final matriculaId = int.tryParse(stdin.readLineSync() ?? '');

          if (matriculaId == null || matriculaId <= 0) {
            print('ID de matrícula no válido.');
            break;
          }

          try {
            final estado = await repositorio.determinarEstado(matriculaId);

            print('\n--- ESTADO ACADÉMICO ---');
            print('Matrícula: $matriculaId');
            print('Resultado: $estado');
          } catch (e) {
            print('Error al consultar el estado: $e');
          }
          break;

        case '13':
          try {
            final clasificacion = await repositorio.generarClasificacion();

            print('\n--- CLASIFICACIÓN DE ESTUDIANTES ---');

            if (clasificacion.isEmpty) {
              print('No hay estudiantes para mostrar.');
            }

            for (var i = 0; i < clasificacion.length; i++) {
              final estudiante = clasificacion[i];

              print('------------------------------');
              print('${i + 1}. ${estudiante['estudiante']}');
              print(
                'Media: ${(estudiante['media'] as double).toStringAsFixed(2)}',
              );
              print('Estado: ${estudiante['estado']}');
            }
          } catch (e) {
            print('Error al generar la clasificación: $e');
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
