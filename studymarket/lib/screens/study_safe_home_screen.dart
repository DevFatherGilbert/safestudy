import 'package:flutter/material.dart';

import '../app/routes.dart';
import '../models/study_safe_models.dart';
import '../models/tutor_catalog.dart';
import '../models/user.dart';
import '../theme/theme.dart';
import '../widgets/study_safe_app_bar.dart';
import '../widgets/tutor_card.dart';

/// Student dashboard — **extended** with Safe Mode toggle, subject [Set] chips,
/// and a tutor [GridView] using reusable [TutorCard]s + named routes.
class StudySafeHomeScreen extends StatefulWidget {
  const StudySafeHomeScreen({
    super.key,
    required this.isSafeMode,
    required this.onSafeModeChanged,
  });

  final bool isSafeMode;
  final ValueChanged<bool> onSafeModeChanged;

  @override
  State<StudySafeHomeScreen> createState() => _StudySafeHomeScreenState();
}

class _StudySafeHomeScreenState extends State<StudySafeHomeScreen> {
  /// Demonstrates a [Set] for multi-select “focus subjects” (catalog keys).
  Set<String> _focusSubjects = TutorCatalog.defaultSelectedSubjects();

  static const _paths = [
    StudyPathItem(
      title: 'Math',
      subtitle: 'Advanced Algebra & Geometry',
      icon: '➕',
      tint: 0xFFDBEAFE,
      isActive: true,
      large: true,
    ),
    StudyPathItem(
      title: 'Science',
      subtitle: 'Biology Basics',
      icon: '⚗️',
      tint: 0xFFD1FAE5,
      large: false,
    ),
    StudyPathItem(
      title: 'English',
      subtitle: 'Creative Writing',
      icon: '📖',
      tint: 0xFFFEF3C7,
      large: false,
    ),
  ];

  void _openTutorDetail(BuildContext context, Tutor tutor) {
    if (widget.isSafeMode) return;
    Navigator.pushNamed(context, AppRoutes.tutorDetail, arguments: tutor);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: StudySafeAppBar(
            onAvatarTap: () {
              if (widget.isSafeMode) return;
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Profile menu — connect your account later.')),
              );
            },
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
          sliver: SliverToBoxAdapter(
            child: _SafeModeToggleRow(
              enabled: widget.isSafeMode,
              onChanged: widget.onSafeModeChanged,
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Focus subjects (Set)',
                  style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: TutorCatalog.categories.entries.map((e) {
                    final selected = _focusSubjects.contains(e.key);
                    return FilterChip(
                      label: Text(e.value),
                      selected: selected,
                      onSelected: widget.isSafeMode
                          ? null
                          : (on) {
                              setState(() {
                                if (on) {
                                  _focusSubjects.add(e.key);
                                } else {
                                  _focusSubjects.remove(e.key);
                                }
                              });
                            },
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              _ProgressHeroCard(textTheme: textTheme),
              const SizedBox(height: 24),
              _SectionHeader(
                title: 'Study Path',
                actionLabel: 'View All',
                onAction: () {},
              ),
              const SizedBox(height: 12),
              _StudyPathGrid(paths: _paths),
              const SizedBox(height: 28),
              _SectionHeader(
                title: 'Top Local Tutors',
                actionLabel: 'Explore',
                onAction: () {},
              ),
              const SizedBox(height: 12),
            ]),
          ),
        ),
        // Tutor commerce grid (capstone requirement: GridView on Home).
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          sliver: SliverGrid(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.82,
            ),
            delegate: SliverChildBuilderDelegate(
              (context, i) {
                final tutor = TutorCatalog.tutors[i];
                return TutorCard(
                  tutor: tutor,
                  safeModeEnabled: widget.isSafeMode,
                  compact: true,
                  onTap: () => _openTutorDetail(context, tutor),
                );
              },
              childCount: TutorCatalog.tutors.length,
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          sliver: SliverToBoxAdapter(
            child: Align(
              alignment: Alignment.centerLeft,
              child: FilledButton.tonalIcon(
                onPressed: widget.isSafeMode
                    ? null
                    : () => Navigator.pushNamed(context, AppRoutes.bookingForm),
                icon: const Icon(Icons.edit_calendar_outlined),
                label: const Text('Open booking form'),
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 100),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              Text(
                'Nearby Providers',
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppTheme.primaryBlue,
                ),
              ),
              const SizedBox(height: 12),
              ...NearbyProvider.sample.map(
                (p) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _ProviderTile(provider: p, cs: cs, textTheme: textTheme),
                ),
              ),
            ]),
          ),
        ),
      ],
    );
  }
}

/// Home-only control that flips global Safe Mode in [StudySafeShell].
class _SafeModeToggleRow extends StatelessWidget {
  const _SafeModeToggleRow({
    required this.enabled,
    required this.onChanged,
  });

  final bool enabled;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          children: [
            Icon(
              enabled ? Icons.lock_person_rounded : Icons.shield_moon_outlined,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Study Safe Mode', style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                  Text(
                    enabled
                        ? 'Overlay is locking navigation — use parent PIN to exit.'
                        : 'Turn on to block distractions with a full-screen focus lock.',
                    style: textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            Switch(
              value: enabled,
              onChanged: onChanged,
            ),
          ],
        ),
      ),
    );
  }
}

