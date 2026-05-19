// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'workout_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WorkoutState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkoutState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'WorkoutState()';
}


}

/// @nodoc
class $WorkoutStateCopyWith<$Res>  {
$WorkoutStateCopyWith(WorkoutState _, $Res Function(WorkoutState) __);
}


/// Adds pattern-matching-related methods to [WorkoutState].
extension WorkoutStatePatterns on WorkoutState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( WorkoutIdle value)?  idle,TResult Function( WorkoutCountdown value)?  countdown,TResult Function( WorkoutRunning value)?  running,TResult Function( WorkoutPaused value)?  paused,TResult Function( WorkoutCompleted value)?  completed,TResult Function( WorkoutStopped value)?  stopped,required TResult orElse(),}){
final _that = this;
switch (_that) {
case WorkoutIdle() when idle != null:
return idle(_that);case WorkoutCountdown() when countdown != null:
return countdown(_that);case WorkoutRunning() when running != null:
return running(_that);case WorkoutPaused() when paused != null:
return paused(_that);case WorkoutCompleted() when completed != null:
return completed(_that);case WorkoutStopped() when stopped != null:
return stopped(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( WorkoutIdle value)  idle,required TResult Function( WorkoutCountdown value)  countdown,required TResult Function( WorkoutRunning value)  running,required TResult Function( WorkoutPaused value)  paused,required TResult Function( WorkoutCompleted value)  completed,required TResult Function( WorkoutStopped value)  stopped,}){
final _that = this;
switch (_that) {
case WorkoutIdle():
return idle(_that);case WorkoutCountdown():
return countdown(_that);case WorkoutRunning():
return running(_that);case WorkoutPaused():
return paused(_that);case WorkoutCompleted():
return completed(_that);case WorkoutStopped():
return stopped(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( WorkoutIdle value)?  idle,TResult? Function( WorkoutCountdown value)?  countdown,TResult? Function( WorkoutRunning value)?  running,TResult? Function( WorkoutPaused value)?  paused,TResult? Function( WorkoutCompleted value)?  completed,TResult? Function( WorkoutStopped value)?  stopped,}){
final _that = this;
switch (_that) {
case WorkoutIdle() when idle != null:
return idle(_that);case WorkoutCountdown() when countdown != null:
return countdown(_that);case WorkoutRunning() when running != null:
return running(_that);case WorkoutPaused() when paused != null:
return paused(_that);case WorkoutCompleted() when completed != null:
return completed(_that);case WorkoutStopped() when stopped != null:
return stopped(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  idle,TResult Function( ExerciseSet set,  int secondsLeft)?  countdown,TResult Function( ExerciseSet set,  int exerciseIndex,  int elapsedInExercise,  int partIndex)?  running,TResult Function( ExerciseSet set,  int exerciseIndex,  int elapsedInExercise,  int partIndex)?  paused,TResult Function( ExerciseSet set)?  completed,TResult Function()?  stopped,required TResult orElse(),}) {final _that = this;
switch (_that) {
case WorkoutIdle() when idle != null:
return idle();case WorkoutCountdown() when countdown != null:
return countdown(_that.set,_that.secondsLeft);case WorkoutRunning() when running != null:
return running(_that.set,_that.exerciseIndex,_that.elapsedInExercise,_that.partIndex);case WorkoutPaused() when paused != null:
return paused(_that.set,_that.exerciseIndex,_that.elapsedInExercise,_that.partIndex);case WorkoutCompleted() when completed != null:
return completed(_that.set);case WorkoutStopped() when stopped != null:
return stopped();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  idle,required TResult Function( ExerciseSet set,  int secondsLeft)  countdown,required TResult Function( ExerciseSet set,  int exerciseIndex,  int elapsedInExercise,  int partIndex)  running,required TResult Function( ExerciseSet set,  int exerciseIndex,  int elapsedInExercise,  int partIndex)  paused,required TResult Function( ExerciseSet set)  completed,required TResult Function()  stopped,}) {final _that = this;
switch (_that) {
case WorkoutIdle():
return idle();case WorkoutCountdown():
return countdown(_that.set,_that.secondsLeft);case WorkoutRunning():
return running(_that.set,_that.exerciseIndex,_that.elapsedInExercise,_that.partIndex);case WorkoutPaused():
return paused(_that.set,_that.exerciseIndex,_that.elapsedInExercise,_that.partIndex);case WorkoutCompleted():
return completed(_that.set);case WorkoutStopped():
return stopped();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  idle,TResult? Function( ExerciseSet set,  int secondsLeft)?  countdown,TResult? Function( ExerciseSet set,  int exerciseIndex,  int elapsedInExercise,  int partIndex)?  running,TResult? Function( ExerciseSet set,  int exerciseIndex,  int elapsedInExercise,  int partIndex)?  paused,TResult? Function( ExerciseSet set)?  completed,TResult? Function()?  stopped,}) {final _that = this;
switch (_that) {
case WorkoutIdle() when idle != null:
return idle();case WorkoutCountdown() when countdown != null:
return countdown(_that.set,_that.secondsLeft);case WorkoutRunning() when running != null:
return running(_that.set,_that.exerciseIndex,_that.elapsedInExercise,_that.partIndex);case WorkoutPaused() when paused != null:
return paused(_that.set,_that.exerciseIndex,_that.elapsedInExercise,_that.partIndex);case WorkoutCompleted() when completed != null:
return completed(_that.set);case WorkoutStopped() when stopped != null:
return stopped();case _:
  return null;

}
}

}

/// @nodoc


class WorkoutIdle extends WorkoutState {
  const WorkoutIdle(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkoutIdle);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'WorkoutState.idle()';
}


}




/// @nodoc


class WorkoutCountdown extends WorkoutState {
  const WorkoutCountdown({required this.set, required this.secondsLeft}): super._();
  

