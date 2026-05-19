import 'dart:async';
import 'dart:convert';

import 'package:hive_ce/hive.dart';

import '../models/exercise_set.dart';
import 'exercise_set_repository.dart';

class HiveExerciseSetRepository implements ExerciseSetRepository {
  final Box<String> _box;
  final _controller = StreamController<List<ExerciseSet>>.broadcast();

  HiveExerciseSetRepository(this._box) {
    _box.watch().listen((_) => _emit());
  }

  void _emit() => _controller.add(_decodeAll());

  List<ExerciseSet> _decodeAll() => _box.values
      .map((json) => ExerciseSet.fromJson(jsonDecode(json) as Map<String, dynamic>))
      .toList();

  @override
  Future<List<ExerciseSet>> getAll() async => _decodeAll();

  @override
  Future<ExerciseSet?> getById(String id) async {
    final raw = _box.get(id);
    if (raw == null) return null;
    return ExerciseSet.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  @override
  Future<void> save(ExerciseSet set) async {
    await _box.put(set.id, jsonEncode(set.toJson()));
  }

  @override
  Future<void> delete(String id) async {
    await _box.delete(id);
  }

  @override
  Stream<List<ExerciseSet>> watchAll() async* {
    yield _decodeAll();
    yield* _controller.stream;
  }
}
