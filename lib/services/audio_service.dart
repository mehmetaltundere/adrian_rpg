import 'package:audioplayers/audioplayers.dart';

class AudioService {
  static final AudioService _instance = AudioService._internal();
  factory AudioService() => _instance;
  AudioService._internal();

  final AudioPlayer _bgmPlayer = AudioPlayer();
  final AudioPlayer _sfxPlayer = AudioPlayer();

  bool _isMuted = false;

  Future<void> playBGM(String path) async {
    if (_isMuted) return;
    try {
      await _bgmPlayer.setReleaseMode(ReleaseMode.loop);
      await _bgmPlayer.play(AssetSource(path));
    } catch (e) {
      print("AudioService: BGM error: $e");
    }
  }

  Future<void> stopBGM() async {
    try {
      await _bgmPlayer.stop();
    } catch (e) {
      print("AudioService: BGM stop error: $e");
    }
  }

  Future<void> playSFX(String path) async {
    if (_isMuted) return;
    try {
      await _sfxPlayer.play(AssetSource(path));
    } catch (e) {
      print("AudioService: SFX error: $e");
    }
  }

  void toggleMute() {
    _isMuted = !_isMuted;
    if (_isMuted) {
      _bgmPlayer.pause();
    } else {
      _bgmPlayer.resume();
    }
  }

  bool get isMuted => _isMuted;
}
