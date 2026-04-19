import 'package:flutter/material.dart';

import '../theme/theme.dart';
import '../widgets/study_safe_app_bar.dart';

class StudySafeProfileTab extends StatelessWidget {
  const StudySafeProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return CustomScrollView(
      slivers: [
        const SliverToBoxAdapter(child: StudySafeAppBar()),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              Row(
                children: [
                  CircleAvatar(
                    radius: 36,
                    backgroundColor: AppTheme.primaryBlue.withValues(alpha: 0.15),
                    child: Text(
                      'YS',
                      style: textTheme.headlineSmall?.copyWith(
                        color: AppTheme.primaryBlue,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Your Student',
                          style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                        ),
                        Text(
                          'Parent account · Grade 10',
                          style: textTheme.bodyMedium?.copyWith(color: const Color(0xFF6B7280)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _ProfileTile(
                icon: Icons.notifications_active_outlined,
                title: 'Session reminders',
                subtitle: 'Email & push before each booking',
              ),
              _ProfileTile(
                icon: Icons.lock_outline,
                title: 'Safety & privacy',
                subtitle: 'Verified tutors and secure payments',
              ),
              _ProfileTile(
                icon: Icons.help_outline,
                title: 'Help center',
                subtitle: 'Guides, policies, and support',
              ),
              const SizedBox(height: 24),
              OutlinedButton(
                onPressed: () {},
                child: const Text('Sign out'),
              ),
              const SizedBox(height: 80),
            ]),
          ),
        ),
      ],
    );
  }
}

class _ProfileTile extends StatelessWidget {
  const _ProfileTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        elevation: 0.5,
        child: ListTile(
          leading: Icon(icon, color: AppTheme.primaryBlue),
          title: Text(title, style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
          subtitle: Text(subtitle, style: textTheme.bodySmall),
          trailing: const Icon(Icons.chevron_right_rounded),
          onTap: () {},
        ),
      ),
    );
  }
}
