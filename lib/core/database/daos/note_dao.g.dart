// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'note_dao.dart';

// ignore_for_file: type=lint
mixin _$NoteDaoMixin on DatabaseAccessor<AppDataBase> {
  $NoteTableTable get noteTable => attachedDatabase.noteTable;
}

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$noteDaoHash() => r'7eb50b9a5f1aaab97ac3880c665cfff652bee004';

/// See also [noteDao].
@ProviderFor(noteDao)
final noteDaoProvider = AutoDisposeProvider<NoteDao>.internal(
  noteDao,
  name: r'noteDaoProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$noteDaoHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef NoteDaoRef = AutoDisposeProviderRef<NoteDao>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
