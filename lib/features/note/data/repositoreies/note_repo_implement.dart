
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:note_app/features/note/data/datasource/note_datasource.dart';
import 'package:note_app/features/note/domain/models/note_model.dart';
import 'package:note_app/features/note/domain/repositoreies/note_repo.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'note_repo_implement.g.dart';


@riverpod
NoteRepoImplement noteRepoImplement(Ref ref) {
  return NoteRepoImplement(ref.watch(noteDatasourceProvider));
}


class NoteRepoImplement extends NoteRepo {
  NoteDatasource noteDatasource;
  NoteRepoImplement(this.noteDatasource);

  @override
  Future<int> deleteAllNotes() async{
    return await noteDatasource.deleteAllNotes();
  }

  @override
  Future<int> deleteNote(int id) async {
    return await noteDatasource.deleteNote(id);
  }

  @override
  Future<List<NoteModel>> getAllNotes()async {
    return await noteDatasource.getAllNotes();
  }

  @override
  Future<NoteModel?> getNoteById(int id) async{
    return await noteDatasource.getNoteById(id);
  }

  @override
  Future<int> insertNote(NoteModel note) async {
    return await noteDatasource.insertNote(note);
  }

  @override
  Stream<List<NoteModel>> searchNotes(String query) async* {
    yield*  noteDatasource.searchNotes(query);
  }

  @override
  Future<bool> updateNote(NoteModel note) async {
     return await noteDatasource.updateNote(note);
  }

  @override
  Stream<List<NoteModel>> watchAllNotes()  async*{
    yield* noteDatasource.watchAllNotes();

  }

}