import '../models/note_model.dart';
import '../repositoreies/note_repo.dart';

class InsertNoteUseCase {
  NoteRepo noteRepo;
  InsertNoteUseCase(this.noteRepo);

  Future<int> call(NoteModel note) async {
    return await noteRepo.insertNote(note);
  }
}
