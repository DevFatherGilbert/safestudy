import 'package:flutter/material.dart';
import './profile_screen.dart';
// ---------------------------------------------------------------------------
// Stub models – replace with your real imports
// ---------------------------------------------------------------------------
class Product {
  final String id, title, category;
  final double price;
  const Product({required this.id, required this.title, required this.category, required this.price});

  static const sampleProducts = <Product>[];
}

// ---------------------------------------------------------------------------
// Color constants (from the screenshot)
// ---------------------------------------------------------------------------
const _blue = Color(0xFF2563EB);
const _blueDark = Color(0xFF1D4ED8);
const _green = Color(0xFF22C55E);
const _greenDark = Color(0xFF16A34A);
const _bg = Color(0xFFF0F4FF);
const _cardBg = Color(0xFFFFFFFF);
const _starYellow = Color(0xFFFACC15);
const _safeGold = Color(0xFFD97706);
const _textPrimary = Color(0xFF0F172A);
const _textSecondary = Color(0xFF64748B);

// ---------------------------------------------------------------------------
// Data models for the home page sections
// ---------------------------------------------------------------------------
class _StudyPathItem {
  final String subject, subtitle, status;
  final IconData icon;
  final Color iconBg, iconColor;
  final bool isLarge;
  const _StudyPathItem({
    required this.subject,
    required this.subtitle,
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    this.status = '',
    this.isLarge = false,
  });
}

class _TutorItem {
  final String name, specialty, initials;
  final double rating, pricePerHour;
  const _TutorItem({
    required this.name,
    required this.specialty,
    required this.initials,
    required this.rating,
    required this.pricePerHour,
  });
}

class _ProviderItem {
  final String name, description, distance;
  final bool isSafe, isGovApproved;
  const _ProviderItem({
    required this.name,
    required this.description,
    required this.distance,
    this.isSafe = false,
    this.isGovApproved = false,
  });
}

// ---------------------------------------------------------------------------
// HomeScreen
// ---------------------------------------------------------------------------
class HomeScreen extends StatefulWidget {
  final bool studyMode;
  final VoidCallback onToggleStudyMode;