class _ProgressHeroCard extends StatelessWidget {
  const _ProgressHeroCard({required this.textTheme});

  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppTheme.primaryBlue, AppTheme.primaryBlueDeep],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryBlue.withValues(alpha: 0.35),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Current Progress',
                style: textTheme.labelLarge?.copyWith(
                  color: Colors.white.withValues(alpha: 0.85),
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.limeAccent,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'PRO',
                  style: textTheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF365314),
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Level 12',
            style: textTheme.headlineMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Text(
                'Curriculum Mastery',
                style: textTheme.bodyMedium?.copyWith(color: Colors.white.withValues(alpha: 0.9)),
              ),
              const Spacer(),
              Text(
                '78%',
                style: textTheme.titleMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: 0.78,
              minHeight: 10,
              backgroundColor: Colors.white.withValues(alpha: 0.2),
              valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.limeAccent),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(Icons.trending_up, size: 18, color: Colors.white.withValues(alpha: 0.85)),
              const SizedBox(width: 6),
              Text(
                'Up 5% from last week',
                style: textTheme.labelLarge?.copyWith(
                  color: Colors.white.withValues(alpha: 0.85),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.actionLabel,
    required this.onAction,
  });

  final String title;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Row(
      children: [
        Text(
          title,
          style: textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
            color: AppTheme.primaryBlue,
          ),
        ),
        const Spacer(),
        TextButton(
          onPressed: onAction,
          child: Text(actionLabel, style: const TextStyle(fontWeight: FontWeight.w600)),
        ),
      ],
    );
  }
}

class _StudyPathGrid extends StatelessWidget {
  const _StudyPathGrid({required this.paths});

  final List<StudyPathItem> paths;

  @override
  Widget build(BuildContext context) {
    final large = paths.firstWhere((e) => e.large);
    final small = paths.where((e) => !e.large).toList();

    return SizedBox(
      height: 220,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(flex: 5, child: _PathCard(item: large)),
          const SizedBox(width: 12),
          Expanded(
            flex: 4,
            child: Column(
              children: [
                Expanded(child: _PathCard(item: small[0])),
                const SizedBox(height: 12),
                Expanded(child: _PathCard(item: small[1])),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PathCard extends StatelessWidget {
  const _PathCard({required this.item});

  final StudyPathItem item;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    final titleStyle = (item.large ? textTheme.titleMedium : textTheme.titleSmall)?.copyWith(
      fontWeight: FontWeight.w700,
      color: AppTheme.primaryBlue,
    );
    final subtitleStyle = textTheme.bodySmall?.copyWith(
      color: const Color(0xFF6B7280),
      fontSize: item.large ? null : 11,
    );

    final core = [
      CircleAvatar(
        radius: item.large ? 22 : 18,
        backgroundColor: Color(item.tint),
        child: Text(item.icon, style: TextStyle(fontSize: item.large ? 20 : 16)),
      ),
      if (item.large) const Spacer() else const SizedBox(height: 6),
      Text(item.title, style: titleStyle),
      const SizedBox(height: 2),
      Text(
        item.subtitle,
        style: subtitleStyle,
        maxLines: item.large ? 2 : 1,
        overflow: TextOverflow.ellipsis,
      ),
      if (item.isActive) ...[
        const SizedBox(height: 8),
        Align(
          alignment: Alignment.centerLeft,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFDBEAFE),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'Active',
              style: textTheme.labelSmall?.copyWith(
                color: AppTheme.primaryBlue,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    ];

    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      elevation: 1,
      shadowColor: Colors.black26,
      child: Padding(
        padding: EdgeInsets.all(item.large ? 14 : 10),
        child: item.large
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: core,
              )
            : Align(
                alignment: Alignment.topLeft,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: core,
                ),
              ),
      ),
    );
  }
}

class _ProviderTile extends StatelessWidget {
  const _ProviderTile({
    required this.provider,
    required this.cs,
    required this.textTheme,
  });

  final NearbyProvider provider;
  final ColorScheme cs;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFF3F4F6),
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.school, color: cs.primary),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          provider.name,
                          style: textTheme.titleSmall?.copyWith(
                            color: AppTheme.primaryBlue,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFEF9C3),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.verified_user, size: 14, color: AppTheme.goldBadge),
                            const SizedBox(width: 4),
                            Text(
                              'SAFE',
                              style: textTheme.labelSmall?.copyWith(
                                color: const Color(0xFF854D0E),
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    provider.description,
                    style: textTheme.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Icon(Icons.place_outlined, size: 16, color: cs.onSurfaceVariant),
                      const SizedBox(width: 4),
                      Text(
                        '${provider.distanceMiles} miles away',
                        style: textTheme.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                      ),
                      if (provider.govApproved) ...[
                        const SizedBox(width: 12),
                        Icon(Icons.verified, size: 16, color: cs.secondary),
                        const SizedBox(width: 4),
                        Text(
                          'Govt. Approved',
                          style: textTheme.bodySmall?.copyWith(
                            color: cs.secondary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ],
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
