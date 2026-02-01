import '../models/note_model.dart';

abstract class NoteRepo {
  Future<List<NoteModel>> getAllNotes();

  Stream<List<NoteModel>> watchAllNotes();

  Future<NoteModel?> getNoteById(int id);

  Future<int> insertNote(NoteModel note);

  Future<bool> updateNote(NoteModel note);

  Future<int> deleteNote(int id);

  Future<int> deleteAllNotes();

  Stream<List<NoteModel>> searchNotes(String query);
}
