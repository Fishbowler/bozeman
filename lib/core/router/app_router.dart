import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/providers/repository_providers.dart';
import '../../features/home/home_screen.dart';
import '../../features/set_editor/set_editor_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../features/workout/workout_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final repo = ref.watch(exerciseSetRepositoryProvider);

  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/sets/:id/edit',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return SetEditorScreen(setId: id);
        },
        redirect: (context, state) async {
          final id = state.pathParameters['id']!;
          if (id == 'new') return null;
          final set = await repo.getById(id);
          if (set == null) return '/';
          return null;
        },
      ),
      GoRoute(
        path: '/sets/:id/workout',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return WorkoutScreen(setId: id);
        },
        redirect: (context, state) async {
          final id = state.pathParameters['id']!;
          final set = await repo.getById(id);
          if (set == null) return '/';
          return null;
        },
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
  );
});
