import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'core/audio/audio_service.dart';
import 'core/theme/app_theme.dart';
import 'data/providers/repository_providers.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  final box = await Hive.openBox<String>('exercise_sets');
  final prefs = await SharedPreferences.getInstance();

  final audioService = AudioService();
  await audioService.init();

  runApp(
    ProviderScope(
      overrides: [
        hiveBoxProvider.overrideWithValue(box),
        sharedPrefsProvider.overrideWithValue(prefs),
        audioServiceProvider.overrideWithValue(audioService),
      ],
      child: const BozemanApp(),
    ),
  );
}
