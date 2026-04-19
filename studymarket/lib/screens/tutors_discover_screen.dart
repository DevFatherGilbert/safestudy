import 'package:flutter/material.dart';

import '../app/routes.dart';
import '../models/tutor_catalog.dart';
import '../theme/theme.dart';
import '../widgets/study_safe_app_bar.dart';
import '../widgets/tutor_card.dart';

/// Tutors tab — reuses [TutorCard] and named routes (same flow as Home grid).
class TutorsDiscoverScreen extends StatelessWidget {
  const TutorsDiscoverScreen({super.key, required this.safeModeEnabled});

  final bool safeModeEnabled;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return CustomScrollView(
      slivers: [
        const SliverToBoxAdapter(child: StudySafeAppBar()),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          sliver: SliverToBoxAdapter(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search tutors, subjects, or schools…',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(28),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
              ),
              readOnly: true,
              onTap: safeModeEnabled
                  ? null
                  : () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Search will connect to your directory later.')),
                      );
                    },
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          sliver: SliverToBoxAdapter(
            child: Text(
              'Recommended for you',
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppTheme.primaryBlue,
              ),
            ),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 12)),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, i) {
                if (i >= TutorCatalog.tutors.length) {
                  return const SizedBox(height: 80);
                }
                final tutor = TutorCatalog.tutors[i];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: TutorCard(
                    tutor: tutor,
                    safeModeEnabled: safeModeEnabled,
                    compact: false,
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        AppRoutes.tutorDetail,
                        arguments: tutor,
                      );
                    },
                  ),
                );
              },
              childCount: TutorCatalog.tutors.length + 1,
            ),
          ),
        ),
      ],
    );
  }
}
