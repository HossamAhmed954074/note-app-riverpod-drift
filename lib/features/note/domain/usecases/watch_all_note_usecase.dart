

import '../models/note_model.dart';
import '../repositoreies/note_repo.dart';

class WatchAllNoteUsecase {
  NoteRepo noteRepo;

  WatchAllNoteUsecase(this.noteRepo);

  Stream<List<NoteModel>> call() {
    return noteRepo.watchAllNotes();
  }
}