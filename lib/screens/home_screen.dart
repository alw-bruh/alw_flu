import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../models/module.dart';
import '../models/user_profile.dart';
import '../widgets/module_card.dart';
import '../widgets/bottom_nav.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  String getTier(int level) {
    if (level >= 10) return "Diamond";
    if (level >= 7) return "Gold";
    if (level >= 4) return "Silver";
    return "Bronze";
  }

  @override
  Widget build(BuildContext context) {
    final profile = demoProfile;
    const int maxXp = 100;
    final int currentXp = (profile.level * 20) % maxXp;
    final double screenHeight = MediaQuery.of(context).size.height;
    final String formattedDate = DateFormat('EEEE, d MMM').format(DateTime.now());

    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          // 1. Background Image & Overlay
          _buildHeroBackground(screenHeight),

          CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              // 2. Greeting Header
              SliverToBoxAdapter(
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(25, 20, 25, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          formattedDate.toUpperCase(),
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.5),
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 2,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "Halo, ${profile.name.split(' ')[0]}! 👋",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // 3. Profil Card (SliverAppBar)
              SliverAppBar(
                expandedHeight: 440,
                backgroundColor: Colors.transparent,
                elevation: 0,
                pinned: false,
                flexibleSpace: FlexibleSpaceBar(
                  background: Center(
                    child: _buildElegantProfileCard(profile, currentXp, maxXp),
                  ),
                ),
              ),

              // 4. Search & Continue Learning Area
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    _buildSearchBar(),
                    const SizedBox(height: 35),
                    _buildSectionHeader("Lanjutkan Belajar"),
                    const SizedBox(height: 16),
                    _buildContinueLearningCard(context),
                    const SizedBox(height: 35),
                    _buildSectionHeader("Materi Pembelajaran"),
                    const SizedBox(height: 20),
                  ]),
                ),
              ),

              // 5. Grid Materi (Fixed Syntax)
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    childAspectRatio: 0.85, // Disesuaikan agar teks muat
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      // Deklarasi module di dalam scope builder
                      final module = demoModules[index];
                      return ModuleCard(
                        module: module,
                        onTap: () {
                          if (module.id == 'robot') {
                            context.push('/robot'); // Pindah ke layar Robot
                          } else {
                            context.push('/materi'); // Pindah ke layar Materi umum
                          }
                        },
                      );
                    },
                    childCount: demoModules.length,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      bottomNavigationBar: const BottomNav(currentIndex: 0),
    );
  }

  // --- WIDGET COMPONENTS ---

  Widget _buildHeroBackground(double height) {
    return Container(
      height: height * 0.6,
      width: double.infinity,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/anime-style-clouds.jpg'), // Pastikan path benar
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.black.withOpacity(0.2),
              const Color(0xFF0F172A).withOpacity(0.9),
              const Color(0xFF0F172A),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildElegantProfileCard(UserProfile profile, int currentXp, int maxXp) {
    return Container(
      width: 310,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(35),
        border: Border.all(color: Colors.white.withOpacity(0.12)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 40,
            offset: const Offset(0, 10),
          )
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildTopStatsRow(profile),
          const SizedBox(height: 20),
          _buildAvatarContainer(profile),
          const SizedBox(height: 16),
          Text(
            profile.name,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          Text(
            "${getTier(profile.level)} Member",
            style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(0.5), letterSpacing: 1.5),
          ),
          const SizedBox(height: 25),
          _buildElegantXpBar(currentXp, maxXp),
        ],
      ),
    );
  }

  Widget _buildTopStatsRow(UserProfile profile) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildSmallBadge(Icons.local_fire_department_rounded, "5 Hari", Colors.orangeAccent),
        _buildSmallBadge(Icons.auto_awesome_rounded, "${profile.stars} Pt", Colors.amberAccent),
      ],
    );
  }

  Widget _buildAvatarContainer(UserProfile profile) {
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.lightBlueAccent.withOpacity(0.3), width: 2),
      ),
      child: CircleAvatar(
        radius: 40,
        backgroundColor: const Color(0xFF1E293B),
        child: Text(
          profile.name[0].toUpperCase(),
          style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      height: 55,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          Icon(Icons.search_rounded, color: Colors.white.withOpacity(0.3)),
          const SizedBox(width: 12),
          Text(
            "Cari materi...",
            style: TextStyle(color: Colors.white.withOpacity(0.3), fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildContinueLearningCard(BuildContext context) {
    return InkWell(
      onTap: () => context.push('/robot'),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.lightBlueAccent.withOpacity(0.15), Colors.transparent],
          ),
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: Colors.white.withOpacity(0.08)),
        ),
        child: Row(
          children: [
            const Icon(Icons.play_circle_outline_rounded, color: Colors.lightBlueAccent, size: 40),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Robot & Arah", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  Text("Lanjutkan petualanganmu", style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 11)),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios_rounded, color: Colors.white.withOpacity(0.2), size: 14),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Row(
      children: [
        Container(width: 3, height: 16, decoration: BoxDecoration(color: Colors.lightBlueAccent, borderRadius: BorderRadius.circular(2))),
        const SizedBox(width: 10),
        Text(title, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildSmallBadge(IconData icon, String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          Icon(icon, color: color, size: 14),
          const SizedBox(width: 5),
          Text(label, style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildElegantXpBar(int currentXp, int maxXp) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("PROGRES XP", style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 9, fontWeight: FontWeight.bold)),
            Text("$currentXp / $maxXp", style: const TextStyle(color: Colors.lightBlueAccent, fontSize: 10, fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: currentXp / maxXp,
            minHeight: 6,
            backgroundColor: Colors.white.withOpacity(0.05),
            valueColor: const AlwaysStoppedAnimation(Colors.lightBlueAccent),
          ),
        ),
      ],
    );
  }
}