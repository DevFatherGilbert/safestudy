import 'package:flutter/material.dart';
import 'booking_screen.dart';

// ---------------------------------------------------------------------------
// Shared colour palette
// ---------------------------------------------------------------------------
const _blue = Color(0xFF2563EB);
const _green = Color(0xFF22C55E);
const _bg = Color(0xFFF0F4FF);
const _cardBg = Color(0xFFFFFFFF);
const _starYellow = Color(0xFFFACC15);
const _textPrimary = Color(0xFF0F172A);
const _textSecondary = Color(0xFF64748B);
const _inputBorder = Color(0xFFCBD5E1);
const _gold = Color(0xFFB8860B);
const _chipBorder = Color(0xFFCBD5E1);
const _surfaceCard = Color(0xFFF8FAFC);
const _availabilityBg = Color(0xFF1E3A8A);

// ---------------------------------------------------------------------------
// Tutor model
// ---------------------------------------------------------------------------
class Tutor {
  final String id;
  final String displayName;
  final String subject;
  final double rating;
  final int reviewCount;
  final double pricePerHour;
  final int experienceYears;
  final bool isVerifiedSafe;
  final bool isRemote;
  final String bio;
  final List<String> specialties;
  final Map<String, String> availability;
  final String nextSession;
  final List<TutorReview> reviews;
  final String? avatarImageUrl;

  const Tutor({
    required this.id,
    required this.displayName,
    required this.subject,
    required this.rating,
    required this.reviewCount,
    required this.pricePerHour,
    required this.experienceYears,
    required this.isVerifiedSafe,
    required this.isRemote,
    required this.bio,
    required this.specialties,
    required this.availability,
    required this.nextSession,
    required this.reviews,
    this.avatarImageUrl,
  });

  String get avatarInitials {
    final parts = displayName.trim().split(' ');
    if (parts.length >= 2) return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    // return displayName.substring(0, 2).toUpperCase();
    return displayName.length >= 2
    ? displayName.substring(0, 2).toUpperCase()
    : displayName.toUpperCase();
  }

  String priceLabel() => '\$${pricePerHour.toStringAsFixed(0)}/hr';

  // ── Sample data ────────────────────────────────────────────────────────
  static const sampleTutors = <Tutor>[
    Tutor(
      id: '1',
      displayName: 'Sarah Miller',
      subject: 'Mathematics Specialist',
      rating: 4.9,
      reviewCount: 120,
      pricePerHour: 25,
      experienceYears: 8,
      isVerifiedSafe: true,
      isRemote: true,
      bio: "I believe that math shouldn't be a source of anxiety. My approach focuses on conceptual understanding rather than rote memorization.",
      specialties: ['Calculus', 'Trigonometry', 'SAT Prep', 'Algebra II'],
      availability: {'Mon - Thu': '4PM – 8PM', 'Saturday': '9AM – 1PM', 'Sunday': 'Closed'},
      nextSession: 'Tomorrow at 4:30 PM',
      reviews: [],
    ),
    Tutor(
      id: '2',
      displayName: 'David Park',
      subject: 'Physics Expert',
      rating: 4.8,
      reviewCount: 87,
      pricePerHour: 50,
      experienceYears: 6,
      isVerifiedSafe: true,
      isRemote: false,
      bio: 'Physics doesn\'t have to be daunting. I use real-world examples and step-by-step problem solving to build confidence.',
      specialties: ['Mechanics', 'Thermodynamics', 'IB Physics', 'SAT Physics'],
      availability: {'Mon - Wed': '5PM – 9PM', 'Saturday': '10AM – 2PM', 'Sunday': 'Closed'},
      nextSession: 'Today at 6:00 PM',
      reviews: [],
    ),
    Tutor(
      id: '3',
      displayName: 'Amara Diallo',
      subject: 'English & Literature',
      rating: 4.7,
      reviewCount: 65,
      pricePerHour: 30,
      experienceYears: 5,
      isVerifiedSafe: true,
      isRemote: true,
      bio: 'From essay writing to literary analysis, I help students find their voice and express ideas with clarity and confidence.',
      specialties: ['Essay Writing', 'Creative Writing', 'IELTS', 'AP English'],
      availability: {'Tue - Thu': '3PM – 7PM', 'Saturday': '9AM – 12PM', 'Sunday': 'Closed'},
      nextSession: 'Tomorrow at 3:00 PM',
      reviews: [],
    ),
    Tutor(
      id: '4',
      displayName: 'James Okonkwo',
      subject: 'Biology & Chemistry',
      rating: 4.6,
      reviewCount: 44,
      pricePerHour: 35,
      experienceYears: 4,
      isVerifiedSafe: false,
      isRemote: true,
      bio: 'Science is a journey of discovery. I make complex biology and chemistry topics digestible with diagrams and real-life context.',
      specialties: ['Cell Biology', 'Organic Chemistry', 'GCSE Science', 'A-Level Bio'],
      availability: {'Mon': '4PM – 8PM', 'Wed': '4PM – 8PM', 'Friday': '3PM – 6PM'},
      nextSession: 'Friday at 4:00 PM',
      reviews: [],
    ),
  ];
}

