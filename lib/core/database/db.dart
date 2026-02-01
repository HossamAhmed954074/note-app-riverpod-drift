import 'package:drift/drift.dart';
import 'package:note_app/core/database/tables/note_table.dart';
import 'daos/note_dao.dart';
import 'db_connection.dart';

part 'db.g.dart';

@DriftDatabase(tables: [NoteTable], daos: [NoteDao])
class AppDataBase extends _$AppDataBase {
  AppDataBase() : super(openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
      },
      onUpgrade: (Migrator m, int from, int to) async {},
    );
  }
}
