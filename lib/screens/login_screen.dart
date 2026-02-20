import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passController = TextEditingController();

  void _handleQuickLogin() {
    final userBox = Hive.box('userBox');
    userBox.put('isLoggedIn', true);
    userBox.put('name', 'Hylian Hero');
    context.go('/');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Background gelap kebiruan khas Zelda
      backgroundColor: const Color(0xFF040D12),
      body: Stack(
        alignment: Alignment.center,
        children: [
          // 1. Background Ornamen (Lingkaran Sihir/Sheikah)
          Center(
            child: Opacity(
              opacity: 0.2,
              child: Container(
                width: MediaQuery.of(context).size.width * 1.2,
                height: MediaQuery.of(context).size.width * 1.2,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFF4FD1C5), width: 2),
                ),
                child: Center(
                  child: Container(
                    width: MediaQuery.of(context).size.width * 0.9,
                    height: MediaQuery.of(context).size.width * 0.9,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: const Color(0xFF4FD1C5), width: 8),
                    ),
                  ),
                ),
              ),
            ),
          ),

          // 2. Main UI Box
          Center(
            child: Container(
              width: MediaQuery.of(context).size.width * 0.85,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.7),
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: const Color(0xFF4FD1C5).withOpacity(0.5), width: 2),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    "MAIN GAME",
                    style: TextStyle(
                      color: Color(0xFF4FD1C5),
                      letterSpacing: 8,
                      fontSize: 12,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                  const SizedBox(height: 10),
                  _buildDivider(),
                  const SizedBox(height: 30),
                  
                  // Title
                  const Text(
                    "KIDS LOGIC GAME",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontFamily: 'Serif', // Gunakan font custom jika ada
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 40),

                  // Input Fields
                  _buildGameInput("Email", Icons.auto_awesome_mosaic_outlined, _emailController),
                  const SizedBox(height: 16),
                  _buildGameInput("Password", Icons.vpn_key_outlined, _passController, isObscure: true),
                  
                  const SizedBox(height: 32),

                  // Masuk Button (Khas Zelda Green)
                  _buildGameButton(
                    "MASUK", 
                    const Color(0xFF38B2AC), 
                    Colors.black, 
                    _handleQuickLogin,
                    icon: Icons.colorize_outlined, // Mirip icon Master Sword sederhana
                  ),
                  
                  const SizedBox(height: 12),

                  // Guest Button
                  _buildGameButton(
                    "TINGGAL MASUK (TAMU)", 
                    Colors.transparent, 
                    Colors.white, 
                    _handleQuickLogin,
                    isBordered: true,
                  ),
                  
                  const SizedBox(height: 30),
                  const Text(
                    "Ver. 1.0.0\nDLC Ver 2.0\n© 2026 KidsLogic",
                    textAlign: TextAlign.right,
                    style: TextStyle(color: Colors.white24, fontSize: 10, height: 1.5),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget Divider Ornamen Tengah
  Widget _buildDivider() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(height: 1, width: 60, color: const Color(0xFF4FD1C5)),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.0),
          child: Icon(Icons.all_out_sharp, color: Color(0xFF4FD1C5), size: 16),
        ),
        Container(height: 1, width: 60, color: const Color(0xFF4FD1C5)),
      ],
    );
  }

  // Input Field dengan gaya Frame Runcing
  Widget _buildGameInput(String hint, IconData icon, TextEditingController controller, {bool isObscure = false}) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white24),
        color: Colors.white.withOpacity(0.05),
      ),
      child: TextField(
        controller: controller,
        obscureText: isObscure,
        style: const TextStyle(color: Colors.white, letterSpacing: 1.2),
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Colors.white70, size: 20),
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.white30),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 15),
        ),
      ),
    );
  }

  // Tombol dengan gaya Game Menu
  Widget _buildGameButton(String text, Color bg, Color textCol, VoidCallback onTap, {bool isBordered = false, IconData? icon}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: bg,
          border: isBordered ? Border.all(color: Colors.white24) : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(icon, color: textCol, size: 18),
              const SizedBox(width: 10),
            ],
            Text(
              text,
              style: TextStyle(
                color: textCol,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}