class TutorReview {
  final String reviewerName;
  final String reviewerInitials;
  final double rating;
  final String text;
  final String timeAgo;

  const TutorReview({
    required this.reviewerName,
    required this.reviewerInitials,
    required this.rating,
    required this.text,
    required this.timeAgo,
  });
}

// ---------------------------------------------------------------------------
// TutorScreen  – browsable list of tutors
// ---------------------------------------------------------------------------
class TutorScreen extends StatefulWidget {
  const TutorScreen({super.key});

  @override
  State<TutorScreen> createState() => _TutorScreenState();
}

class _TutorScreenState extends State<TutorScreen> {
  String _searchQuery = '';
  String _selectedFilter = 'All';
  final _filters = ['All', 'Math', 'Science', 'English', 'Physics'];

  List<Tutor> get _filtered {
    return Tutor.sampleTutors.where((t) {
      final matchesSearch = _searchQuery.isEmpty ||
          t.displayName.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          t.subject.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesFilter = _selectedFilter == 'All' ||
          t.subject.toLowerCase().startsWith(_selectedFilter.toLowerCase()) ||
          t.specialties.any((s) => s.toLowerCase().contains(_selectedFilter.toLowerCase()));
      return matchesSearch && matchesFilter;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Top bar ─────────────────────────────────────────────────
            _TopBar(),
            // ── Search bar ───────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: _SearchBar(
                onChanged: (v) => setState(() => _searchQuery = v),
              ),
            ),
            // ── Filter chips ─────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 0, 0),
              child: SizedBox(
                height: 36,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _filters.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (_, i) {
                    final f = _filters[i];
                    final active = f == _selectedFilter;
                    return GestureDetector(
                      onTap: () => setState(() => _selectedFilter = f),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 6),
                        decoration: BoxDecoration(
                          color: active ? _blue : _cardBg,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: active ? _blue : _inputBorder,
                          ),
                        ),
                        child: Text(
                          f,
                          style: TextStyle(
                            color: active ? Colors.white : _textSecondary,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            // ── Results count ────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
              child: Text(
                '${_filtered.length} tutors found',
                style: const TextStyle(
                  fontSize: 13,
                  color: _textSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            // ── List ─────────────────────────────────────────────────────
            Expanded(
              child: _filtered.isEmpty
                  ? _EmptyState()
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                      itemCount: _filtered.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (_, i) => _TutorListCard(
                        tutor: _filtered[i],
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                TutorDetailScreen(tutor: _filtered[i]),
                          ),
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Top bar
// ---------------------------------------------------------------------------
class _TopBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_rounded,
                color: _textPrimary, size: 22),
            // onPressed: () => Navigator.maybePop(context),
            onPressed: () {
                if (Navigator.canPop(context)) {
                  Navigator.pop(context);
                } else {
                  Navigator.pushReplacementNamed(context, '/home');
                }
              },
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
          const SizedBox(width: 12),
          const Text(
            'Find a Tutor',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: _textPrimary,
            ),
          ),
          const Spacer(),
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: _cardBg,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: _inputBorder),
            ),
            child: const Icon(Icons.tune_rounded, color: _textSecondary, size: 18),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Search bar
// ---------------------------------------------------------------------------
class _SearchBar extends StatelessWidget {
  final ValueChanged<String> onChanged;
  const _SearchBar({required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: _cardBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _inputBorder),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        onChanged: onChanged,
        style: const TextStyle(fontSize: 14, color: _textPrimary),
        decoration: const InputDecoration(
          hintText: 'Search by name or subject…',
          hintStyle: TextStyle(color: _textSecondary, fontSize: 14),
          prefixIcon:
              Icon(Icons.search_rounded, color: _textSecondary, size: 20),
          border: InputBorder.none,
          contentPadding:
              EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Tutor list card
// ---------------------------------------------------------------------------
class _TutorListCard extends StatelessWidget {
  final Tutor tutor;
  final VoidCallback onTap;
  const _TutorListCard({required this.tutor, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: _cardBg,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Avatar
            CircleAvatar(
              radius: 30,
              backgroundColor: const Color(0xFFE0E7FF),
              child: Text(
                tutor.avatarInitials,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: _blue,
                ),
              ),
            ),
            const SizedBox(width: 14),
            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name + verified badge row
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          tutor.displayName,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: _textPrimary,
                          ),
                        ),
                      ),
                      if (tutor.isVerifiedSafe)
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: const Color(0xFFEFF6FF),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                                color: const Color(0xFFBFDBFE)),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.shield_rounded,
                                  size: 10, color: _blue),
                              SizedBox(width: 3),
                              Text(
                                'Verified',
                                style: TextStyle(
                                  fontSize: 10,
                                  color: _blue,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  // Subject
                  Text(
                    tutor.subject,
                    style: const TextStyle(
                      fontSize: 13,
                      color: _blue,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  // Specialties (first 3)
                  Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    children: tutor.specialties.take(3).map((s) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: _bg,
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: _inputBorder),
                        ),
                        child: Text(
                          s,
                          style: const TextStyle(
                              fontSize: 11,
                              color: _textSecondary,
                              fontWeight: FontWeight.w500),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 10),
                  // Bottom row: rating · remote · price
                  Row(
                    children: [
                      const Icon(Icons.star_rounded,
                          color: _starYellow, size: 14),
                      const SizedBox(width: 3),
                      Text(
                        tutor.rating.toStringAsFixed(1),
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: _textPrimary,
                        ),
                      ),
                      Text(
                        ' (${tutor.reviewCount})',
                        style: const TextStyle(
                            fontSize: 11, color: _textSecondary),
                      ),
                      if (tutor.isRemote) ...[
                        const SizedBox(width: 8),
                        const Icon(Icons.wifi_rounded,
                            size: 13, color: _green),
                        const SizedBox(width: 3),
                        const Text(
                          'Remote',
                          style: TextStyle(
                              fontSize: 11,
                              color: _green,
                              fontWeight: FontWeight.w600),
                        ),
                      ],
                      const Spacer(),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text:
                                  '\$${tutor.pricePerHour.toStringAsFixed(0)}',
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w900,
                                color: _textPrimary,
                              ),
                            ),
                            const TextSpan(
                              text: '/hr',
                              style: TextStyle(
                                  fontSize: 11, color: _textSecondary),
                            ),
                          ],
                        ),
                      ),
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

// ---------------------------------------------------------------------------
// Empty state
// ---------------------------------------------------------------------------
class _EmptyState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFFEFF6FF),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(Icons.search_off_rounded,
                size: 48, color: _blue),
          ),
          const SizedBox(height: 16),
          const Text(
            'No tutors found',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: _textPrimary,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Try a different search or filter.',
            style: TextStyle(fontSize: 14, color: _textSecondary),
          ),
        ],
      ),
    );
  }
}

