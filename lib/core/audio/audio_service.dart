import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AudioService {
  final _midBeep = AudioPlayer();
  final _endBeep = AudioPlayer();
  final _complete = AudioPlayer();

  Future<void> init() async {
    // AudioCache pre-caching is not needed — AssetSource resolves correctly
    // on all platforms, and AudioCache.loadAll is unsupported on web.
  }

  Future<void> playMidBeep() =>
      _midBeep.play(AssetSource('audio/mid_beep.mp3'));

  Future<void> playEndBeep() =>
      _endBeep.play(AssetSource('audio/end_beep.mp3'));

  Future<void> playSetComplete() =>
      _complete.play(AssetSource('audio/set_complete.mp3'));

  void dispose() {
    _midBeep.dispose();
    _endBeep.dispose();
    _complete.dispose();
  }
}

final audioServiceProvider = Provider<AudioService>((ref) {
  final service = AudioService();
  ref.onDispose(service.dispose);
  return service;
});
