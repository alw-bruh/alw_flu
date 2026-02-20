import 'package:hive/hive.dart';

class QuestService {
  static final _userBox = Hive.box('userBox');
  static final _questBox = Hive.box('questBox');

  // Tambah XP ke profil lokal
  static void addXp(int amount) {
    int currentXp = _userBox.get('xp', defaultValue: 0);
    _userBox.put('xp', currentXp + amount);
  }

  // Selesaikan Quest
  static void completeQuest(String questId, int reward) {
    bool alreadyDone = _questBox.get(questId, defaultValue: false);
    if (!alreadyDone) {
      _questBox.put(questId, true);
      addXp(reward);
    }
  }

  // Cek status quest
  static bool isCompleted(String questId) => _questBox.get(questId, defaultValue: false);
}