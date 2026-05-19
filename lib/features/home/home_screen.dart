import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/models/exercise_set.dart';
import '../../data/providers/repository_providers.dart';
import '../../shared/widgets/confirm_dialog.dart';

final _setsProvider = StreamProvider<List<ExerciseSet>>((ref) {
  return ref.watch(exerciseSetRepositoryProvider).watchAll();
});

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final setsAsync = ref.watch(_setsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bozeman'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            tooltip: 'Settings',
            onPressed: () => context.push('/settings'),
          ),
        ],
      ),
      body: setsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (sets) {
          if (sets.isEmpty) {
            return const Center(
              child: Text(
                'No sets yet.\nTap + to create one.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: sets.length,
            separatorBuilder: (context, index) => const Divider(height: 1),
            itemBuilder: (context, i) => _SetTile(set: sets[i]),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'New Set',
        onPressed: () => _createSet(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _createSet(BuildContext context) {
    context.push('/sets/new/edit');
  }
}

class _SetTile extends ConsumerWidget {
  const _SetTile({required this.set});
  final ExerciseSet set;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canStart = set.exercises.isNotEmpty;
    final total = set.totalDurationSeconds;
    final minutes = total ~/ 60;
    final seconds = total % 60;

    return ListTile(
      title: Text(set.label, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(
        '${set.exercises.length} exercise${set.exercises.length == 1 ? '' : 's'}'
        ' · ${minutes}m ${seconds}s',
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: 'Edit',
            onPressed: () => context.push('/sets/${set.id}/edit'),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: 'Delete',
            onPressed: () => _delete(context, ref),
          ),
          FilledButton.icon(
            icon: const Icon(Icons.play_arrow),
            label: const Text('Start'),
            onPressed: canStart
                ? () => context.push('/sets/${set.id}/workout')
                : null,
          ),
        ],
      ),
    );
  }

  Future<void> _delete(BuildContext context, WidgetRef ref) async {
    final confirmed = await showConfirmDialog(
      context,
      title: 'Delete "${set.label}"?',
      message: 'This cannot be undone.',
      confirmLabel: 'Delete',
      destructive: true,
    );
    if (confirmed) {
      await ref.read(exerciseSetRepositoryProvider).delete(set.id);
    }
  }
}
