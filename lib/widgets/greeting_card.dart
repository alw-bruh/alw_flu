import 'package:flutter/material.dart';
import '../models/user_profile.dart';

class GreetingCard extends StatelessWidget {
  final UserProfile profile;
  const GreetingCard({super.key, required this.profile});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              radius: 32,
              backgroundColor: Colors.transparent,
              child: Text(
                profile.name[0],
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color.fromARGB(255, 255, 255, 255)),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Halo, ${profile.name}!', style: Theme.of(context).textTheme.titleMedium?.copyWith(color: const Color.fromARGB(255, 255, 255, 255), fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text('Level ${profile.level} • ${profile.stars} bintang', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: const Color.fromARGB(221, 250, 250, 250))),
                ],
              ),
            ),
            const Icon(Icons.star, color: Color.fromARGB(255, 255, 255, 255), size: 28),
          ],
        ),
      ),
    );
  }
}
