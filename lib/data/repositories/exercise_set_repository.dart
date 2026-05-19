import '../models/exercise_set.dart';

abstract interface class ExerciseSetRepository {
  Future<List<ExerciseSet>> getAll();
  Future<ExerciseSet?> getById(String id);
  Future<void> save(ExerciseSet set);
  Future<void> delete(String id);
  Stream<List<ExerciseSet>> watchAll();
}
