import 'dart:async';

import 'package:flutter_tts/flutter_tts.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../../core/audio/audio_service.dart';
import '../../data/providers/repository_providers.dart';
import 'workout_state.dart';

part 'workout_notifier.g.dart';

@riverpod
class WorkoutNotifier extends _$WorkoutNotifier {
  Timer? _timer;
  FlutterTts? _tts;

  @override
  WorkoutState build(String setId) {
    ref.onDispose(_cleanup);
    _initTts();
    return const WorkoutState.idle();
  }

  Future<void> _initTts() async {
    _tts = FlutterTts();
    await _tts!.setLanguage('en-GB');
    await _tts!.setSpeechRate(1.0);
    await _tts!.setPitch(1.3);
  }

  Future<void> start() async {
    final set = await ref.read(exerciseSetRepositoryProvider).getById(setId);
    if (set == null || set.exercises.isEmpty) return;

    await WakelockPlus.enable();
    state = WorkoutState.countdown(set: set, secondsLeft: 3);
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _onTick());
  }

  void pause() {
    final s = state;
    if (s is WorkoutRunning) {
      state = WorkoutState.paused(
        set: s.set,
        exerciseIndex: s.exerciseIndex,
        elapsedInExercise: s.elapsedInExercise,
        partIndex: s.partIndex,
      );
    }
  }

  void resume() {
    final s = state;
    if (s is WorkoutPaused) {
      state = WorkoutState.running(
        set: s.set,
        exerciseIndex: s.exerciseIndex,
        elapsedInExercise: s.elapsedInExercise,
        partIndex: s.partIndex,
      );
    }
  }

  void stop() {
    _cleanup();
    state = const WorkoutState.stopped();
  }

  void _onTick() {
    final s = state;

    if (s is WorkoutCountdown) {
      if (s.secondsLeft > 1) {
        state = WorkoutState.countdown(set: s.set, secondsLeft: s.secondsLeft - 1);
      } else {
        _speak(s.set.exercises.first.label);
        state = WorkoutState.running(
          set: s.set,
          exerciseIndex: 0,
          elapsedInExercise: 0,
          partIndex: 0,
        );
      }
      return;
    }

    if (s is WorkoutPaused) return;

    if (s is WorkoutRunning) {
      final newElapsed = s.elapsedInExercise + 1;
      final exercise = s.currentExercise;
      final boundaries = s.partBoundaries;

      final boundaryIndex = boundaries.indexOf(newElapsed);
      if (boundaryIndex >= 0) {
        _audio.playMidBeep();
        state = WorkoutState.running(
          set: s.set,
          exerciseIndex: s.exerciseIndex,
          elapsedInExercise: newElapsed,
          partIndex: boundaryIndex + 1,
        );
        return;
      }

      if (newElapsed >= exercise.durationSeconds) {
        final nextIndex = s.exerciseIndex + 1;
        if (nextIndex >= s.set.exercises.length) {
          _audio.playSetComplete();
          _cleanup();
          state = WorkoutState.completed(set: s.set);
        } else {
          _audio.playEndBeep();
          _speak(s.set.exercises[nextIndex].label);
          state = WorkoutState.running(
            set: s.set,
            exerciseIndex: nextIndex,
            elapsedInExercise: 0,
            partIndex: 0,
          );
        }
        return;
      }

      state = WorkoutState.running(
        set: s.set,
        exerciseIndex: s.exerciseIndex,
        elapsedInExercise: newElapsed,
        partIndex: s.partIndex,
      );
    }
  }

  AudioService get _audio => ref.read(audioServiceProvider);

  void _speak(String text) {
    if (text.trim().isEmpty) return;
    _tts?.speak(text);
  }

  void _cleanup() {
    _timer?.cancel();
    _timer = null;
    WakelockPlus.disable();
  }
}