 final  ExerciseSet set;
 final  int secondsLeft;

/// Create a copy of WorkoutState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkoutCountdownCopyWith<WorkoutCountdown> get copyWith => _$WorkoutCountdownCopyWithImpl<WorkoutCountdown>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkoutCountdown&&(identical(other.set, set) || other.set == set)&&(identical(other.secondsLeft, secondsLeft) || other.secondsLeft == secondsLeft));
}


@override
int get hashCode => Object.hash(runtimeType,set,secondsLeft);

@override
String toString() {
  return 'WorkoutState.countdown(set: $set, secondsLeft: $secondsLeft)';
}


}

/// @nodoc
abstract mixin class $WorkoutCountdownCopyWith<$Res> implements $WorkoutStateCopyWith<$Res> {
  factory $WorkoutCountdownCopyWith(WorkoutCountdown value, $Res Function(WorkoutCountdown) _then) = _$WorkoutCountdownCopyWithImpl;
@useResult
$Res call({
 ExerciseSet set, int secondsLeft
});


$ExerciseSetCopyWith<$Res> get set;

}
/// @nodoc
class _$WorkoutCountdownCopyWithImpl<$Res>
    implements $WorkoutCountdownCopyWith<$Res> {
  _$WorkoutCountdownCopyWithImpl(this._self, this._then);

  final WorkoutCountdown _self;
  final $Res Function(WorkoutCountdown) _then;

/// Create a copy of WorkoutState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? set = null,Object? secondsLeft = null,}) {
  return _then(WorkoutCountdown(
set: null == set ? _self.set : set // ignore: cast_nullable_to_non_nullable
as ExerciseSet,secondsLeft: null == secondsLeft ? _self.secondsLeft : secondsLeft // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of WorkoutState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExerciseSetCopyWith<$Res> get set {
  
  return $ExerciseSetCopyWith<$Res>(_self.set, (value) {
    return _then(_self.copyWith(set: value));
  });
}
}

/// @nodoc


class WorkoutRunning extends WorkoutState {
  const WorkoutRunning({required this.set, required this.exerciseIndex, required this.elapsedInExercise, required this.partIndex}): super._();
  

 final  ExerciseSet set;
 final  int exerciseIndex;
 final  int elapsedInExercise;
 final  int partIndex;

/// Create a copy of WorkoutState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkoutRunningCopyWith<WorkoutRunning> get copyWith => _$WorkoutRunningCopyWithImpl<WorkoutRunning>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkoutRunning&&(identical(other.set, set) || other.set == set)&&(identical(other.exerciseIndex, exerciseIndex) || other.exerciseIndex == exerciseIndex)&&(identical(other.elapsedInExercise, elapsedInExercise) || other.elapsedInExercise == elapsedInExercise)&&(identical(other.partIndex, partIndex) || other.partIndex == partIndex));
}


@override
int get hashCode => Object.hash(runtimeType,set,exerciseIndex,elapsedInExercise,partIndex);

@override
String toString() {
  return 'WorkoutState.running(set: $set, exerciseIndex: $exerciseIndex, elapsedInExercise: $elapsedInExercise, partIndex: $partIndex)';
}


}

