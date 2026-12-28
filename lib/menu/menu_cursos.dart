import 'dart:io';

import 'package:studyhub/repositories/curso_repository.dart';
import 'package:studyhub/models/curso.dart';

class MenuCursos {
  final CursoRepository repositorio;

  MenuCursos(this.repositorio);

  Future<void> mostrar() async {
    var opcion = '';

    do {
      print('\n================================');
      print('       GESTIÓN DE CURSOS');
      print('================================');
      print('1. Registrar curso');
      print('2. Listar cursos');
      print('3. Buscar curso por ID');
      print('4. Buscar curso por nombre');
      print('5. Modificar curso');
      print('6. Eliminar curso');
      print('7. Filtrar cursos por duración mínima');
      print('0. Volver al menú principal');
      print('8. Ordenar cursos por duración');
      print('================================');

      stdout.write('Selecciona una opción: ');
      opcion = stdin.readLineSync() ?? '';

      switch (opcion) {
        case '1':
          stdout.write('Nombre del curso: ');
          final nombre = stdin.readLineSync() ?? '';

          stdout.write('Descripción del curso: ');
          final descripcion = stdin.readLineSync() ?? '';

          stdout.write('Duración en horas: ');
          final duracion = int.tryParse(stdin.readLineSync() ?? '');

          stdout.write('Máximo de estudiantes: ');
          final maxEstudiantes = int.tryParse(stdin.readLineSync() ?? '');

          if (nombre.trim().isEmpty ||
              duracion == null ||
              duracion <= 0 ||
              maxEstudiantes == null ||
              maxEstudiantes <= 0) {
            print('Datos no válidos. Revisa los campos introducidos.');
            break;
          }

          try {
            final curso = Curso(
              nombreCurso: nombre,
              descripcion: descripcion,
              duracion: duracion,
              maxEstudiantes: maxEstudiantes,
            );

            await repositorio.insertar(curso);
            print('Curso registrado correctamente.');
          } catch (e) {
            print('Error al registrar curso: $e');
          }
          break;

        case '2':
          try {
            final cursos = await repositorio.listar();

            if (cursos.isEmpty) {
              print('No hay cursos registrados.');
            } else {
              print('\n--- LISTADO DE CURSOS ---');

              for (final curso in cursos) {
                print(curso.descripcion());
              }
            }
          } catch (e) {
            print('Error al listar cursos: $e');
          }
          break;

        case '3':
          stdout.write('Introduce el ID del curso: ');
          final entradaId = stdin.readLineSync();
          final id = int.tryParse(entradaId ?? '');

          if (id == null || id <= 0) {
            print('ID no válido.');
            break;
          }

          try {
            final curso = await repositorio.obtenerPorId(id);

            if (curso == null) {
              print('No se encontró el curso.');
            } else {
              print('\n--- CURSO ENCONTRADO ---');
              print('ID: ${curso.id}');
              print('Nombre: ${curso.nombre}');
              print('Descripción: ${curso.descripcionCurso}');
              print('Duración: ${curso.duracion} horas');
              print('Máximo de estudiantes: ${curso.maxEstudiantes}');
            }
          } catch (e) {
            print('Error al buscar curso: $e');
          }
          break;

        case '4':
          stdout.write('Introduce el nombre del curso: ');
          final nombre = stdin.readLineSync() ?? '';

          if (nombre.trim().isEmpty) {
            print('El nombre no puede estar vacío.');
            break;
          }

          try {
            final cursos = await repositorio.buscarPorNombre(nombre.trim());

            if (cursos.isEmpty) {
              print('No se encontraron cursos.');
            } else {
              print('\n--- RESULTADOS DE BÚSQUEDA ---');

              for (final curso in cursos) {
                print('ID: ${curso.id} - ${curso.descripcion()}');
              }
            }
          } catch (e) {
            print('Error al buscar cursos: $e');
          }
          break;

        case '5':
          stdout.write('Introduce el ID del curso: ');
          final id = int.tryParse(stdin.readLineSync() ?? '');

          if (id == null || id <= 0) {
            print('ID no válido.');
            break;
          }

          try {
            final existente = await repositorio.obtenerPorId(id);

            if (existente == null) {
              print('No se encontró el curso.');
              break;
            }

            print('Curso actual: ${existente.nombre}');

            stdout.write('Nuevo nombre: ');
            final nombre = stdin.readLineSync() ?? '';

            stdout.write('Nueva descripción: ');
            final descripcion = stdin.readLineSync() ?? '';

            stdout.write('Nueva duración en horas: ');
            final duracion = int.tryParse(stdin.readLineSync() ?? '');

            stdout.write('Nuevo máximo de estudiantes: ');
            final maxEstudiantes = int.tryParse(stdin.readLineSync() ?? '');

            if (nombre.trim().isEmpty ||
                duracion == null ||
                duracion <= 0 ||
                maxEstudiantes == null ||
                maxEstudiantes <= 0) {
              print('Datos no válidos.');
              break;
            }

            final actualizado = Curso(
              id: id,
              nombreCurso: nombre,
              descripcion: descripcion,
              duracion: duracion,
              maxEstudiantes: maxEstudiantes,
            );

            await repositorio.actualizar(actualizado);

            print('Curso actualizado correctamente.');
          } catch (e) {
            print('Error al modificar curso: $e');
          }
          break;

        case '6':
          stdout.write('Introduce el ID del curso: ');
          final id = int.tryParse(stdin.readLineSync() ?? '');

          if (id == null || id <= 0) {
            print('ID no válido.');
            break;
          }

          try {
            final curso = await repositorio.obtenerPorId(id);

            if (curso == null) {
              print('No se encontró el curso.');
              break;
            }

            print('Curso: ${curso.nombre}');
            stdout.write('¿Seguro que deseas eliminarlo? (s/n): ');
            final confirmacion = stdin.readLineSync() ?? '';

            if (confirmacion.toLowerCase() == 's') {
              await repositorio.eliminar(id);
              print('Curso eliminado correctamente.');
            } else {
              print('Eliminación cancelada.');
            }
          } catch (e) {
            print('Error al eliminar curso: $e');
          }
          break;

        case '7':
          stdout.write('Duración mínima en horas: ');
          final horas = int.tryParse(stdin.readLineSync() ?? '');

          if (horas == null || horas <= 0) {
            print('Introduce una duración válida.');
            break;
          }

          try {
            final cursos = await repositorio.buscarPorDuracionMinima(horas);

            if (cursos.isEmpty) {
              print('No se encontraron cursos con esa duración.');
            } else {
              print('\n--- CURSOS FILTRADOS POR DURACIÓN ---');

              for (final curso in cursos) {
                print(curso.descripcion());
              }
            }
          } catch (e) {
            print('Error al filtrar cursos: $e');
          }
          break;
        case '8':
          stdout.write('Orden ascendente (a) o descendente (d): ');
          final orden = stdin.readLineSync()?.trim().toLowerCase();

          if (orden != 'a' && orden != 'd') {
            print('Introduce a o d.');
            break;
          }

          try {
            final cursos = await repositorio.listarPorDuracion(
              ascendente: orden == 'a',
            );

            if (cursos.isEmpty) {
              print('No hay cursos registrados.');
            } else {
              print('\n--- CURSOS ORDENADOS POR DURACIÓN ---');

              for (final curso in cursos) {
                print(curso.descripcion());
              }
            }
          } catch (e) {
            print('Error al ordenar cursos: $e');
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
