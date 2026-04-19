import 'package:flutter/material.dart';

// NOTE: Make sure these exist in a shared file (like theme.dart or constants.dart)
// If not, move them there or redefine them here.
const _bg = Color(0xFFF0F4FF);
const _blue = Color(0xFF2563EB);
const _textPrimary = Color(0xFF0F172A);
const _textSecondary = Color(0xFF64748B);

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),

            // Avatar
            Container(
              width: 90,
              height: 90,
              decoration: BoxDecoration(
                color: const Color(0xFFE0E7FF),
                borderRadius: BorderRadius.circular(45),
              ),
              child: const Icon(
                Icons.person_rounded,
                size: 50,
                color: _blue,
              ),
            ),

            const SizedBox(height: 12),

            // Name (student)
            const Text(
              'student',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: _textPrimary,
              ),
            ),

            const SizedBox(height: 4),

            const Text(
              'Learning Explorer 📚',
              style: TextStyle(
                fontSize: 14,
                color: _textSecondary,
              ),
            ),

            const SizedBox(height: 20),

            // Stats cards
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: const Row(
                children: [
                  Expanded(child: _ProfileStat(label: 'Level', value: '12')),
                  SizedBox(width: 10),
                  Expanded(child: _ProfileStat(label: 'Streak', value: '7🔥')),
                  SizedBox(width: 10),
                  Expanded(child: _ProfileStat(label: 'Hours', value: '12h')),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Menu options
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: const [
                  _ProfileMenuItem(
                    icon: Icons.school_rounded,
                    title: 'My Learning Progress',
                  ),
                  _ProfileMenuItem(
                    icon: Icons.book_rounded,
                    title: 'Saved Study Paths',
                  ),
                  _ProfileMenuItem(
                    icon: Icons.payment_rounded,
                    title: 'Payments & Bookings',
                  ),
                  _ProfileMenuItem(
                    icon: Icons.settings_rounded,
                    title: 'Settings',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------- STATS CARD ----------------
class _ProfileStat extends StatelessWidget {
  final String label;
  final String value;

  const _ProfileStat({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: _textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: _textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------- MENU ITEM ----------------
class _ProfileMenuItem extends StatelessWidget {
  final IconData icon;
  final String title;

  const _ProfileMenuItem({
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(icon, color: _blue),
          const SizedBox(width: 12),
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: _textPrimary,
            ),
          ),
          const Spacer(),
          const Icon(
            Icons.arrow_forward_ios_rounded,
            size: 14,
            color: _textSecondary,
          ),
        ],
      ),
    );
  }
}