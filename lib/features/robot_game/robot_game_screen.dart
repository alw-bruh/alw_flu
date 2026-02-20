import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'robot_game_logic.dart';

class RobotGameScreen extends ConsumerWidget {
  const RobotGameScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(robotGameProvider);
    final notifier = ref.read(robotGameProvider.notifier);
    const accentColor = Color(0xFF4FD1C5);

    return Scaffold(
      backgroundColor: const Color(0xFF040D12),
      // --- TOP NAV BAR ---
      appBar: AppBar(
        backgroundColor: Colors.black.withOpacity(0.5),
        elevation: 0,
        centerTitle: true,
        // Tombol Back di Kiri
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: accentColor, size: 20),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'LEVEL 01',
          style: TextStyle(
            color: Colors.white,
            letterSpacing: 4,
            fontSize: 14,
            fontWeight: FontWeight.w300,
          ),
        ),
        // Tombol Reset di Kanan
        actions: [
          TextButton.icon(
            onPressed: notifier.reset,
            icon: const Icon(Icons.refresh, color: accentColor, size: 18),
            label: const Text(
              "RESET",
              style: TextStyle(color: accentColor, fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // 1. Status Panel (Langkah & Kondisi)
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
              child: _buildStatusPanel(state, accentColor),
            ),

            // 2. Map Game (Flexible Space)
            Expanded(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: accentColor.withOpacity(0.8), width: 2),
                        boxShadow: [
                          BoxShadow(color: accentColor.withOpacity(0.05), blurRadius: 20),
                        ],
                      ),
                      child: _buildGridMap(state),
                    ),
                  ),
                ),
              ),
            ),

            // 3. Fixed Bottom Controller Area
            _buildBottomController(state, notifier, accentColor),
          ],
        ),
      ),
    );
  }

  // --- WIDGET COMPONENTS ---

  Widget _buildGridMap(RobotGameState state) {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      itemCount: state.rows * state.cols,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: state.cols,
        crossAxisSpacing: 1,
        mainAxisSpacing: 1,
      ),
      itemBuilder: (context, index) {
        final r = index ~/ state.cols;
        final c = index % state.cols;
        final isRobot = (r == state.robotR && c == state.robotC);
        final isGoal = (r == state.goalR && c == state.goalC);
        
        return Container(
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.03),
            border: Border.all(color: Colors.white.withOpacity(0.02)),
          ),
          child: Center(
            child: isRobot
                ? const Icon(Icons.android, color: Colors.greenAccent, size: 28)
                : isGoal
                    ? const Icon(Icons.flag, color: Colors.amber, size: 28)
                    : null,
          ),
        );
      },
    );
  }

  Widget _buildStatusPanel(state, accentColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        border: Border.all(color: accentColor.withOpacity(0.2)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _statusItem("STEPS", "${state.steps}"),
          const VerticalDivider(color: Colors.white24),
          _statusItem("GOAL", state.isComplete ? "REACHED" : "5,5"),
        ],
      ),
    );
  }

  Widget _statusItem(String label, String value) {
    return Column(
      children: [
        Text(label, style: const TextStyle(color: Colors.white38, fontSize: 10, letterSpacing: 2)),
        Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
      ],
    );
  }

  Widget _buildBottomController(state, notifier, accentColor) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(bottom: 40, top: 20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.transparent, Colors.black.withOpacity(0.8)],
        ),
      ),
      child: Column(
        children: [
          if (state.isComplete) ...[
            _buildStars(notifier.computeStars()),
            const SizedBox(height: 20),
          ],
          _buildDPad(notifier, accentColor),
        ],
      ),
    );
  }

  Widget _buildStars(int stars) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        3,
        (i) => Icon(
          Icons.star,
          color: i < stars ? Colors.amber : Colors.white10,
          size: 40,
        ),
      ),
    );
  }

  Widget _buildDPad(notifier, accentColor) {
    return Column(
      children: [
        _dpadBtn(Icons.arrow_drop_up, () => notifier.move(Dir.up), accentColor),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _dpadBtn(Icons.arrow_left, () => notifier.move(Dir.left), accentColor),
            const SizedBox(width: 60), // Space for D-Pad feel
            _dpadBtn(Icons.arrow_right, () => notifier.move(Dir.right), accentColor),
          ],
        ),
        _dpadBtn(Icons.arrow_drop_down, () => notifier.move(Dir.down), accentColor),
      ],
    );
  }

  Widget _dpadBtn(IconData icon, VoidCallback action, Color color) {
    return GestureDetector(
      onTapDown: (_) => action(),
      child: Container(
        padding: const EdgeInsets.all(12),
        margin: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: Colors.black,
          shape: BoxShape.circle,
          border: Border.all(color: color.withOpacity(0.5), width: 2),
          boxShadow: [
            BoxShadow(color: color.withOpacity(0.1), blurRadius: 10),
          ],
        ),
        child: Icon(icon, color: Colors.white, size: 35),
      ),
    );
  }
}