// ===========================================================================
// TutorDetailScreen  (full profile — same as tutor_detail_screen.dart)
// ===========================================================================
class TutorDetailScreen extends StatelessWidget {
  const TutorDetailScreen({super.key, required this.tutor});
  final Tutor tutor;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: _BottomBar(tutor: tutor),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _HeroSection(tutor: tutor)),
          SliverToBoxAdapter(child: _InfoSection(tutor: tutor)),
          SliverToBoxAdapter(child: _TeachingStyleCard(tutor: tutor)),
          SliverToBoxAdapter(child: _AvailabilityCard(tutor: tutor)),
          if (tutor.reviews.isNotEmpty)
            SliverToBoxAdapter(child: _FeedbackSection(tutor: tutor)),
          const SliverToBoxAdapter(child: SizedBox(height: 32)),
        ],
      ),
    );
  }
}

// ── Hero ────────────────────────────────────────────────────────────────────
class _HeroSection extends StatelessWidget {
  const _HeroSection({required this.tutor});
  final Tutor tutor;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox(
            height: 260, // 🔽 reduce this value (try 250, 220, etc.)
          width: double.infinity,
          child: tutor.avatarImageUrl != null
              ?
              Image.network(
                  tutor.avatarImageUrl!,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    color: Colors.grey,
                    child: Center(child: Text(tutor.avatarInitials)),
                  ),
                )
              : Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF1E3A5F), Color(0xFF0F2040)],
                    ),
                  ),
                  child: Center(
                    child: Text(
                      tutor.avatarInitials,
                      style: const TextStyle(
                        fontSize: 96,
                        fontWeight: FontWeight.w900,
                        color: Colors.white38,
                      ),
                    ),
                  ),
                ),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: CircleAvatar(
              backgroundColor: Colors.white,
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.black87),
                onPressed: () => Navigator.maybePop(context),
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 0,
          right: 0,
          child: Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            color: _gold,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'EXPERIENCE',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2,
                  ),
                ),
                Text(
                  '${tutor.experienceYears} Years',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ── Info ────────────────────────────────────────────────────────────────────
class _InfoSection extends StatelessWidget {
  const _InfoSection({required this.tutor});
  final Tutor tutor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _StatusChip(
                  icon: Icons.shield_outlined,
                  label: 'Verified Safe',
                  color: _blue),
              const SizedBox(width: 8),
              if (tutor.isRemote)
                _StatusChip(
                    icon: Icons.location_on_outlined,
                    label: 'Remote',
                    color: Color(0xFF16A34A)),
            ],
          ),
          const SizedBox(height: 10),
          Text(tutor.displayName,
              style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  color: Colors.black87,
                  height: 1.1)),
          const SizedBox(height: 4),
          Text(tutor.subject,
              style: const TextStyle(
                  fontSize: 16, fontWeight: FontWeight.w600, color: _blue)),
          const SizedBox(height: 14),
          Container(
            decoration: BoxDecoration(
              color: _surfaceCard,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.star_rounded,
                              color: _starYellow, size: 20),
                          const SizedBox(width: 4),
                          Text(tutor.rating.toStringAsFixed(1),
                              style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.black87)),
                        ],
                      ),
                      Text('${tutor.reviewCount} reviews',
                          style: const TextStyle(
                              fontSize: 12, color: Colors.black54)),
                    ],
                  ),
                ),
                Container(
                    width: 1, height: 40, color: const Color(0xFFE2E8F0)),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(tutor.priceLabel(),
                            style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w900,
                                color: Colors.black87)),
                        const Text('Starting rate',
                            style: TextStyle(
                                fontSize: 12, color: Colors.black54)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Teaching Style ──────────────────────────────────────────────────────────
class _TeachingStyleCard extends StatelessWidget {
  const _TeachingStyleCard({required this.tutor});
  final Tutor tutor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Container(
        decoration: BoxDecoration(
          color: _surfaceCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Text('📚', style: TextStyle(fontSize: 18)),
                SizedBox(width: 8),
                Text('Teaching Style',
                    style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: Colors.black87)),
              ],
            ),
            const SizedBox(height: 12),
            Text(tutor.bio,
                style: const TextStyle(
                    fontSize: 14, color: Colors.black54, height: 1.6)),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: tutor.specialties
                  .map((s) => _SpecialtyChip(label: s))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Availability ─────────────────────────────────────────────────────────────
class _AvailabilityCard extends StatelessWidget {
  const _AvailabilityCard({required this.tutor});
  final Tutor tutor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Container(
        decoration: BoxDecoration(
          color: _availabilityBg,
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Availability',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w800)),
            const SizedBox(height: 14),
            ...tutor.availability.entries.map(
              (e) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(e.key,
                        style: const TextStyle(
                            color: Colors.white70, fontSize: 14)),
                    Text(
                      e.value,
                      style: TextStyle(
                        color: e.value == 'Closed'
                            ? Colors.redAccent[100]
                            : Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 12),
              child: Divider(color: Colors.white24, height: 1),
            ),
            const Text('NEXT AVAILABLE SESSION',
                style: TextStyle(
                    color: Colors.white54,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.1)),
            const SizedBox(height: 6),
            Text(tutor.nextSession,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w900)),
          ],
        ),
      ),
    );
  }
}

