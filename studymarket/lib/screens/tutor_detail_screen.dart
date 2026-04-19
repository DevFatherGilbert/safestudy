import 'package:flutter/material.dart';

import '../app/routes.dart';
import '../models/user.dart';

/// Tutor commerce detail — opened via [Navigator.pushNamed] with a [Tutor] argument.
class TutorDetailScreen extends StatelessWidget {
  const TutorDetailScreen({super.key, required this.tutor});

  final Tutor tutor;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(tutor.displayName),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          CircleAvatar(
            radius: 40,
            backgroundColor: cs.primaryContainer,
            child: Text(
              tutor.avatarInitials,
              style: textTheme.headlineSmall?.copyWith(
                color: cs.onPrimaryContainer,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text('Subject', style: textTheme.labelMedium?.copyWith(color: cs.onSurfaceVariant)),
          Text(tutor.subject, style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 16),
          Text('Rating', style: textTheme.labelMedium?.copyWith(color: cs.onSurfaceVariant)),
          Text(
            tutor.formattedRating(decimals: 1, showCount: true),
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 16),
          Text('Price per session', style: textTheme.labelMedium?.copyWith(color: cs.onSurfaceVariant)),
          Text(
            tutor.priceLabel(),
            style: textTheme.headlineSmall?.copyWith(color: cs.primary, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 28),
          FilledButton(
            onPressed: () {
              Navigator.pushNamed(
                context,
                AppRoutes.bookingForm,
                arguments: tutor,
              );
            },
            child: const Text('Book Session'),
          ),
        ],
      ),
    );
  }
}
