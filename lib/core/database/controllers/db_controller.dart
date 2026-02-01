
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../db.dart';

part 'db_controller.g.dart';

@Riverpod(keepAlive: true)
AppDataBase appDataBase(Ref ref) {
  final db = AppDataBase();
  ref.onDispose(() => db.close());
  return db;
}

