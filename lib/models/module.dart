import 'package:flutter/material.dart';

class Module {
  final String id;
  final String title;
  final IconData icon;
  final Color color;

  const Module({required this.id, required this.title, required this.icon, required this.color});
}

const List<Module> demoModules = [
  Module(id: 'robot', title: 'Robot & Arah', icon: Icons.smart_toy, color: Colors.green),
  Module(id: '', title: 'coming soon', icon: Icons.lock_clock_rounded, color: Colors.green),
  Module(id: '', title: 'coming soon', icon: Icons.lock_clock_rounded, color: Colors.green)

];
