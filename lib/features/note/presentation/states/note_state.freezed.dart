// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'note_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoteState {

 bool get isLoading; String? get isError; List<NoteModel> get notes; Stream<List<NoteModel>>? get notesStream; List<NoteModel> get searchNotes;
/// Create a copy of NoteState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoteStateCopyWith<NoteState> get copyWith => _$NoteStateCopyWithImpl<NoteState>(this as NoteState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isError, isError) || other.isError == isError)&&const DeepCollectionEquality().equals(other.notes, notes)&&(identical(other.notesStream, notesStream) || other.notesStream == notesStream)&&const DeepCollectionEquality().equals(other.searchNotes, searchNotes));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,isError,const DeepCollectionEquality().hash(notes),notesStream,const DeepCollectionEquality().hash(searchNotes));

@override
String toString() {
  return 'NoteState(isLoading: $isLoading, isError: $isError, notes: $notes, notesStream: $notesStream, searchNotes: $searchNotes)';
}


}

/// @nodoc
abstract mixin class $NoteStateCopyWith<$Res>  {
  factory $NoteStateCopyWith(NoteState value, $Res Function(NoteState) _then) = _$NoteStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, String? isError, List<NoteModel> notes, Stream<List<NoteModel>>? notesStream, List<NoteModel> searchNotes
});




}
/// @nodoc
class _$NoteStateCopyWithImpl<$Res>
    implements $NoteStateCopyWith<$Res> {
  _$NoteStateCopyWithImpl(this._self, this._then);

  final NoteState _self;
  final $Res Function(NoteState) _then;

/// Create a copy of NoteState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? isError = freezed,Object? notes = null,Object? notesStream = freezed,Object? searchNotes = null,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isError: freezed == isError ? _self.isError : isError // ignore: cast_nullable_to_non_nullable
as String?,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as List<NoteModel>,notesStream: freezed == notesStream ? _self.notesStream : notesStream // ignore: cast_nullable_to_non_nullable
as Stream<List<NoteModel>>?,searchNotes: null == searchNotes ? _self.searchNotes : searchNotes // ignore: cast_nullable_to_non_nullable
as List<NoteModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [NoteState].
extension NoteStatePatterns on NoteState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoteModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoteModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoteModel value)  $default,){
final _that = this;
switch (_that) {
case _NoteModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoteModel value)?  $default,){
final _that = this;
switch (_that) {
case _NoteModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  String? isError,  List<NoteModel> notes,  Stream<List<NoteModel>>? notesStream,  List<NoteModel> searchNotes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoteModel() when $default != null:
return $default(_that.isLoading,_that.isError,_that.notes,_that.notesStream,_that.searchNotes);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  String? isError,  List<NoteModel> notes,  Stream<List<NoteModel>>? notesStream,  List<NoteModel> searchNotes)  $default,) {final _that = this;
switch (_that) {
case _NoteModel():
return $default(_that.isLoading,_that.isError,_that.notes,_that.notesStream,_that.searchNotes);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  String? isError,  List<NoteModel> notes,  Stream<List<NoteModel>>? notesStream,  List<NoteModel> searchNotes)?  $default,) {final _that = this;
switch (_that) {
case _NoteModel() when $default != null:
return $default(_that.isLoading,_that.isError,_that.notes,_that.notesStream,_that.searchNotes);case _:
  return null;

}
}

}

/// @nodoc


class _NoteModel implements NoteState {
   _NoteModel({this.isLoading = false, this.isError, final  List<NoteModel> notes = const [], this.notesStream, final  List<NoteModel> searchNotes = const []}): _notes = notes,_searchNotes = searchNotes;
  

@override@JsonKey() final  bool isLoading;
@override final  String? isError;
 final  List<NoteModel> _notes;
@override@JsonKey() List<NoteModel> get notes {
  if (_notes is EqualUnmodifiableListView) return _notes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notes);
}

@override final  Stream<List<NoteModel>>? notesStream;
 final  List<NoteModel> _searchNotes;
@override@JsonKey() List<NoteModel> get searchNotes {
  if (_searchNotes is EqualUnmodifiableListView) return _searchNotes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_searchNotes);
}


/// Create a copy of NoteState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoteModelCopyWith<_NoteModel> get copyWith => __$NoteModelCopyWithImpl<_NoteModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoteModel&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isError, isError) || other.isError == isError)&&const DeepCollectionEquality().equals(other._notes, _notes)&&(identical(other.notesStream, notesStream) || other.notesStream == notesStream)&&const DeepCollectionEquality().equals(other._searchNotes, _searchNotes));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,isError,const DeepCollectionEquality().hash(_notes),notesStream,const DeepCollectionEquality().hash(_searchNotes));

@override
String toString() {
  return 'NoteState(isLoading: $isLoading, isError: $isError, notes: $notes, notesStream: $notesStream, searchNotes: $searchNotes)';
}


}

/// @nodoc
abstract mixin class _$NoteModelCopyWith<$Res> implements $NoteStateCopyWith<$Res> {
  factory _$NoteModelCopyWith(_NoteModel value, $Res Function(_NoteModel) _then) = __$NoteModelCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, String? isError, List<NoteModel> notes, Stream<List<NoteModel>>? notesStream, List<NoteModel> searchNotes
});




}
/// @nodoc
class __$NoteModelCopyWithImpl<$Res>
    implements _$NoteModelCopyWith<$Res> {
  __$NoteModelCopyWithImpl(this._self, this._then);

  final _NoteModel _self;
  final $Res Function(_NoteModel) _then;

/// Create a copy of NoteState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? isError = freezed,Object? notes = null,Object? notesStream = freezed,Object? searchNotes = null,}) {
  return _then(_NoteModel(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isError: freezed == isError ? _self.isError : isError // ignore: cast_nullable_to_non_nullable
as String?,notes: null == notes ? _self._notes : notes // ignore: cast_nullable_to_non_nullable
as List<NoteModel>,notesStream: freezed == notesStream ? _self.notesStream : notesStream // ignore: cast_nullable_to_non_nullable
as Stream<List<NoteModel>>?,searchNotes: null == searchNotes ? _self._searchNotes : searchNotes // ignore: cast_nullable_to_non_nullable
as List<NoteModel>,
  ));
}


}

// dart format on
