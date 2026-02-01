import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';

LazyDatabase openConnection() {
  return LazyDatabase(() async {
    // 1. Get the path on the main isolate (Platform Channels work best here)
    final dbFolder = await getDatabaseDirectory();
    final file = File('${dbFolder.path}/note_app.sqlite');

    // 2. Create the background connection
    // This spawns a separate Dart Isolate, opens the database there,
    // and returns a communication bridge (QueryExecutor) to the main thread.
    return NativeDatabase.createBackgroundConnection(file);
  });
}

Future<Directory> getDatabaseDirectory() async {
  if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
    // على الديسك توب: استخدم AppSupport لإخفاء ملفات النظام عن المستخدم
    return await getApplicationSupportDirectory();
  } else {
    // على الموبايل: استخدم Documents لضمان النسخ الاحتياطي السحابي
    return await getApplicationDocumentsDirectory();
  }
}