// ── Feedback ─────────────────────────────────────────────────────────────────
class _FeedbackSection extends StatelessWidget {
  const _FeedbackSection({required this.tutor});
  final Tutor tutor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.chat_bubble_outline_rounded,
                  size: 20, color: Colors.black87),
              SizedBox(width: 8),
              Text('Recent Feedback',
                  style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                      color: Colors.black87)),
            ],
          ),
          const SizedBox(height: 14),
          ...tutor.reviews.map((r) => _ReviewCard(review: r)),
        ],
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  const _ReviewCard({required this.review});
  final TutorReview review;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: _surfaceCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: const Color(0xFFE2E8F0),
                child: Text(review.reviewerInitials,
                    style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: Colors.black54)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(review.reviewerName,
                        style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                            color: Colors.black87)),
                    Row(
                      children: List.generate(
                        5,
                        (i) => Icon(Icons.star_rounded,
                            size: 14,
                            color: i < review.rating.round()
                                ? _starYellow
                                : Colors.black12),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(review.text,
              style: const TextStyle(
                  fontSize: 13,
                  color: Colors.black54,
                  height: 1.55,
                  fontStyle: FontStyle.italic)),
          const SizedBox(height: 8),
          Text(review.timeAgo,
              style: const TextStyle(fontSize: 11, color: Colors.black38)),
        ],
      ),
    );
  }
}

