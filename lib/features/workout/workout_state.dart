import 'package:freezed_annotation/freezed_annotation.dart';

import '../../data/models/exercise.dart';
import '../../data/models/exercise_set.dart';

part 'workout_state.freezed.dart';

@freezed
sealed class WorkoutState with _$WorkoutState {
  const WorkoutState._();

  const factory WorkoutState.idle() = WorkoutIdle;

  const factory WorkoutState.countdown({
    required ExerciseSet set,
    required int secondsLeft,
  }) = WorkoutCountdown;

  const factory WorkoutState.running({
    required ExerciseSet set,
    required int exerciseIndex,
    required int elapsedInExercise,
    required int partIndex,
  }) = WorkoutRunning;

  const factory WorkoutState.paused({
    required ExerciseSet set,
    required int exerciseIndex,
    required int elapsedInExercise,
    required int partIndex,
  }) = WorkoutPaused;

  const factory WorkoutState.completed({
    required ExerciseSet set,
  }) = WorkoutCompleted;

  const factory WorkoutState.stopped() = WorkoutStopped;
}

// Helper extensions for running/paused states
extension WorkoutActiveExt on WorkoutRunning {
  Exercise get currentExercise => set.exercises[exerciseIndex];

  int get remainingInExercise => currentExercise.durationSeconds - elapsedInExercise;

  int get totalRemaining {
    final inCurrent = remainingInExercise;
    final subsequent = set.exercises
        .skip(exerciseIndex + 1)
        .fold(0, (sum, e) => sum + e.durationSeconds);
    return inCurrent + subsequent;
  }

  double get progressFraction =>
      elapsedInExercise / currentExercise.durationSeconds;

  int get currentPartDisplay => partIndex + 1;

  List<int> get partBoundaries {
    final d = currentExercise.durationSeconds;
    final n = currentExercise.parts;
    if (n <= 1) return [];
    return List.generate(n - 1, (i) => (d * (i + 1)) ~/ n);
  }
}

extension WorkoutPausedExt on WorkoutPaused {
  Exercise get currentExercise => set.exercises[exerciseIndex];

  int get remainingInExercise => currentExercise.durationSeconds - elapsedInExercise;

  int get totalRemaining {
    final inCurrent = remainingInExercise;
    final subsequent = set.exercises
        .skip(exerciseIndex + 1)
        .fold(0, (sum, e) => sum + e.durationSeconds);
    return inCurrent + subsequent;
  }

  double get progressFraction =>
      elapsedInExercise / currentExercise.durationSeconds;

  int get currentPartDisplay => partIndex + 1;
}
