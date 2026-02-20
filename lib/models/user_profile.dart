class UserProfile {
  final String name;
  final int level;
  final int stars;

  UserProfile({required this.name, required this.level, required this.stars});
}

final demoProfile = UserProfile(name: 'quest', level: 0, stars: 0);
