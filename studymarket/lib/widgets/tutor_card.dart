import 'package:flutter/material.dart';

import '../models/user.dart';

/// Reusable tutor tile used on Home (GridView) and Tutors tab.
class TutorCard extends StatelessWidget {
  const TutorCard({
    super.key,
    required this.tutor,
    required this.onTap,
    this.safeModeEnabled = false,
    this.compact = false,
  });

  final Tutor tutor;
  final VoidCallback onTap;

  /// When Study Safe Mode is ON, taps are ignored (learning lock).
  final bool safeModeEnabled;

  /// Slightly denser layout for grids with tight aspect ratios.
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final card = Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: safeModeEnabled ? null : onTap,
        child: Padding(
          padding: EdgeInsets.all(compact ? 10 : 14),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: compact ? 20 : 24,
                    backgroundColor: cs.primaryContainer,
                    child: Text(
                      tutor.avatarInitials,
                      style: textTheme.titleSmall?.copyWith(
                        color: cs.onPrimaryContainer,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    Icons.star_rounded,
                    color: cs.secondary,
                    size: compact ? 18 : 22,
                  ),
                  Text(
                    tutor.averageRating.toStringAsFixed(1),
                    style: textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ],
              ),
              SizedBox(height: compact ? 8 : 12),
              Text(
                tutor.displayName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 4),
              Text(
                tutor.subject,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: textTheme.bodySmall?.copyWith(color: cs.onSurfaceVariant),
              ),
              SizedBox(height: compact ? 10 : 14),
              Text(
                tutor.priceLabel(),
                style: textTheme.titleSmall?.copyWith(
                  color: cs.primary,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      ),
    );

    if (safeModeEnabled) {
      return Opacity(
        opacity: 0.45,
        child: AbsorbPointer(child: card),
      );
    }
    return card;
  }
}
