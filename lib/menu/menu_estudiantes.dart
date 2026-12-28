import 'dart:io';

import 'package:studyhub/models/estudiante.dart';
import 'package:studyhub/repositories/estudiante_repository.dart';

class MenuEstudiantes {
  final EstudianteRepository repositorio;

  MenuEstudiantes(this.repositorio);

  Future<void> mostrar() async {
    var opcion = '';

    do {
      print('\n================================');
      print('      GESTIÓN DE ESTUDIANTES');
      print('================================');
      print('1. Registrar estudiante');
      print('2. Listar estudiantes');
      print('3. Buscar estudiante por ID');
      print('4. Buscar estudiante por nombre');
      print('5. Modificar estudiante');
      print('6. Eliminar estudiante');
      print('0. Volver al menú principal');
      print('================================');

      stdout.write('Selecciona una opción: ');
      opcion = stdin.readLineSync() ?? '';

      switch (opcion) {
        case '1':
          stdout.write('Nombre: ');
          final nombre = stdin.readLineSync() ?? '';

          stdout.write('Apellido: ');
          final apellido = stdin.readLineSync() ?? '';

          stdout.write('Email: ');
          final email = stdin.readLineSync() ?? '';

          try {
            final estudiante = Estudiante(
              nombre: nombre,
              apellido: apellido,
              email: email,
              fechaAlta: DateTime.now(),
            );

            await repositorio.insertar(estudiante);
            print('Estudiante registrado correctamente.');
          } catch (e) {
            print('Error al registrar estudiante: $e');
          }
          break;
        case '2':
          try {
            final estudiantes = await repositorio.listar();

            print('\n--- LISTADO DE ESTUDIANTES ---');

            if (estudiantes.isEmpty) {
              print('No hay estudiantes registrados.');
            } else {
              for (final estudiante in estudiantes) {
                print(estudiante.descripcion());
              }
            }
          } catch (e) {
            print('Error al listar estudiantes: $e');
          }
          break;

        case '3':
          stdout.write('Introduce el ID del estudiante: ');
          final entradaId = stdin.readLineSync();
          final id = int.tryParse(entradaId ?? '');

          if (id == null || id <= 0) {
            print('Error: introduce un ID válido.');
            break;
          }

          try {
            final estudiante = await repositorio.obtenerPorId(id);

            if (estudiante == null) {
              print('No se encontró ningún estudiante.');
            } else {
              print('\n--- ESTUDIANTE ENCONTRADO ---');
              print(estudiante.descripcion());
            }
          } catch (e) {
            print('Error al buscar estudiante: $e');
          }
          break;

        case '4':
          stdout.write('Introduce el nombre que deseas buscar: ');
          final nombre = stdin.readLineSync()?.trim() ?? '';

          if (nombre.isEmpty) {
            print('Error: el nombre no puede estar vacío.');
            break;
          }

          try {
            final estudiantes = await repositorio.buscarPorNombre(nombre);

            if (estudiantes.isEmpty) {
              print('No se encontraron estudiantes.');
            } else {
              print('\n--- RESULTADOS DE BÚSQUEDA ---');

              for (final estudiante in estudiantes) {
                print(estudiante.descripcion());
              }
            }
          } catch (e) {
            print('Error al buscar estudiantes: $e');
          }
          break;

        case '5':
          stdout.write('Introduce el ID del estudiante: ');
          final entradaId = stdin.readLineSync();
          final id = int.tryParse(entradaId ?? '');

          if (id == null || id <= 0) {
            print('ID no válido.');
            break;
          }

          try {
            final existente = await repositorio.obtenerPorId(id);

            if (existente == null) {
              print('No se encontró el estudiante.');
              break;
            }

            stdout.write('Nuevo nombre: ');
            final nombre = stdin.readLineSync() ?? '';

            stdout.write('Nuevo apellido: ');
            final apellido = stdin.readLineSync() ?? '';

            stdout.write('Nuevo email: ');
            final email = stdin.readLineSync() ?? '';

            final actualizado = Estudiante(
              id: id,
              nombre: nombre,
              apellido: apellido,
              email: email,
              fechaAlta: existente.fechaAlta,
            );

            await repositorio.actualizar(actualizado);

            print('Estudiante actualizado correctamente.');
          } catch (e) {
            print('Error al modificar estudiante: $e');
          }
          break;

        case '6':
          stdout.write('Introduce el ID del estudiante que quieres eliminar: ');
          final entradaId = stdin.readLineSync();
          final id = int.tryParse(entradaId ?? '');

          if (id == null || id <= 0) {
            print('ID no válido.');
            break;
          }

          try {
            final existente = await repositorio.obtenerPorId(id);

            if (existente == null) {
              print('No se encontró el estudiante.');
              break;
            }

            print('Estudiante encontrado: ${existente.descripcion()}');
            stdout.write('¿Seguro que quieres eliminarlo? (s/n): ');
            final confirmacion = stdin.readLineSync()?.toLowerCase();

            if (confirmacion == 's') {
              await repositorio.eliminar(id);
              print('Estudiante eliminado correctamente.');
            } else {
              print('Eliminación cancelada.');
            }
          } catch (e) {
            print('Error al eliminar estudiante: $e');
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
