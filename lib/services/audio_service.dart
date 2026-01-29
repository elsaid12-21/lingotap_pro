import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

/// Global audio service to manage audio playback (only one audio at a time)
class AudioService {
  static final AudioService _instance = AudioService._internal();
  factory AudioService() => _instance;
  AudioService._internal();

  final AudioPlayer _player = AudioPlayer();
  String? _currentAudioAsset;
  bool _isPlaying = false;

  String? get currentAudioAsset => _currentAudioAsset;
  bool get isPlaying => _isPlaying;

  /// Play audio from asset path
  /// Returns true if successful, false if asset is missing
  Future<bool> playAsset(String assetPath, BuildContext? context) async {
    try {
      // Stop any currently playing audio
      if (_isPlaying && _currentAudioAsset != null) {
        await stop();
      }

      _currentAudioAsset = assetPath;
      await _player.play(AssetSource(assetPath));
      _isPlaying = true;

      // Listen for completion
      _player.onPlayerComplete.listen((_) {
        _isPlaying = false;
        _currentAudioAsset = null;
      });

      return true;
    } catch (e) {
      _isPlaying = false;
      _currentAudioAsset = null;
      
      // Show error message if context is available
      if (context != null && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Audio not available'),
            duration: Duration(seconds: 2),
          ),
        );
      }
      return false;
    }
  }

  /// Stop currently playing audio
  Future<void> stop() async {
    try {
      await _player.stop();
      _isPlaying = false;
      _currentAudioAsset = null;
    } catch (e) {
      // Ignore errors when stopping
    }
  }

  /// Dispose resources
  void dispose() {
    _player.dispose();
  }
}

