import 'package:flutter/material.dart';

import '../models/study_safe_models.dart';
import '../theme/theme.dart';
import '../widgets/study_safe_app_bar.dart';
import 'book_session_screen.dart';

class TutorProfileScreen extends StatelessWidget {
  const TutorProfileScreen({super.key, required this.detail});

  final TutorProfileDetail detail;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final s = detail.summary;

    return Scaffold(
      backgroundColor: AppTheme.screenBackground,
      body: SafeArea(
        child: Column(
          children: [
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back_rounded),
                  onPressed: () => Navigator.of(context).pop(),
                ),
                const Expanded(child: StudySafeAppBar()),
              ],
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _HeroPhoto(detail: detail),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: detail.verifiedLabels
                          .map(
                            (l) => Chip(
                              avatar: Icon(
                                l.toLowerCase().contains('remote')
                                    ? Icons.pin_drop_outlined
                                    : Icons.verified_rounded,
                                size: 16,
                                color: Theme.of(context).colorScheme.secondary,
                              ),
                              label: Text(l),
                              backgroundColor: const Color(0xFFD1FAE5),
                              side: BorderSide.none,
                              labelStyle: textTheme.labelLarge?.copyWith(
                                color: const Color(0xFF065F46),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      s.name,
                      style: textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFF111827),
                      ),
                    ),
                    Text(
                      s.specialty,
                      style: textTheme.titleMedium?.copyWith(
                        color: AppTheme.primaryBlue,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(child: _MetricTile(
                          icon: Icons.star_rounded,
                          iconColor: const Color(0xFFF59E0B),
                          headline: s.rating.toStringAsFixed(1),
                          caption: '${detail.reviewCount} reviews',
                        )),
                        const SizedBox(width: 12),
                        Expanded(child: _MetricTile(
                          icon: Icons.payments_outlined,
                          iconColor: AppTheme.primaryBlue,
                          headline: '\$${s.hourlyRate}/hr',
                          caption: 'Starting rate',
                          headlineColor: AppTheme.primaryBlue,
                        )),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _WhiteSection(
                      title: 'Teaching Style',
                      leading: Icons.menu_book_outlined,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            detail.teachingStyle,
                            style: textTheme.bodyLarge?.copyWith(height: 1.45),
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: detail.subjects
                                .map(
                                  (tag) => Chip(
                                    label: Text(tag),
                                    backgroundColor: const Color(0xFFDBEAFE),
                                    side: BorderSide.none,
                                    labelStyle: textTheme.labelLarge?.copyWith(
                                      color: AppTheme.primaryBlue,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                )
                                .toList(),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [AppTheme.primaryBlue, AppTheme.primaryBlueDeep],
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Availability',
                            style: textTheme.titleMedium?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 10),
                          ...detail.availabilityLines.map(
                            (line) => Padding(
                              padding: const EdgeInsets.only(bottom: 6),
                              child: Text(
                                line,
                                style: textTheme.bodyMedium?.copyWith(
                                  color: Colors.white.withValues(alpha: 0.92),
                                ),
                              ),
                            ),
                          ),
                          const Divider(color: Colors.white24, height: 24),
                          Text(
                            'NEXT AVAILABLE SESSION',
                            style: textTheme.labelSmall?.copyWith(
                              color: Colors.white70,
                              letterSpacing: 0.6,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            detail.nextSessionLabel,
                            style: textTheme.titleLarge?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Icon(Icons.chat_bubble_outline, color: AppTheme.primaryBlue, size: 22),
                        const SizedBox(width: 8),
                        Text(
                          'Recent Feedback',
                          style: textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: AppTheme.primaryBlue,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _ReviewCard(detail: detail, textTheme: textTheme),
                  ],
                ),
              ),
            ),
            _BottomBar(summary: s),
          ],
        ),
      ),
    );
  }
}

class _HeroPhoto extends StatelessWidget {
  const _HeroPhoto({required this.detail});

  final TutorProfileDetail detail;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: Stack(
        alignment: Alignment.bottomRight,
        children: [
          AspectRatio(
            aspectRatio: 16 / 11,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFF1F2937),
                    AppTheme.primaryBlueDeep.withValues(alpha: 0.9),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Center(
                child: Text(
                  detail.summary.avatarInitials,
                  style: textTheme.displaySmall?.copyWith(
                    color: Colors.white24,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            right: 12,
            bottom: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: AppTheme.goldBadge,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'EXPERIENCE',
                    style: textTheme.labelSmall?.copyWith(
                      color: const Color(0xFF422006),
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.8,
                    ),
                  ),
                  Text(
                    '${detail.experienceYears} Years',
                    style: textTheme.titleMedium?.copyWith(
                      color: const Color(0xFF111827),
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({
    required this.icon,
    required this.headline,
    required this.caption,
    this.iconColor,
    this.headlineColor,
  });

  final IconData icon;
  final String headline;
  final String caption;
  final Color? iconColor;
  final Color? headlineColor;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      elevation: 0.5,
      shadowColor: Colors.black26,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Icon(icon, color: iconColor ?? AppTheme.primaryBlue, size: 28),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    headline,
                    style: textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: headlineColor ?? const Color(0xFF111827),
                    ),
                  ),
                  Text(
                    caption,
                    style: textTheme.bodySmall?.copyWith(color: const Color(0xFF6B7280)),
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

class _WhiteSection extends StatelessWidget {
  const _WhiteSection({
    required this.title,
    required this.leading,
    required this.child,
  });

  final String title;
  final IconData leading;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      elevation: 0.5,
      shadowColor: Colors.black12,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(leading, color: AppTheme.primaryBlue),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                ),
              ],
            ),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  const _ReviewCard({required this.detail, required this.textTheme});

  final TutorProfileDetail detail;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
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
                CircleAvatar(
                  radius: 18,
                  backgroundColor: AppTheme.primaryBlue.withValues(alpha: 0.12),
                  child: Text(
                    detail.reviewerName.isNotEmpty ? detail.reviewerName[0] : '?',
                    style: textTheme.titleSmall?.copyWith(color: AppTheme.primaryBlue),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        detail.reviewerName,
                        style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      Row(
                        children: List.generate(
                          5,
                          (i) => Icon(
                            Icons.star_rounded,
                            size: 18,
                            color: i < detail.reviewStars
                                ? const Color(0xFFF59E0B)
                                : const Color(0xFFE5E7EB),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              '"${detail.reviewText}"',
              style: textTheme.bodyLarge?.copyWith(height: 1.4),
            ),
            const SizedBox(height: 8),
            Text(
              detail.reviewedAgo,
              style: textTheme.labelSmall?.copyWith(color: const Color(0xFF6B7280)),
            ),
          ],
        ),
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar({required this.summary});

  final TutorSummary summary;

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 8,
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.fromLTRB(16, 12, 16, 12 + MediaQuery.paddingOf(context).bottom),
        child: Row(
          children: [
            OutlinedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Messaging opens after you sign in.')),
                );
              },
              icon: const Icon(Icons.mail_outline),
              label: const Text('Message'),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: FilledButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => BookSessionScreen(prefilledTutorName: summary.name),
                    ),
                  );
                },
                child: const Text('Book Session'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
