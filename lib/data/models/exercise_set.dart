import 'package:freezed_annotation/freezed_annotation.dart';
import 'exercise.dart';

part 'exercise_set.freezed.dart';
part 'exercise_set.g.dart';

@freezed
abstract class ExerciseSet with _$ExerciseSet {
  const ExerciseSet._();

  const factory ExerciseSet({
    required String id,
    required String label,
    @Default([]) List<Exercise> exercises,
  }) = _ExerciseSet;

  factory ExerciseSet.fromJson(Map<String, dynamic> json) =>
      _$ExerciseSetFromJson(json);

  int get totalDurationSeconds =>
      exercises.fold(0, (sum, e) => sum + e.durationSeconds);
}
