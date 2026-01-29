import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import '../services/audio_service.dart';

/// Provider for audio playback state
class AudioProvider extends ChangeNotifier {
  final AudioService _audioService = AudioService();

  String? get currentPlayingAsset => _audioService.currentAudioAsset;
  bool get isPlaying => _audioService.isPlaying;

  /// Play audio asset
  Future<bool> playAsset(String assetPath, BuildContext? context) async {
    final result = await _audioService.playAsset(assetPath, context);
    notifyListeners();
    return result;
  }

  /// Stop audio
  Future<void> stop() async {
    await _audioService.stop();
    notifyListeners();
  }

  @override
  void dispose() {
    _audioService.dispose();
    super.dispose();
  }
}

