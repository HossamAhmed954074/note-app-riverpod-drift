import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:note_app/core/database/daos/note_dao.dart';
import 'package:note_app/features/note/domain/models/note_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/database/db.dart';
part 'note_datasource.g.dart';
@riverpod
NoteDatasource noteDatasource(Ref ref) {
  return NoteDatasource(ref.watch(noteDaoProvider));
}

class NoteDatasource {
  NoteDao noteDao;
  NoteDatasource(this.noteDao);

  Future<List<NoteModel>> getAllNotes() async {
    return await noteDao.getAllNotes().then(
      (value) => value.map((e) => NoteModel.fromEntity(e)).toList(),
    );
  }

  Stream<List<NoteModel>> watchAllNotes() async* {
    yield* await (noteDao.watchAllNotes().map(
      (value) => value.map((e) => NoteModel.fromEntity(e)).toList(),
    )).asBroadcastStream();
  }

  Future<NoteModel?> getNoteById(int id) async {
    return await noteDao
        .getNoteById(id)
        .then((value) => NoteModel.fromEntity(value!));
  }

  Future<int> insertNote(NoteModel note) async {
    return await noteDao.insertNote(
      NoteTableCompanion.insert(
        title: note.title,
        content: note.content,
        createdAt: note.createdAt,
        updatedAt: note.updatedAt,
        color: note.color,
        isCompleted: Value(note.isCompleted),
      ),
    );
  }

  Future<bool> updateNote(NoteModel note) async {
    return await noteDao.updateNote(
      NoteTableCompanion(
        id: Value(note.id!),
        title: Value(note.title),
        content: Value(note.content),
        createdAt: Value(note.createdAt),
        updatedAt: Value(note.updatedAt),
        color: Value(note.color),
        isCompleted: Value(note.isCompleted),
      ),
    );
  }

  Future<int> deleteNote(int id) async {
    return await noteDao.deleteNote(id);
  }

  Future<int> deleteAllNotes() async {
    return await noteDao.deleteAllNotes();
  }

  Stream<List<NoteModel>> searchNotes(String query) {
    return noteDao
        .searchNotes(query)
        .map((value) => value.map((e) => NoteModel.fromEntity(e)).toList());
  }
}