  const HomeScreen({
    super.key,
    required this.studyMode,
    required this.onToggleStudyMode,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _navIndex = 0;

  // ── sample data ──────────────────────────────────────────────────────────
  final _studyPaths = const [
    _StudyPathItem(
      subject: 'Math',
      subtitle: 'Advanced\nAlgebra &\nGeometry',
      icon: Icons.calculate_rounded,
      iconBg: Color(0xFFEFF6FF),
      iconColor: _blue,
      status: 'Active',
      isLarge: true,
    ),
    _StudyPathItem(
      subject: 'Science',
      subtitle: 'Biology Basics',
      icon: Icons.science_rounded,
      iconBg: Color(0xFFF0FDF4),
      iconColor: _green,
    ),
    _StudyPathItem(
      subject: 'English',
      subtitle: 'Creative Writing',
      icon: Icons.menu_book_rounded,
      iconBg: Color(0xFFFFFBEB),
      iconColor: Color(0xFFD97706),
    ),
  ];

  final _tutors = const [
    _TutorItem(
      name: 'Sarah Jenkins',
      specialty: 'Math Specialist',
      initials: 'SJ',
      rating: 4.9,
      pricePerHour: 45,
    ),
    _TutorItem(
      name: 'David Park',
      specialty: 'Physics Expert',
      initials: 'DP',
      rating: 4.8,
      pricePerHour: 50,
    ),
  ];

  final _providers = const [
    _ProviderItem(
      name: "St. Mary's Academy Center",
      description: 'Primary & Secondary Education',
      distance: '0.8 miles away',
      isSafe: true,
      isGovApproved: true,
    ),
    _ProviderItem(
      name: 'North Hills Learning Hub',
      description: 'Holistic Prep & Exam Support',
      distance: '1.2 miles away',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: widget.studyMode
          ? _buildStudyModeContent()
          : _buildNormalContent(),
      bottomNavigationBar: _BottomNavBar(
        currentIndex: _navIndex,

        onTap: (i) {
  setState(() => _navIndex = i);

  switch (i) {
    case 0:
      Navigator.pushNamed(context, '/home');
      break;
    case 1:
      Navigator.pushNamed(context, '/tutors');
      break;
    case 2:
      Navigator.pushNamed(context, '/progress');
      break;
    case 3:
      Navigator.pushNamed(context, '/profile');
      break;
  }
}
        // onTap: (i) => setState(() => _navIndex = i),
      ),
    );
  }

  // ── Normal mode ────────────────────────────────────────────────────────
  Widget _buildNormalContent() {
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          // App bar
          SliverToBoxAdapter(child: _TopBar()),
          // Progress card
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: _ProgressCard(),
            ),
          ),
          // Study Path
          SliverToBoxAdapter(child: _SectionHeader(title: 'Study Path', actionLabel: 'View All', onAction: () {})),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: _StudyPathGrid(items: _studyPaths),
            ),
          ),
          // Top Local Tutors
          SliverToBoxAdapter(child: _SectionHeader(title: 'Booked Tutors', actionLabel: 'Explore', onAction: () {})),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 160,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _tutors.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (_, i) => _TutorCard(tutor: _tutors[i]),
              ),
            ),
          ),
          // Nearby Providers
          SliverToBoxAdapter(child: _SectionHeader(title: 'Nearby Providers', actionLabel: '', onAction: null)),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
              child: Column(
                children: _providers.map((p) => _ProviderCard(provider: p)).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Study mode ────────────────────────────────────────────────────────
  Widget _buildStudyModeContent() {
    return SafeArea(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF6FF),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(Icons.school_rounded, size: 64, color: _blue),
              ),
              const SizedBox(height: 24),
              const Text(
                'Study Safe Mode Active',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: _textPrimary),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text(
                'Focus on learning without marketplace distractions',
                style: TextStyle(fontSize: 15, color: _textSecondary),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              FilledButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.lock),
                label: const Text('Enter Study Safe Mode'),
                style: FilledButton.styleFrom(
                  backgroundColor: _blue,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: widget.onToggleStudyMode,
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: _blue),
                  foregroundColor: _blue,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Exit Study Mode'),
              ),
            ],
          ),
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
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
      child: Row(
        children: [
          // const Icon(Icons.shield_rounded, color: _blue, size: 26),
          const SizedBox(width: 8),
          const Text(
            'StudySafe',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: _textPrimary,
            ),
          ),
          const Spacer(),
          CircleAvatar(
            radius: 20,
            backgroundColor: const Color(0xFFE0E7FF),
            child: const Icon(Icons.person_rounded, color: _blue, size: 22),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Progress card (blue gradient)
// ---------------------------------------------------------------------------
class _ProgressCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF2563EB), Color(0xFF1E40AF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header row
          Row(
            children: [
              const Text(
                'Current Progress',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: _green,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'PRO',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 6),

          const Text(
            'Level 12',
            style: TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.w900,
            ),
          ),

          const SizedBox(height: 14),

          // Mastery row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'Curriculum Mastery',
                style: TextStyle(color: Colors.white70, fontSize: 13),
              ),
              Text(
                '78%',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // Progress bar
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: 0.78,
              minHeight: 8,
              backgroundColor: Colors.white24,
              valueColor: const AlwaysStoppedAnimation<Color>(_green),
            ),
          ),

          const SizedBox(height: 12),

          // ⭐ NEW: Study stats row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              // Streak
              Row(
                children: [
                  Icon(Icons.local_fire_department_rounded,
                      color: Colors.orange, size: 16),
                  SizedBox(width: 4),
                  Text(
                    '7 Day Streak',
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ),

              // Hours
              Row(
                children: [
                  Icon(Icons.timer_outlined,
                      color: Colors.white70, size: 14),
                  SizedBox(width: 4),
                  Text(
                    '12h this week',
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 10),

          // Trend row (existing)
          Row(
            children: const [
              Icon(Icons.trending_up_rounded,
                  color: Colors.white70, size: 14),
              SizedBox(width: 4),
              Text(
                'Up 5% from last week',
                style: TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // 🎯 NEW: Next goal box
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Row(
              children: [
                Icon(Icons.flag_rounded, color: Colors.white, size: 16),
                SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'Next Goal: Finish Algebra Chapter 3',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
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



// ---------------------------------------------------------------------------
// Section header
// ---------------------------------------------------------------------------
class _SectionHeader extends StatelessWidget {
  final String title, actionLabel;
  final VoidCallback? onAction;

  const _SectionHeader({required this.title, required this.actionLabel, this.onAction});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: _textPrimary,
            ),
          ),
          const Spacer(),
          if (actionLabel.isNotEmpty)
            GestureDetector(
              onTap: onAction,
              child: Text(
                actionLabel,
                style: const TextStyle(
                  color: _blue,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Study Path Grid  (1 large card left, 2 small stacked right)
// ---------------------------------------------------------------------------
class _StudyPathGrid extends StatelessWidget {
  final List<_StudyPathItem> items;
  const _StudyPathGrid({required this.items});

  @override
  Widget build(BuildContext context) {
    final large = items.first;
    final small = items.skip(1).toList();
    if (items.length < 3) {
        return const SizedBox();
      }

    return SizedBox(
      height: 220,
      child: Row(
        children: [
          // Large card
          Expanded(
            child: _StudyPathCardLarge(item: large),
          ),
          const SizedBox(width: 12),
          // Two small stacked
          Expanded(
            child: Column(
              children: [
                Expanded(child: _StudyPathCardSmall(item: small[0])),
                const SizedBox(height: 10),
                Expanded(child: _StudyPathCardSmall(item: small[1])),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StudyPathCardLarge extends StatelessWidget {
  final _StudyPathItem item;
  const _StudyPathCardLarge({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: item.iconBg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(item.icon, color: item.iconColor, size: 26),
          ),
          const Spacer(),
          Text(
            item.subject,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: _textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            item.subtitle,
            style: const TextStyle(fontSize: 13, color: _textSecondary, height: 1.4),
          ),
          const SizedBox(height: 10),
          if (item.status.isNotEmpty)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFFEFF6FF),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFFBFDBFE)),
              ),
              child: Text(
                item.status,
                style: const TextStyle(
                  color: _blue,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _StudyPathCardSmall extends StatelessWidget {
  final _StudyPathItem item;
  const _StudyPathCardSmall({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: _cardBg,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: item.iconBg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(item.icon, color: item.iconColor, size: 20),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  item.subject,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: _textPrimary,
                  ),
                ),
                Text(
                  item.subtitle.replaceAll('\n', ' '),
                  style: const TextStyle(fontSize: 11, color: _textSecondary),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Tutor Card (horizontal scroll)
// ---------------------------------------------------------------------------
class _TutorCard extends StatelessWidget {
  final _TutorItem tutor;
  const _TutorCard({required this.tutor});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260,
      padding: const EdgeInsets.all(14),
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
            radius: 28,
            backgroundColor: const Color(0xFFE2E8F0),
            child: Text(
              tutor.initials,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: _textSecondary,
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  tutor.name,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: _textPrimary,
                  ),
                ),
                Text(
                  tutor.specialty,
                  style: const TextStyle(
                    fontSize: 12,
                    color: _green,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.star_rounded, color: _starYellow, size: 14),
                    const SizedBox(width: 2),
                    Text(
                      tutor.rating.toStringAsFixed(1),
                      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: _textPrimary),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Text(
                      '\$${tutor.pricePerHour.toStringAsFixed(0)}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: _textPrimary,
                      ),
                    ),
                    const Text(
                      '/hr',
                      style: TextStyle(fontSize: 12, color: _textSecondary),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: _blue,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'Book Now',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Provider Card
// ---------------------------------------------------------------------------
class _ProviderCard extends StatelessWidget {
  final _ProviderItem provider;
  const _ProviderCard({required this.provider});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _cardBg,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: const Color(0xFFEFF6FF),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.school_rounded, color: _blue, size: 24),
          ),
          const SizedBox(width: 12),
          // Details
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
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: _textPrimary,
                        ),
                      ),
                    ),
                    if (provider.isSafe) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFEF3C7),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: const Color(0xFFFCD34D)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            Icon(Icons.verified_rounded, size: 10, color: _safeGold),
                            SizedBox(width: 3),
                            Text(
                              'SAFE',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: _safeGold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  provider.description,
                  style: const TextStyle(fontSize: 12, color: _textSecondary),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.location_on_outlined, size: 13, color: _textSecondary),
                    const SizedBox(width: 2),
                    Text(
                      provider.distance,
                      style: const TextStyle(fontSize: 12, color: _textSecondary),
                    ),
                    if (provider.isGovApproved) ...[
                      const SizedBox(width: 8),
                      const Icon(Icons.verified_user_outlined, size: 13, color: _green),
                      const SizedBox(width: 2),
                      const Text(
                        'Govt. Approved',
                        style: TextStyle(
                          fontSize: 12,
                          color: _green,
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
    );
  }
}

// ---------------------------------------------------------------------------
// Bottom Navigation Bar
// ---------------------------------------------------------------------------
class _BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const _BottomNavBar({required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final items = [
      (icon: Icons.home_rounded, label: 'Home'),
      (icon: Icons.school_rounded, label: 'Tutors'),
      (icon: Icons.trending_up_rounded, label: 'Progress'),
      (icon: Icons.person_rounded, label: 'Profile'),
    ];

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFE2E8F0))),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(items.length, (i) {
              final isActive = i == currentIndex;
              final item = items[i];
              return GestureDetector(
                onTap: () => onTap(i),
                behavior: HitTestBehavior.opaque,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      item.icon,
                      size: 24,
                      color: isActive ? _blue : _textSecondary,
                    ),
                    const SizedBox(height: 3),
                    Text(
                      item.label,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: isActive ? FontWeight.w700 : FontWeight.w400,
                        color: isActive ? _blue : _textSecondary,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Entry point (for preview – remove in production)
// ---------------------------------------------------------------------------
