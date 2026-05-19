import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce/hive.dart';

import '../repositories/exercise_set_repository.dart';
import '../repositories/hive_exercise_set_repository.dart';

// Overridden in main.dart with the already-opened box.
final hiveBoxProvider = Provider<Box<String>>((ref) => throw UnimplementedError());

final exerciseSetRepositoryProvider = Provider<ExerciseSetRepository>((ref) {
  final box = ref.watch(hiveBoxProvider);
  return HiveExerciseSetRepository(box);
});
