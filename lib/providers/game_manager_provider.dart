import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../game/game_manager.dart';

/// GameManager singleton — uygulama boyunca tek instance.
/// Tüm provider'lar bu referansı okur; GameManager kendi state'ini yönetir.
final gameManagerProvider = Provider<GameManager>((ref) => GameManager());
