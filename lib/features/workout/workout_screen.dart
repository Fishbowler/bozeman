import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'widgets/timer_display.dart';
import 'workout_notifier.dart';
import 'workout_state.dart';

class WorkoutScreen extends ConsumerStatefulWidget {
  const WorkoutScreen({super.key, required this.setId});
  final String setId;

  @override
  ConsumerState<WorkoutScreen> createState() => _WorkoutScreenState();
}

class _WorkoutScreenState extends ConsumerState<WorkoutScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(workoutProvider(widget.setId).notifier).start();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(workoutProvider(widget.setId));

    ref.listen(workoutProvider(widget.setId), (_, next) {
      if (next is WorkoutStopped && context.mounted) {
        context.go('/');
      }
    });

    return switch (state) {
      WorkoutIdle() => const Scaffold(
          body: Center(child: CircularProgressIndicator()),
        ),
      WorkoutCountdown(:final set, :final secondsLeft) =>
        _CountdownView(setLabel: set.label, secondsLeft: secondsLeft),
      WorkoutRunning() => _RunningView(setId: widget.setId, state: state),
      WorkoutPaused() => _PausedView(setId: widget.setId, state: state),
      WorkoutCompleted(:final set) => _CompletedView(setLabel: set.label),
      WorkoutStopped() => const Scaffold(
          body: Center(child: CircularProgressIndicator()),
        ),
    };
  }
}

// ── Countdown view ──────────────────────────────────────────────────────────

class _CountdownView extends StatelessWidget {
  const _CountdownView({required this.setLabel, required this.secondsLeft});
  final String setLabel;
  final int secondsLeft;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(setLabel, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 16),
            const Text('Get ready…', style: TextStyle(fontSize: 20)),
            const SizedBox(height: 24),
            Text(
              '$secondsLeft',
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: 96,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Running view ─────────────────────────────────────────────────────────────

class _RunningView extends ConsumerWidget {
  const _RunningView({required this.setId, required this.state});
  final String setId;
  final WorkoutRunning state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(workoutProvider(setId).notifier);
    final ex = state.currentExercise;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(state.set.label),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.stop_circle_outlined),
            tooltip: 'Stop workout',
            onPressed: () => _confirmStop(context, notifier),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Spacer(),
            Text(
              ex.label.isEmpty ? '(no name)' : ex.label,
              style: theme.textTheme.headlineMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            if (ex.parts > 1) ...[
              const SizedBox(height: 8),
              Text(
                'Part ${state.currentPartDisplay} of ${ex.parts}',
                style: theme.textTheme.titleMedium,
                textAlign: TextAlign.center,
              ),
            ],
            const SizedBox(height: 24),
            Center(child: TimerDisplay(seconds: state.remainingInExercise)),
            const SizedBox(height: 16),
            LinearProgressIndicator(
              value: state.progressFraction,
              minHeight: 8,
              borderRadius: BorderRadius.circular(4),
            ),
            const SizedBox(height: 16),
            Text(
              'Set remaining: ${_fmt(state.totalRemaining)}',
              style: theme.textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
            const Spacer(),
            SizedBox(
              height: 56,
              child: FilledButton.icon(
                icon: const Icon(Icons.pause),
                label: const Text('Pause', style: TextStyle(fontSize: 18)),
                onPressed: notifier.pause,
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  String _fmt(int s) =>
      '${(s ~/ 60).toString().padLeft(2, '0')}:${(s % 60).toString().padLeft(2, '0')}';

  Future<void> _confirmStop(
      BuildContext context, WorkoutNotifier notifier) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Stop workout?'),
        content: const Text('Your current progress will not be saved.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(ctx).colorScheme.error,
            ),
            child: const Text('Stop'),
          ),
        ],
      ),
    );
    if (confirmed == true) notifier.stop();
  }
}

// ── Paused view ───────────────────────────────────────────────────────────────

class _PausedView extends ConsumerWidget {
  const _PausedView({required this.setId, required this.state});
  final String setId;
  final WorkoutPaused state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(workoutProvider(setId).notifier);
    final ex = state.currentExercise;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(state.set.label),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.stop_circle_outlined),
            tooltip: 'Stop workout',
            onPressed: notifier.stop,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Spacer(),
            Text(
              ex.label.isEmpty ? '(no name)' : ex.label,
              style: theme.textTheme.headlineMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            if (ex.parts > 1) ...[
              const SizedBox(height: 8),
              Text(
                'Part ${state.currentPartDisplay} of ${ex.parts}',
                style: theme.textTheme.titleMedium,
                textAlign: TextAlign.center,
              ),
            ],
            const SizedBox(height: 24),
            Center(child: TimerDisplay(seconds: state.remainingInExercise)),
            const SizedBox(height: 16),
            LinearProgressIndicator(
              value: state.progressFraction,
              minHeight: 8,
              borderRadius: BorderRadius.circular(4),
            ),
            const SizedBox(height: 16),
            Text(
              'Set remaining: ${_fmt(state.totalRemaining)}',
              style: theme.textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Text(
              'PAUSED',
              style: theme.textTheme.headlineMedium?.copyWith(
                color: theme.colorScheme.secondary,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const Spacer(),
            SizedBox(
              height: 56,
              child: FilledButton.icon(
                icon: const Icon(Icons.play_arrow),
                label: const Text('Resume', style: TextStyle(fontSize: 18)),
                onPressed: notifier.resume,
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  String _fmt(int s) =>
      '${(s ~/ 60).toString().padLeft(2, '0')}:${(s % 60).toString().padLeft(2, '0')}';
}

// ── Completed view ────────────────────────────────────────────────────────────

class _CompletedView extends StatelessWidget {
  const _CompletedView({required this.setLabel});
  final String setLabel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.check_circle_outline, size: 96, color: Colors.green),
            const SizedBox(height: 24),
            Text(
              'Workout Complete!',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Text(setLabel, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 40),
            FilledButton(
              onPressed: () => context.go('/'),
              child: const Text('Done'),
            ),
          ],
        ),
      ),
    );
  }
}
