import 'user.dart';

/// Central demo data: [tutors] list, [categories] map, and helpers for UI filters.
class TutorCatalog {
  TutorCatalog._();

  /// All tutors shown on Home (GridView) and Tutors tab.
  static final List<Tutor> tutors = [
    const Tutor.provider(
      id: 't1',
      displayName: 'Sarah Jenkins',
      subject: 'Mathematics',
      pricePerSession: 45,
      averageRating: 4.9,
      reviewCount: 56,
      avatarInitials: 'SJ',
    ),
    const Tutor.provider(
      id: 't2',
      displayName: 'Sarah Miller',
      subject: 'Mathematics',
      pricePerSession: 25,
      averageRating: 4.9,
      reviewCount: 120,
      avatarInitials: 'SM',
    ),
    const Tutor.provider(
      id: 't3',
      displayName: 'Marcus Lee',
      subject: 'Physics & STEM',
      pricePerSession: 40,
      averageRating: 4.8,
      reviewCount: 33,
      avatarInitials: 'ML',
    ),
    const Tutor.provider(
      id: 't4',
      displayName: 'Priya Nair',
      subject: 'English & Writing',
      pricePerSession: 35,
      averageRating: 5.0,
      reviewCount: 41,
      avatarInitials: 'PN',
    ),
  ];

  /// Category key → human label (used on Home subject chips / filters).
  static const Map<String, String> categories = {
    'math': 'Mathematics',
    'science': 'Science & STEM',
    'english': 'English & Writing',
    'exam': 'Test Prep',
  };

  /// Demo “focus subjects” selection (mutable copy for [Set] demos in UI).
  static Set<String> defaultSelectedSubjects() =>
      {'math', 'science'}.toSet();

  static Tutor? byId(String id) {
    try {
      return tutors.firstWhere((t) => t.id == id);
    } catch (_) {
      return null;
    }
  }
}
