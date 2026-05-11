import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../oyun/oyun_yoneticisi.dart';

/// GameManager singleton — uygulama boyunca tek instance.
/// Tüm provider'lar bu referansı okur; GameManager kendi state'ini yönetir.
final gameManagerProvider = Provider<GameManager>((ref) => GameManager());
