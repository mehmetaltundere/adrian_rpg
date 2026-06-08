import 'dart:io' show Platform;
import 'package:flutter/foundation.dart';
import 'package:audioplayers/audioplayers.dart';

/// [AudioService] sınıfı, Singleton tasarım şablonunu (Design Pattern) kullanır.
/// Oyun boyunca hafızada (RAM) sadece 1 tane üretilir. Amacı tüm ekranlardan
/// arkaplan müziğine (BGM) ve ses efektlerine (SFX) müdahale edebilmektir.
class AudioService {
  static final AudioService _instance = AudioService._internal();
  factory AudioService() => _instance;
  AudioService._internal();

  // Windows native üzerinde audioplayers kütüphanesi thread çakışmalarına sebep olabildiği için
  // Windows platformunda ses motorunu pasifize eden bir bayrak kullanıyoruz.
  bool get _isAudioDisabledOnPlatform => !kIsWeb && Platform.isWindows;

  final AudioPlayer _bgmPlayer = AudioPlayer();
  final AudioPlayer _sfxPlayer = AudioPlayer();

  bool _isMuted = false;

  Future<void> playBGM(String path) async {
    if (_isMuted || _isAudioDisabledOnPlatform) return;
    try {
      await _bgmPlayer.setReleaseMode(ReleaseMode.loop);
      await _bgmPlayer.setVolume(0.25); // Arka plan müziğinin sesini kıs
      await _bgmPlayer.play(AssetSource(path));
    } catch (e) {
      debugPrint("AudioService: BGM play error (Safe Catch): $e");
    }
  }

  Future<void> stopBGM() async {
    if (_isAudioDisabledOnPlatform) return;
    try {
      await _bgmPlayer.stop();
    } catch (e) {
      debugPrint("AudioService: BGM stop error: $e");
    }
  }

  Future<void> playSFX(String path) async {
    if (_isMuted || _isAudioDisabledOnPlatform) return;
    try {
      await _sfxPlayer.play(AssetSource(path));
    } catch (e) {
      debugPrint("AudioService: SFX error (Safe Catch): $e");
    }
  }

  Future<void> stopSFX() async {
    if (_isAudioDisabledOnPlatform) return;
    try {
      await _sfxPlayer.stop();
    } catch (e) {
      debugPrint("AudioService: SFX stop error: $e");
    }
  }

  void toggleMute() {
    _isMuted = !_isMuted;
    try {
      if (_isMuted || _isAudioDisabledOnPlatform) {
        _bgmPlayer.pause();
      } else {
        _bgmPlayer.resume();
      }
    } catch (e) {
      debugPrint("AudioService: Mute toggle error: $e");
    }
  }

  bool get isMuted => _isMuted;
}
