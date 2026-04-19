import 'package:flutter/material.dart';

import '../theme/theme.dart';
import '../widgets/study_safe_app_bar.dart';

class ProgressDashboardScreen extends StatelessWidget {
  const ProgressDashboardScreen({super.key});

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
              Text(
                'Your progress',
                style: textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF111827),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Track mastery and streaks across subjects.',
                style: textTheme.bodyMedium?.copyWith(color: const Color(0xFF6B7280)),
              ),
              const SizedBox(height: 24),
              _SubjectProgress(
                label: 'Mathematics',
                value: 0.78,
                tint: const Color(0xFFDBEAFE),
              ),
              const SizedBox(height: 12),
              _SubjectProgress(
                label: 'Science',
                value: 0.62,
                tint: const Color(0xFFD1FAE5),
              ),
              const SizedBox(height: 12),
              _SubjectProgress(
                label: 'English',
                value: 0.55,
                tint: const Color(0xFFFEF3C7),
              ),
              const SizedBox(height: 28),
              Material(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                elevation: 0.5,
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Row(
                    children: [
                      Icon(Icons.local_fire_department, color: Colors.orange.shade700, size: 36),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Study streak',
                              style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                            ),
                            Text(
                              '5 days in a row — keep it going!',
                              style: textTheme.bodyMedium?.copyWith(color: const Color(0xFF6B7280)),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 80),
            ]),
          ),
        ),
      ],
    );
  }
}

class _SubjectProgress extends StatelessWidget {
  const _SubjectProgress({
    required this.label,
    required this.value,
    required this.tint,
  });

  final String label;
  final double value;
  final Color tint;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      elevation: 0.5,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(color: tint, shape: BoxShape.circle),
                ),
                const SizedBox(width: 8),
                Text(label, style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                const Spacer(),
                Text(
                  '${(value * 100).round()}%',
                  style: textTheme.titleSmall?.copyWith(
                    color: AppTheme.primaryBlue,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: value,
                minHeight: 10,
                backgroundColor: tint.withValues(alpha: 0.35),
                valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryBlue),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
