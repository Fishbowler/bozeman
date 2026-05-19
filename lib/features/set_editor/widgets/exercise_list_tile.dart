import 'package:flutter/material.dart';

import '../../../data/models/exercise.dart';
import 'duration_picker.dart';

class ExerciseTile extends StatefulWidget {
  const ExerciseTile({
    super.key,
    required this.exercise,
    required this.onChanged,
    required this.onDelete,
  });

  final Exercise exercise;
  final ValueChanged<Exercise> onChanged;
  final VoidCallback onDelete;

  @override
  State<ExerciseTile> createState() => _ExerciseTileState();
}

class _ExerciseTileState extends State<ExerciseTile> {
  late final TextEditingController _labelCtrl;

  @override
  void initState() {
    super.initState();
    _labelCtrl = TextEditingController(text: widget.exercise.label);
    _labelCtrl.addListener(() {
      widget.onChanged(widget.exercise.copyWith(label: _labelCtrl.text));
    });
  }

  @override
  void dispose() {
    _labelCtrl.dispose();
    super.dispose();
  }

  String _formatDuration(int seconds) {
    final m = seconds ~/ 60;
    final s = seconds % 60;
    return '${m}m ${s.toString().padLeft(2, '0')}s';
  }

  @override
  Widget build(BuildContext context) {
    final ex = widget.exercise;
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 8, 4, 8),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: _labelCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Exercise name',
                      isDense: true,
                      border: OutlineInputBorder(),
                    ),
                    textCapitalization: TextCapitalization.sentences,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      // Duration button
                      OutlinedButton.icon(
                        icon: const Icon(Icons.timer_outlined, size: 16),
                        label: Text(_formatDuration(ex.durationSeconds)),
                        onPressed: () async {
                          final s = await showDurationPicker(
                            context,
                            initialSeconds: ex.durationSeconds,
                          );
                          if (s != null) {
                            widget.onChanged(ex.copyWith(durationSeconds: s));
                          }
                        },
                      ),
                      const SizedBox(width: 12),
                      // Parts stepper
                      const Text('Parts:'),
                      IconButton(
                        icon: const Icon(Icons.remove, size: 18),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                        onPressed: ex.parts > 1
                            ? () => widget.onChanged(
                                  ex.copyWith(parts: ex.parts - 1),
                                )
                            : null,
                      ),
                      Text(
                        '${ex.parts}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add, size: 18),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                        onPressed: ex.parts < 8
                            ? () => widget.onChanged(
                                  ex.copyWith(parts: ex.parts + 1),
                                )
                            : null,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Column(
              children: [
                IconButton(
                  icon: const Icon(Icons.delete_outline),
                  tooltip: 'Remove',
                  onPressed: widget.onDelete,
                ),
                const Icon(Icons.drag_handle, color: Colors.grey),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
