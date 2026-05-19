import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

import '../../data/models/exercise.dart';
import '../../data/models/exercise_set.dart';
import '../../data/providers/repository_providers.dart';
import '../../shared/widgets/confirm_dialog.dart';
import 'widgets/exercise_list_tile.dart';

class SetEditorScreen extends ConsumerStatefulWidget {
  const SetEditorScreen({super.key, required this.setId});
  final String setId;

  @override
  ConsumerState<SetEditorScreen> createState() => _SetEditorScreenState();
}

class _SetEditorScreenState extends ConsumerState<SetEditorScreen> {
  late final TextEditingController _labelCtrl;
  List<Exercise> _exercises = [];
  bool _loading = true;
  bool _dirty = false;
  ExerciseSet? _original;

  @override
  void initState() {
    super.initState();
    _labelCtrl = TextEditingController();
    _labelCtrl.addListener(() => setState(() => _dirty = true));
    _load();
  }

  Future<void> _load() async {
    final repo = ref.read(exerciseSetRepositoryProvider);
    ExerciseSet? set;
    if (widget.setId != 'new') {
      set = await repo.getById(widget.setId);
    }
    set ??= ExerciseSet(id: widget.setId, label: '');
    setState(() {
      _original = set;
      _labelCtrl.text = set!.label;
      _exercises = List.from(set.exercises);
      _loading = false;
      _dirty = false;
    });
  }

  @override
  void dispose() {
    _labelCtrl.dispose();
    super.dispose();
  }

  void _addExercise() {
    setState(() {
      _exercises = [
        ..._exercises,
        Exercise(
          id: const Uuid().v4(),
          label: '',
          durationSeconds: 60,
        ),
      ];
      _dirty = true;
    });
  }

  Future<void> _save() async {
    final label = _labelCtrl.text.trim();
    if (label.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a set name.')),
      );
      return;
    }
    final set = ExerciseSet(
      id: widget.setId == 'new' ? const Uuid().v4() : widget.setId,
      label: label,
      exercises: _exercises,
    );
    await ref.read(exerciseSetRepositoryProvider).save(set);
    if (mounted) context.pop();
  }

  Future<bool> _onWillPop() async {
    if (!_dirty) return true;
    return showConfirmDialog(
      context,
      title: 'Discard changes?',
      message: 'Your unsaved changes will be lost.',
      confirmLabel: 'Discard',
      destructive: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final shouldPop = await _onWillPop();
        if (shouldPop && context.mounted) context.pop();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            (_original?.label.isEmpty ?? true) ? 'New Set' : 'Edit Set',
          ),
          actions: [
            TextButton(
              onPressed: _save,
              child: const Text('Save'),
            ),
          ],
        ),
        body: _loading
            ? const Center(child: CircularProgressIndicator())
            : Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                    child: TextField(
                      controller: _labelCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Set name',
                        border: OutlineInputBorder(),
                      ),
                      textCapitalization: TextCapitalization.words,
                    ),
                  ),
                  Expanded(
                    child: _exercises.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text(
                                  'No exercises yet.',
                                  style: TextStyle(fontSize: 16),
                                ),
                                const SizedBox(height: 16),
                                FilledButton.icon(
                                  icon: const Icon(Icons.add),
                                  label: const Text('Add exercise'),
                                  onPressed: _addExercise,
                                ),
                              ],
                            ),
                          )
                        : ReorderableListView.builder(
                            padding: const EdgeInsets.only(bottom: 80),
                            itemCount: _exercises.length,
                            onReorderItem: (oldIndex, newIndex) {
                              setState(() {
                                final item = _exercises.removeAt(oldIndex);
                                _exercises.insert(newIndex, item);
                                _dirty = true;
                              });
                            },
                            itemBuilder: (context, i) {
                              final ex = _exercises[i];
                              return ExerciseTile(
                                key: ValueKey(ex.id),
                                exercise: ex,
                                onChanged: (updated) {
                                  setState(() {
                                    _exercises[i] = updated;
                                    _dirty = true;
                                  });
                                },
                                onDelete: () {
                                  setState(() {
                                    _exercises.removeAt(i);
                                    _dirty = true;
                                  });
                                },
                              );
                            },
                          ),
                  ),
                ],
              ),
        floatingActionButton: FloatingActionButton(
          tooltip: 'Add exercise',
          onPressed: _addExercise,
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
