import 'package:note_app/features/note/domain/repositoreies/note_repo.dart';

import '../models/note_model.dart';

class GetAllNotesUseCase {
  NoteRepo noteRepo;
  GetAllNotesUseCase(this.noteRepo);
  Future<List<NoteModel>> call() async {
    return await noteRepo.getAllNotes();
  }
}
