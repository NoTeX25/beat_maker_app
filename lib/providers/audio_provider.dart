import 'package:flutter/foundation.dart';
import 'dart:async';
import 'package:audioplayers/audioplayers.dart';

class AudioProvider with ChangeNotifier {
  bool _isPlaying = false;
  double _currentPosition = 0.0; // Current playback position in beats
  bool _isRecording = false;
  double _masterVolume = 0.8;
  double _bpm = 120.0; // Beats per minute
  Timer? _playbackTimer;
  final Map<String, AudioPlayer> _audioPlayers = {};
  
  bool get isPlaying => _isPlaying;
  double get currentPosition => _currentPosition;
  bool get isRecording => _isRecording;
  double get masterVolume => _masterVolume;
  double get bpm => _bpm;
  
  void setBpm(double bpm) {
    _bpm = bpm;
    if (_isPlaying) {
      // Restart playback with new BPM
      _stopPlaybackTimer();
      _startPlaybackTimer();
    }
  }
  
  void play() {
    _isPlaying = true;
    _startPlaybackTimer();
    notifyListeners();
  }
  
  void pause() {
    _isPlaying = false;
    _stopPlaybackTimer();
    notifyListeners();
  }
  
  void stop() {
    _isPlaying = false;
    _currentPosition = 0.0;
    _stopPlaybackTimer();
    notifyListeners();
  }
  
  void _startPlaybackTimer() {
    // Calculate the duration of one step (assuming 16 steps per 4 beats)
    // Each beat = 60000ms / BPM
    // 16 steps = 4 beats, so each step = (60000 / BPM) / 4
    final stepDurationMs = (60000 / _bpm) / 4;
    
    _playbackTimer = Timer.periodic(
      Duration(milliseconds: stepDurationMs.toInt()),
      (timer) {
        _currentPosition += 0.25; // Each step is 0.25 beats
        if (_currentPosition >= 16) {
          _currentPosition = 0; // Loop back to start after 16 steps
        }
        notifyListeners();
      },
    );
  }
  
  void _stopPlaybackTimer() {
    _playbackTimer?.cancel();
    _playbackTimer = null;
  }
  
  void updatePosition(double position) {
    _currentPosition = position;
    notifyListeners();
  }
  
  void setMasterVolume(double volume) {
    _masterVolume = volume.clamp(0.0, 1.0);
    // Update volume for all active players
    for (var player in _audioPlayers.values) {
      player.setVolume(_masterVolume);
    }
    notifyListeners();
  }
  
  // Play a sample sound from device file (for imported samples)
  Future<void> playSample(String samplePath, {double volume = 1.0}) async {
    try {
      final player = AudioPlayer();
      await player.setVolume(_masterVolume * volume);
      await player.play(DeviceFileSource(samplePath));
      
      // Clean up player after playback
      player.onPlayerComplete.listen((_) {
        player.dispose();
      });
    } catch (e) {
      if (kDebugMode) {
        print('Error playing sample: $e');
      }
    }
  }
  
  // Play a sample sound from assets
  Future<void> playAssetSample(String assetPath, {double volume = 1.0}) async {
    try {
      final player = AudioPlayer();
      await player.setVolume(_masterVolume * volume);
      await player.play(AssetSource(assetPath));
      
      // Clean up player after playback
      player.onPlayerComplete.listen((_) {
        player.dispose();
      });
    } catch (e) {
      if (kDebugMode) {
        print('Error playing asset sample: $e');
      }
    }
  }
  
  void startRecording() {
    _isRecording = true;
    notifyListeners();
  }
  
  void stopRecording() {
    _isRecording = false;
    notifyListeners();
  }
  
  @override
  void dispose() {
    _stopPlaybackTimer();
    // Dispose all audio players
    for (var player in _audioPlayers.values) {
      player.dispose();
    }
    _audioPlayers.clear();
    super.dispose();
  }
}
