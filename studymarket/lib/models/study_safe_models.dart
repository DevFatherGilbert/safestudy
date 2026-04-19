/// Domain models for the StudySafe tutor & progress experience (design mocks).
class StudyPathItem {
  const StudyPathItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.tint,
    this.isActive = false,
    this.large = false,
  });

  final String title;
  final String subtitle;
  final String icon; // emoji for simplicity without assets
  final int tint; // ARGB color value for icon circle background
  final bool isActive;
  final bool large;
}

class TutorSummary {
  const TutorSummary({
    required this.id,
    required this.name,
    required this.specialty,
    required this.rating,
    required this.hourlyRate,
    this.avatarInitials = '?',
    this.specialtyColor,
  });

  final String id;
  final String name;
  final String specialty;
  final double rating;
  final int hourlyRate;
  final String avatarInitials;
  final int? specialtyColor; // ARGB

  static const TutorSummary sarahJenkins = TutorSummary(
    id: 't1',
    name: 'Sarah Jenkins',
    specialty: 'Math Specialist',
    rating: 4.9,
    hourlyRate: 45,
    avatarInitials: 'SJ',
    specialtyColor: 0xFF059669,
  );

  static const TutorSummary sarahMiller = TutorSummary(
    id: 't2',
    name: 'Sarah Miller',
    specialty: 'Mathematics Specialist',
    rating: 4.9,
    hourlyRate: 25,
    avatarInitials: 'SM',
    specialtyColor: 0xFF1464C0,
  );

  static const List<TutorSummary> topLocal = [
    sarahJenkins,
    sarahMiller,
    TutorSummary(
      id: 't3',
      name: 'Marcus Lee',
      specialty: 'Physics & AP STEM',
      rating: 4.8,
      hourlyRate: 40,
      avatarInitials: 'ML',
    ),
    TutorSummary(
      id: 't4',
      name: 'Priya Nair',
      specialty: 'English & Writing',
      rating: 5.0,
      hourlyRate: 35,
      avatarInitials: 'PN',
    ),
  ];
}

class NearbyProvider {
  const NearbyProvider({
    required this.name,
    required this.description,
    required this.distanceMiles,
    this.govApproved = true,
  });

  final String name;
  final String description;
  final double distanceMiles;
  final bool govApproved;

  static const List<NearbyProvider> sample = [
    NearbyProvider(
      name: "St. Mary's Learning Center",
      description: 'Primary & Secondary Education',
      distanceMiles: 0.8,
    ),
    NearbyProvider(
      name: 'Northside Tutoring Hub',
      description: 'STEM & Test Prep',
      distanceMiles: 1.2,
    ),
  ];
}

class TutorProfileDetail {
  const TutorProfileDetail({
    required this.summary,
    required this.verifiedLabels,
    required this.reviewCount,
    required this.experienceYears,
    required this.teachingStyle,
    required this.subjects,
    required this.availabilityLines,
    required this.nextSessionLabel,
    required this.reviewerName,
    required this.reviewStars,
    required this.reviewText,
    required this.reviewedAgo,
  });

  final TutorSummary summary;
  final List<String> verifiedLabels;
  final int reviewCount;
  final int experienceYears;
  final String teachingStyle;
  final List<String> subjects;
  final List<String> availabilityLines;
  final String nextSessionLabel;
  final String reviewerName;
  final int reviewStars;
  final String reviewText;
  final String reviewedAgo;

  static TutorProfileDetail forSarahMiller() {
    return TutorProfileDetail(
      summary: TutorSummary.sarahMiller,
      verifiedLabels: const ['Verified Safe', 'Remote'],
      reviewCount: 120,
      experienceYears: 8,
      teachingStyle:
          'I focus on conceptual understanding first, then guided practice. '
          'Complex problems are broken into clear steps so students build confidence '
          'and retain strategies for exams.',
      subjects: const [
        'Calculus',
        'Trigonometry',
        'SAT Prep',
        'Algebra II',
      ],
      availabilityLines: const [
        'Mon – Thu · 4PM – 8PM',
        'Saturday · 9AM – 1PM',
        'Sunday · Closed',
      ],
      nextSessionLabel: 'Tomorrow at 4:30 PM',
      reviewerName: 'Helena J.',
      reviewStars: 5,
      reviewText:
          'Sarah made SAT math click for our daughter. Scores went up in six weeks.',
      reviewedAgo: 'Reviewed 4 days ago',
    );
  }
}
