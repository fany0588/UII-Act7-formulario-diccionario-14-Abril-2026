import 'dart:io';

void main() async {
  print('\n' + '=' * 50);
  print('🤖 AGENTE AUTOMATIZADO GITHUB (DART) 🤖');
  print('=' * 50 + '\n');

  // Verificar si Git está instalado
  if (!await _isGitInstalled()) {
    print('❌ Error: Git no está instalado o no está en el PATH del sistema.');
    return;
  }

  // 1. Solicitar enlace GitHub
  String? repoLink;
  while (repoLink == null || repoLink.isEmpty) {
    stdout.write('🔗 Introduce el link de tu repositorio en GitHub:\n(Ej. https://github.com/usuario/repo.git)\nLink: ');
    repoLink = stdin.readLineSync()?.trim();
  }

  // 2. Solicitar mensaje de commit
  stdout.write('\n📝 Introduce el mensaje del commit (Presiona Enter para "Primer commit"): ');
  String? commitMessage = stdin.readLineSync()?.trim();
  if (commitMessage == null || commitMessage.isEmpty) {
    commitMessage = 'Primer commit';
  }

  // 3. Solicitar la rama
  stdout.write('\n🌿 Introduce la rama destino (Presiona Enter para "main"): ');
  String? branchName = stdin.readLineSync()?.trim();
  if (branchName == null || branchName.isEmpty) {
    branchName = 'main';
  }

  print('\n🚀 Iniciando el proceso para Guardar el Proyecto...');
  print('-' * 50);

  // Comando 1: Init (ignorará si ya existe)
  await _ejecutarComando('git', ['init'], '👉 Inicializando repositorio local...');

  // Comando 2: Add
  await _ejecutarComando('git', ['add', '.'], '👉 Agregando archivos al staging...');

  // Comando 3: Commit
  // ignoreError: true porque si no hay cambios, git arroja error pero no debemos detener el flujo.
  await _ejecutarComando('git', ['commit', '-m', commitMessage], '👉 Confirmando cambios (commit)...', ignoreError: true);

  // Comando 4: Branch
  await _ejecutarComando('git', ['branch', '-M', branchName], '👉 Estableciendo la rama a "$branchName"...');

  // Comando 5: Remote (Removemos origin por si ya existía para evitar errores, luego agregamos)
  await Process.run('git', ['remote', 'remove', 'origin']); // Ignora silencio si no existe
  await _ejecutarComando('git', ['remote', 'add', 'origin', repoLink], '👉 Vinculando el repositorio remoto...');

  // Comando 6: Push
  print('👉 Sincronizando (buscando subir a GitHub)... Esto puede tomar unos segundos...');
  var resultPush = await Process.run('git', ['push', '-u', 'origin', branchName]);

  print('-' * 50);
  if (resultPush.exitCode == 0) {
    print('✅ ¡ÉXITO TOTAL!');
    print('Tu proyecto fue guardado exitosamente.');
    print('🌐 Puedes verlo entrando a: $repoLink');
  } else {
    print('❌ Ocurrió un error al subir a GitHub:');
    print(resultPush.stderr);
    
    // Analizar problema común
    String error = resultPush.stderr.toString();
    if (error.contains('403') || error.contains('Authentication failed')) {
      print('\n💡 Consejo: Tienes un problema de autenticación. GitHub ya no soporta contraseñas, requiere un "Personal Access Token" (PAT).');
    } else if (error.contains('not found')) {
      print('\n💡 Consejo: Asegúrate de que el repositorio en GitHub YA FUE CREADO y que el enlace está escrito correctamente.');
    } else if (error.contains('fetch first') || error.contains('non-fast-forward')) {
      print('\n💡 Consejo: El repositorio de GitHub ya contenía archivos (como un README, u otros commits). Usa "git pull" antes o fuerza el push si estás seguro (git push -f).');
    }
  }
}

Future<bool> _isGitInstalled() async {
  try {
    var result = await Process.run('git', ['--version']);
    return result.exitCode == 0;
  } catch (e) {
    return false;
  }
}

Future<void> _ejecutarComando(String comando, List<String> args, String mensaje, {bool ignoreError = false}) async {
  print(mensaje);
  var resultado = await Process.run(comando, args);
  if (resultado.exitCode != 0 && !ignoreError) {
    if (resultado.stderr.toString().isNotEmpty) {
      if (!resultado.stderr.toString().contains('nothing to commit')) {
        print('   [Aviso]: ${resultado.stderr.toString().trim()}');
      }
    }
  }
}
