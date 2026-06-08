import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../oyun/oyun_yoneticisi.dart';
import '../modeller/oyuncu.dart';
import '../modeller/oyun_bayraklari.dart';

/// [SaveLoadService] sınıfı, RAM'deki aktif oyun verisini (GameManager) JSON'a
/// dönüştürerek telefonun/bilgisayarın kalıcı hafızasına (SharedPreferences) yazar (Serialization).
/// Aynı şekilde diskten okuduğu veriyi canlı OOP nesnelerine dönüştürür (Deserialization).
class SaveLoadService {
  static const String _saveKey = 'adrian_rpg_save_v1';

  static Future<void> saveGame(GameManager manager) async {
    final prefs = await SharedPreferences.getInstance();
    
    final saveData = {
      'currentYear': manager.currentYear,
      'currentMonth': manager.currentMonth,
      'currentDay': manager.currentDay,
      'birthYear': manager.birthYear,
      'player': manager.player.toJson(),
      'flags': manager.flags.toJson(),
      'completedIds': manager.getCompletedIds().toList(),
      'worldEngine': manager.worldEngine?.toJson(),
    };
    
    await prefs.setString(_saveKey, jsonEncode(saveData));
  }

  static Future<bool> hasSave() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey(_saveKey);
  }

  static Future<void> loadGame(GameManager manager) async {
    final prefs = await SharedPreferences.getInstance();
    final saveStr = prefs.getString(_saveKey);
    if (saveStr == null) return;
    
    final data = jsonDecode(saveStr);
    
    manager.currentYear = data['currentYear'] ?? 33;
    manager.currentMonth = data['currentMonth'] ?? 1;
    manager.currentDay = data['currentDay'] ?? 1;
    manager.birthYear = data['birthYear'] ?? 26;
    
    // Player ve Flags nesnelerini güncellemek yerine içeriklerini aktarıyoruz
    final newPlayer = Player.fromJson(data['player']);
    _copyPlayerStats(newPlayer, manager.player);
    
    final newFlags = GameFlags.fromJson(data['flags']);
    _copyFlags(newFlags, manager.flags);
    
    manager.setCompletedIds((data['completedIds'] as List).cast<String>());

    // WorldEngine yüklemesi
    if (data['worldEngine'] != null && manager.worldEngine != null) {
      manager.worldEngine!.loadFromJson(data['worldEngine']);
    }
    
    // Havuzu yenile (post-finale'deysen)
    if (manager.flags.phase != GamePhase.prefinale) {
      manager.refreshPoolAfterLoad();
    }
  }

  static void _copyPlayerStats(Player source, Player target) {
    target.name = source.name;
    target.avatarPath = source.avatarPath;
    target.age = source.age;
    target.guc = source.guc;
    target.yigitlik = source.yigitlik;
    target.kurnazlik = source.kurnazlik;
    target.dayaniklilik = source.dayaniklilik;
    target.onur = source.onur;
    target.vahset = source.vahset;
    target.liderlik = source.liderlik;
    target.sadakat = source.sadakat;
    target.zalimlik = source.zalimlik;
    target.acimasizlik = source.acimasizlik;
    target.hirs = source.hirs;
    target.politik = source.politik;
    target.ikna = source.ikna;
    target.kaos = source.kaos;
    target.overrideRutbe = source.overrideRutbe;
  }

  static void _copyFlags(GameFlags source, GameFlags target) {
    target.copyFrom(source);
  }

  static Future<void> deleteSave() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_saveKey);
  }
}
