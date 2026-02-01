import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:note_app/core/database/db.dart';

part 'note_model.freezed.dart';

part 'note_model.g.dart';

@freezed
abstract class NoteModel with _$NoteModel {
  const factory NoteModel({
     int? id,
    required String title,
    required String content,
    required DateTime createdAt,
    required DateTime updatedAt,
    required int color,
    @Default(false) bool isCompleted,
  }) = _NoteModel;

  const NoteModel._();

  factory NoteModel.fromJson(Map<String, dynamic> json) =>
      _$NoteModelFromJson(json);

  factory NoteModel.fromEntity(NoteTableData entity) {
    return NoteModel(
      id: entity.id,
      title: entity.title,
      content: entity.content,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
      color: entity.color,
      isCompleted: entity.isCompleted,
    );
  }
}
