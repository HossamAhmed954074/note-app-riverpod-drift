import 'package:note_app/features/note/domain/models/note_model.dart';
import 'package:note_app/features/note/domain/usecases/get_all_notes_usecase.dart';
import 'package:note_app/features/note/domain/usecases/insert_note_usecase.dart';
import 'package:note_app/features/note/presentation/states/note_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/repositoreies/note_repo_implement.dart';
import '../../domain/usecases/watch_all_note_usecase.dart';

part 'note_provieder.g.dart';

@riverpod
class NoteProvieder extends _$NoteProvieder {
  @override
  NoteState build() {
    state =  NoteState();
    fetchAllNotes();
    watchAllNotes();
    return state;
  }

  // ferch all notes
  Future<void> fetchAllNotes() async {
    state = state.copyWith(isLoading: true);
    final notes = await GetAllNotesUseCase(
      ref.watch(noteRepoImplementProvider),
    ).call();
    state = state.copyWith(notes: notes, isLoading: false);
  }

  // watch all notes
  Stream<List<NoteModel>> watchAllNotes() {
    state = state.copyWith(isLoading: true);
    final notes = WatchAllNoteUsecase(
      ref.watch(noteRepoImplementProvider),
    ).call();
    state = state.copyWith(isLoading: false, notesStream: notes);
    return state.notesStream!;
  }

  // insert note
  Future<void> insertNote(NoteModel note) async {
    state = state.copyWith(isLoading: true);
    await InsertNoteUseCase(ref.watch(noteRepoImplementProvider)).call(note);
    fetchAllNotes();
    state = state.copyWith(isLoading: false);
  }
}