/// @nodoc
abstract mixin class $WorkoutRunningCopyWith<$Res> implements $WorkoutStateCopyWith<$Res> {
  factory $WorkoutRunningCopyWith(WorkoutRunning value, $Res Function(WorkoutRunning) _then) = _$WorkoutRunningCopyWithImpl;
@useResult
$Res call({
 ExerciseSet set, int exerciseIndex, int elapsedInExercise, int partIndex
});


$ExerciseSetCopyWith<$Res> get set;

}
/// @nodoc
class _$WorkoutRunningCopyWithImpl<$Res>
    implements $WorkoutRunningCopyWith<$Res> {
  _$WorkoutRunningCopyWithImpl(this._self, this._then);

  final WorkoutRunning _self;
  final $Res Function(WorkoutRunning) _then;

/// Create a copy of WorkoutState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? set = null,Object? exerciseIndex = null,Object? elapsedInExercise = null,Object? partIndex = null,}) {
  return _then(WorkoutRunning(
set: null == set ? _self.set : set // ignore: cast_nullable_to_non_nullable
as ExerciseSet,exerciseIndex: null == exerciseIndex ? _self.exerciseIndex : exerciseIndex // ignore: cast_nullable_to_non_nullable
as int,elapsedInExercise: null == elapsedInExercise ? _self.elapsedInExercise : elapsedInExercise // ignore: cast_nullable_to_non_nullable
as int,partIndex: null == partIndex ? _self.partIndex : partIndex // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of WorkoutState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExerciseSetCopyWith<$Res> get set {
  
  return $ExerciseSetCopyWith<$Res>(_self.set, (value) {
    return _then(_self.copyWith(set: value));
  });
}
}

/// @nodoc


class WorkoutPaused extends WorkoutState {
  const WorkoutPaused({required this.set, required this.exerciseIndex, required this.elapsedInExercise, required this.partIndex}): super._();
  

 final  ExerciseSet set;
 final  int exerciseIndex;
 final  int elapsedInExercise;
 final  int partIndex;

/// Create a copy of WorkoutState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkoutPausedCopyWith<WorkoutPaused> get copyWith => _$WorkoutPausedCopyWithImpl<WorkoutPaused>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkoutPaused&&(identical(other.set, set) || other.set == set)&&(identical(other.exerciseIndex, exerciseIndex) || other.exerciseIndex == exerciseIndex)&&(identical(other.elapsedInExercise, elapsedInExercise) || other.elapsedInExercise == elapsedInExercise)&&(identical(other.partIndex, partIndex) || other.partIndex == partIndex));
}


@override
int get hashCode => Object.hash(runtimeType,set,exerciseIndex,elapsedInExercise,partIndex);

@override
String toString() {
  return 'WorkoutState.paused(set: $set, exerciseIndex: $exerciseIndex, elapsedInExercise: $elapsedInExercise, partIndex: $partIndex)';
}


}

