import 'package:drift/drift.dart';
import 'package:note_app/core/database/db.dart';
import 'package:note_app/core/database/tables/note_table.dart';



import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:note_app/core/database/controllers/db_controller.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'note_dao.g.dart';

@riverpod
NoteDao noteDao(Ref ref) {
  return NoteDao(ref.watch(appDataBaseProvider));
}

@DriftAccessor(tables: [NoteTable])
class NoteDao extends DatabaseAccessor<AppDataBase> with _$NoteDaoMixin {
  NoteDao(super.db);

  // return all note
  Future<List<NoteTableData>> getAllNotes() async {
    return await select(noteTable).get();
  }

  // watch all notes by stream
  Stream<List<NoteTableData>> watchAllNotes() {
    return (select(noteTable)..orderBy([
          (t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc),
        ]))
        .watch();
  }

  // search notes by title or content
  Stream<List<NoteTableData>> searchNotes(String query) {
    return (select(noteTable)
          ..where(
            (tbl) => tbl.title.contains(query) | tbl.content.contains(query),
          )
          ..orderBy([
            (t) =>
                OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc),
          ]))
        .watch();
  }

  // get note by id
  Future<NoteTableData?> getNoteById(int id) async {
    return await (select(
      noteTable,
    )..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
  }

  // insert new note
  Future<int> insertNote(NoteTableCompanion note) async {
    return await into(noteTable).insert(note);
  }

  // update note
  Future<bool> updateNote(NoteTableCompanion note) async {
    return await update(noteTable).replace(note);
  }

  // delete note
  Future<int> deleteNote(int id) async {
    return await (delete(noteTable)..where((tbl) => tbl.id.equals(id))).go();
  }

  // delete all notes
  Future<int> deleteAllNotes() async {
    return await delete(noteTable).go();
  }
}
