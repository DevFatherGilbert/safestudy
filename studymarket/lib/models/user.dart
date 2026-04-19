// Core OOP hierarchy for StudySafe actors (student, parent, tutor provider).
// Tutors use [RatingMixin] for reusable rating presentation logic.

/// Base identity for anyone using StudySafe (local commerce + learning).
abstract class User {
  const User({required this.id, required this.displayName});

  final String id;
  final String displayName;
}

/// Student end-user profile (named constructor pattern per capstone brief).
class Student extends User {
  const Student.enrolled({
    required super.id,
    required super.displayName,
    required this.gradeLevel,
  }) : super();

  final String gradeLevel;
}

/// Parent / guardian who approves bookings and can exit Safe Mode with PIN.
class Parent extends User {
  const Parent.guardian({
    required super.id,
    required super.displayName,
    required this.contactEmail,
  }) : super();

  final String contactEmail;
}

/// Shared rating behaviour for service providers (tutors).
mixin RatingMixin {
  double get averageRating;
  int get reviewCount;

  /// Example of a function with named parameters (course rubric).
  String formattedRating({int decimals = 1, bool showCount = true}) {
    final stars = averageRating.toStringAsFixed(decimals);
    if (!showCount || reviewCount <= 0) return '$stars★';
    return '$stars★ ($reviewCount)';
  }
}

/// Tutor as a [User] plus commerce fields and [RatingMixin].
class Tutor extends User with RatingMixin {
  const Tutor.provider({
    required super.id,
    required super.displayName,
    required this.subject,
    required this.pricePerSession,
    required this.averageRating,
    required this.reviewCount,
    this.avatarInitials = '?',
  }) : super();

  final String subject;
  final int pricePerSession;
  final String avatarInitials;

  /// Backed by fields but exposed through [RatingMixin] helpers.
  @override
  final double averageRating;

  @override
  final int reviewCount;

  /// Rwanda-style display hint for marketing copy (not strict validation).
  String get regionTag => 'East Africa';

  /// Price label for cards / detail headers.
  String priceLabel({String currency = 'USD'}) => '\$$pricePerSession / session';
}

/// Sample actors for UI copy / future authentication (capstone OOP demo).
abstract final class StudySafeDemoActors {
  static const Student sampleStudent = Student.enrolled(
    id: 'stu-1',
    displayName: 'Alex Student',
    gradeLevel: 'Grade 10',
  );

  static const Parent sampleParent = Parent.guardian(
    id: 'par-1',
    displayName: 'Jordan Parent',
    contactEmail: 'parent@example.com',
  );
}
