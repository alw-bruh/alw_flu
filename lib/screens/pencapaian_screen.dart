import 'package:flutter/material.dart';
import '../widgets/bottom_nav.dart';

class AchievementScreen extends StatelessWidget {
  const AchievementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Data Achievement dengan status progres dan rarity
    final achievements = [
      {
        'icon': Icons.stars_rounded,
        'title': 'First Step',
        'desc': 'Selesaikan materi pertama kamu',
        'color': Colors.amberAccent,
        'progress': 1.0, // 100%
        'rarity': 'COMMON',
      },
      {
        'icon': Icons.local_fire_department_rounded,
        'title': 'Hot Streak',
        'desc': 'Belajar selama 5 hari berturut-turut',
        'color': Colors.orangeAccent,
        'progress': 0.6, // 60%
        'rarity': 'RARE',
      },
      {
        'icon': Icons.military_tech_rounded,
        'title': 'Logic Master',
        'desc': 'Selesaikan semua tantangan logika',
        'color': Colors.lightBlueAccent,
        'progress': 0.2, // 20%
        'rarity': 'LEGENDARY',
      },
      {
        'icon': Icons.workspace_premium_rounded,
        'title': 'Robot Technician',
        'desc': 'Berhasil merakit robot pertama',
        'color': Colors.purpleAccent,
        'progress': 0.0, // 0%
        'rarity': 'EPIC',
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          'Pencapaian',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // 1. STATS SUMMARY CARD
              _buildStatsSummary(),

              const SizedBox(height: 10),

              // Header Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                child: Row(
                  children: [
                    Text(
                      "KOLEKSI BADGE",
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.5),
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                      ),
                    ),
                    const Spacer(),
                    Icon(Icons.emoji_events_outlined, color: Colors.white.withOpacity(0.3), size: 18),
                  ],
                ),
              ),

              // 2. LIST ACHIEVEMENT
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.fromLTRB(20, 10, 20, 100),
                  physics: const BouncingScrollPhysics(),
                  itemCount: achievements.length,
                  itemBuilder: (context, index) {
                    return _buildElegantAchievementCard(achievements[index]);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const BottomNav(currentIndex: 2), // Pastikan index sesuai router kamu
    );
  }

  // --- WIDGET COMPONENTS ---

  Widget _buildStatsSummary() {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem("Total XP", "2,450", Colors.lightBlueAccent),
          _buildStatItem("Badges", "12/40", Colors.orangeAccent),
          _buildStatItem("Rank", "#124", Colors.purpleAccent),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 11)),
      ],
    );
  }

  Widget _buildElegantAchievementCard(Map<String, dynamic> data) {
    final color = data['color'] as Color;
    final double progress = data['progress'] as double;
    final bool isCompleted = progress >= 1.0;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: isCompleted ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.2),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isCompleted ? color.withOpacity(0.3) : Colors.white.withOpacity(0.05),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            // Icon Badge dengan Glow jika sudah selesai
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: isCompleted ? color.withOpacity(0.2) : Colors.white.withOpacity(0.05),
                shape: BoxShape.circle,
                boxShadow: isCompleted ? [BoxShadow(color: color.withOpacity(0.2), blurRadius: 15)] : [],
              ),
              child: Icon(
                data['icon'] as IconData,
                color: isCompleted ? color : Colors.white.withOpacity(0.2),
                size: 30,
              ),
            ),
            const SizedBox(width: 20),
            
            // Info Text & Progress
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        data['title'] as String,
                        style: TextStyle(
                          color: isCompleted ? Colors.white : Colors.white.withOpacity(0.5),
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      _buildRarityTag(data['rarity'] as String, color),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    data['desc'] as String,
                    style: TextStyle(color: Colors.white.withOpacity(0.3), fontSize: 11),
                  ),
                  const SizedBox(height: 12),
                  // Progress Bar
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 4,
                      backgroundColor: Colors.white.withOpacity(0.05),
                      valueColor: AlwaysStoppedAnimation(isCompleted ? color : Colors.white24),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRarityTag(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: TextStyle(color: color, fontSize: 8, fontWeight: FontWeight.bold, letterSpacing: 1),
      ),
    );
  }
}