// ── Bottom bar ───────────────────────────────────────────────────────────────
class _BottomBar extends StatelessWidget {
  const _BottomBar({required this.tutor});
  final Tutor tutor;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Color(0xFFE2E8F0))),
        ),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  side: const BorderSide(color: _blue),
                  foregroundColor: _blue,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {},
                icon: const Icon(Icons.mail_outline_rounded, size: 18),
                label: const Text('Message',
                    style: TextStyle(fontWeight: FontWeight.w700)),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 2,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: _blue,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const BookingScreen(),
                      ),
                    );
                  },
                // Navigator.pushNamed(context, '/booking-form', arguments: tutor),
                    // Navigator.pushNamed(context, '/booking-form', arguments: tutor),
                child: const Text('Book Session',
                    style: TextStyle(
                        fontWeight: FontWeight.w800, fontSize: 15)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Reusable chips ────────────────────────────────────────────────────────────
class _StatusChip extends StatelessWidget {
  const _StatusChip(
      {required this.icon, required this.label, required this.color});
  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: color),
          const SizedBox(width: 4),
          Text(label,
              style: TextStyle(
                  color: color, fontSize: 12, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

class _SpecialtyChip extends StatelessWidget {
  const _SpecialtyChip({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _chipBorder),
      ),
      child: Text(label,
          style: const TextStyle(
              fontSize: 13,
              color: Colors.black54,
              fontWeight: FontWeight.w500)),
    );
  }
}