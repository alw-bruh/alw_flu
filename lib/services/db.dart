import 'package:hive/hive.dart';

class LocalDBService {
  final _userBox = Hive.box('userBox');
  final _questBox = Hive.box('questBox');

  // --- LOGIC LOGIN ---
  void saveLoginStatus(bool status) {
    _userBox.put('isLoggedIn', status);
  }

  bool getLoginStatus() {
    return _userBox.get('isLoggedIn', defaultValue: false);
  }

  // --- LOGIC XP & QUEST ---
  int getCurrentXp() {
    return _userBox.get('xp', defaultValue: 0);
  }

  void addXp(int amount) {
    int currentXp = getCurrentXp();
    _userBox.put('xp', currentXp + amount);
  }

  void completeQuest(String questId) {
    _questBox.put(questId, true); // Tandai quest ID tertentu sudah selesai
  }

  bool isQuestCompleted(String questId) {
    return _questBox.get(questId, defaultValue: false);
  }
}