/// @nodoc
abstract mixin class $WorkoutPausedCopyWith<$Res> implements $WorkoutStateCopyWith<$Res> {
  factory $WorkoutPausedCopyWith(WorkoutPaused value, $Res Function(WorkoutPaused) _then) = _$WorkoutPausedCopyWithImpl;
@useResult
$Res call({
 ExerciseSet set, int exerciseIndex, int elapsedInExercise, int partIndex
});


$ExerciseSetCopyWith<$Res> get set;

}
/// @nodoc
class _$WorkoutPausedCopyWithImpl<$Res>
    implements $WorkoutPausedCopyWith<$Res> {
  _$WorkoutPausedCopyWithImpl(this._self, this._then);

  final WorkoutPaused _self;
  final $Res Function(WorkoutPaused) _then;

/// Create a copy of WorkoutState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? set = null,Object? exerciseIndex = null,Object? elapsedInExercise = null,Object? partIndex = null,}) {
  return _then(WorkoutPaused(
set: null == set ? _self.set : set // ignore: cast_nullable_to_non_nullable
as ExerciseSet,exerciseIndex: null == exerciseIndex ? _self.exerciseIndex : exerciseIndex // ignore: cast_nullable_to_non_nullable
as int,elapsedInExercise: null == elapsedInExercise ? _self.elapsedInExercise : elapsedInExercise // ignore: cast_nullable_to_non_nullable
as int,partIndex: null == partIndex ? _self.partIndex : partIndex // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of WorkoutState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExerciseSetCopyWith<$Res> get set {
  
  return $ExerciseSetCopyWith<$Res>(_self.set, (value) {
    return _then(_self.copyWith(set: value));
  });
}
}

/// @nodoc


class WorkoutCompleted extends WorkoutState {
  const WorkoutCompleted({required this.set}): super._();
  

 final  ExerciseSet set;

/// Create a copy of WorkoutState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkoutCompletedCopyWith<WorkoutCompleted> get copyWith => _$WorkoutCompletedCopyWithImpl<WorkoutCompleted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkoutCompleted&&(identical(other.set, set) || other.set == set));
}


@override
int get hashCode => Object.hash(runtimeType,set);

@override
String toString() {
  return 'WorkoutState.completed(set: $set)';
}


}

/// @nodoc
abstract mixin class $WorkoutCompletedCopyWith<$Res> implements $WorkoutStateCopyWith<$Res> {
  factory $WorkoutCompletedCopyWith(WorkoutCompleted value, $Res Function(WorkoutCompleted) _then) = _$WorkoutCompletedCopyWithImpl;
@useResult
$Res call({
 ExerciseSet set
});


$ExerciseSetCopyWith<$Res> get set;

}
/// @nodoc
class _$WorkoutCompletedCopyWithImpl<$Res>
    implements $WorkoutCompletedCopyWith<$Res> {
  _$WorkoutCompletedCopyWithImpl(this._self, this._then);

  final WorkoutCompleted _self;
  final $Res Function(WorkoutCompleted) _then;

/// Create a copy of WorkoutState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? set = null,}) {
  return _then(WorkoutCompleted(
set: null == set ? _self.set : set // ignore: cast_nullable_to_non_nullable
as ExerciseSet,
  ));
}

/// Create a copy of WorkoutState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExerciseSetCopyWith<$Res> get set {
  
  return $ExerciseSetCopyWith<$Res>(_self.set, (value) {
    return _then(_self.copyWith(set: value));
  });
}
}

/// @nodoc


class WorkoutStopped extends WorkoutState {
  const WorkoutStopped(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkoutStopped);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'WorkoutState.stopped()';
}


}




// dart format on
