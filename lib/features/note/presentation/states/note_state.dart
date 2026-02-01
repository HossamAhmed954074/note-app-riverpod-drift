import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/models/note_model.dart';

part 'note_state.freezed.dart';

@freezed
abstract class NoteState with _$NoteState {
   factory NoteState({
    @Default(false) bool isLoading,
    String? isError,
    @Default([]) List<NoteModel> notes,
    Stream<List<NoteModel>>? notesStream,
    @Default([]) List<NoteModel> searchNotes,
  }) = _NoteModel;
}
