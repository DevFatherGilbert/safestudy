import 'package:flutter/material.dart';

import 'screens/home_screen.dart';
import 'screens/tutor_screen.dart';
import 'screens/registration_screen.dart';
import 'screens/profile_screen.dart';
// ---------------------------------------------------------------------------
// Route name constants  (single source of truth used across all screens)
// ---------------------------------------------------------------------------
abstract class AppRoutes {
  static const registration = '/register';
  static const home         = '/home';
  static const tutors       = '/tutors';
  static const tutorDetail  = '/tutors/detail'; // ?id=42
  static const bookingForm  = '/booking-form';
  static const progress     = '/progress';
  static const profile      = '/profile';
}

// ---------------------------------------------------------------------------
// Entry point
// ---------------------------------------------------------------------------
void main() {
  runApp(const StudySafeApp());
}

// ---------------------------------------------------------------------------
// Root widget  (holds app-wide state: studyMode)
// ---------------------------------------------------------------------------
class StudySafeApp extends StatefulWidget {
  const StudySafeApp({super.key});

  @override
  State<StudySafeApp> createState() => _StudySafeAppState();
}

class _StudySafeAppState extends State<StudySafeApp> {
  bool _studyMode = false;
  void _toggleStudyMode() => setState(() => _studyMode = !_studyMode);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'StudySafe',
      debugShowCheckedModeBanner: false,

      // ── Theme ─────────────────────────────────────────────────────────
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2563EB),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF0F4FF),
      ),

      // ── First screen ───────────────────────────────────────────────────
      initialRoute: AppRoutes.registration,

      // ── Deep-link configuration ────────────────────────────────────────
      //
      // Android: add inside <activity> in android/app/src/main/AndroidManifest.xml
      //
      //   <intent-filter android:autoVerify="true">
      //     <action android:name="android.intent.action.VIEW"/>
      //     <category android:name="android.intent.category.DEFAULT"/>
      //     <category android:name="android.intent.category.BROWSABLE"/>
      //     <data android:scheme="studysafe"/>
      //   </intent-filter>
      //
      // iOS: add to ios/Runner/Info.plist
      //
      //   <key>CFBundleURLTypes</key>
      //   <array>
      //     <dict>
      //       <key>CFBundleURLSchemes</key>
      //       <array><string>studysafe</string></array>
      //     </dict>
      //   </array>
      //
      // Supported deep links:
      //   studysafe://register
      //   studysafe://home
      //   studysafe://tutors
      //   studysafe://tutors/detail?id=42
      //   studysafe://booking-form
      //   studysafe://progress
      //   studysafe://profile

      onGenerateRoute: _generateRoute,
    );
  }

  // ── Route generator ──────────────────────────────────────────────────────
  Route<dynamic> _generateRoute(RouteSettings settings) {
    // Support both plain names ('/home') and full deep-link URIs
    final uri    = Uri.tryParse(settings.name ?? '') ?? Uri(path: '/register');
    final path   = uri.path;
    final params = uri.queryParameters;

    switch (path) {

      // ── Auth / Registration ──────────────────────────────────────────
      case AppRoutes.registration:
      case '/':
        return _fadeRoute(const RegistrationScreen(), settings);

      // ── Home ─────────────────────────────────────────────────────────
      case AppRoutes.home:
        return _slideRoute(
          HomeScreen(
            studyMode: _studyMode,
            onToggleStudyMode: _toggleStudyMode,
          ),
          settings,
        );

      // ── Tutors list ──────────────────────────────────────────────────
      case AppRoutes.tutors:
        return _slideRoute(const TutorScreen(), settings);

      // ── Tutor detail via deep link  (/tutors/detail?id=42) ───────────
      case AppRoutes.tutorDetail:
        final tutorId = params['id'] ?? '';
        return _slideRoute(
          _TutorDeepLinkScreen(tutorId: tutorId),
          settings,
        );

      // ── Booking form ─────────────────────────────────────────────────
      case AppRoutes.bookingForm:
        final tutor = settings.arguments;
        return _slideRoute(
          const _PlaceholderScreen(
            icon: Icons.calendar_month_rounded,
            title: 'Book a Session',
            subtitle: 'Choose a time slot that works for you.',
          ),
          settings,
        );

      // ── Progress ─────────────────────────────────────────────────────
      case AppRoutes.progress:
        return _slideRoute(
          const _PlaceholderScreen(
            icon: Icons.trending_up_rounded,
            title: 'Progress',
            subtitle: 'Track your learning journey here.',
          ),
          settings,
        );

      // ── Profile ──────────────────────────────────────────────────────
      case AppRoutes.profile:
        return _slideRoute(
          const _PlaceholderScreen(
            icon: Icons.person_rounded,
            title: 'Profile',
            subtitle: 'Manage your account and preferences.',
          ),
          settings,
        );

      // ── 404 fallback ─────────────────────────────────────────────────
      default:
        return _fadeRoute(_NotFoundScreen(path: path), settings);
    }
  }
}

// ---------------------------------------------------------------------------
// Page transitions
// ---------------------------------------------------------------------------

/// Fade — used for the auth screen
PageRouteBuilder<T> _fadeRoute<T>(Widget page, RouteSettings s) =>
    PageRouteBuilder<T>(
      settings: s,
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, anim, __, child) =>
          FadeTransition(opacity: anim, child: child),
      transitionDuration: const Duration(milliseconds: 280),
    );

/// Slide from right — used for all main screens
PageRouteBuilder<T> _slideRoute<T>(Widget page, RouteSettings s) =>
    PageRouteBuilder<T>(
      settings: s,
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, anim, __, child) {
        final tween = Tween(
          begin: const Offset(1.0, 0.0),
          end: Offset.zero,
        ).chain(CurveTween(curve: Curves.easeOutCubic));
        return SlideTransition(position: anim.drive(tween), child: child);
      },
      transitionDuration: const Duration(milliseconds: 320),
    );

// ---------------------------------------------------------------------------
// Tutor deep-link landing screen
// Opens when app is launched via studysafe://tutors/detail?id=42
// Replace with real TutorDetailScreen(tutor: fetchedTutor) once you wire
// a data layer / provider.
// ---------------------------------------------------------------------------
class _TutorDeepLinkScreen extends StatelessWidget {
  final String tutorId;
  const _TutorDeepLinkScreen({required this.tutorId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4FF),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2563EB),
        foregroundColor: Colors.white,
        title: Text('Tutor #$tutorId'),
        elevation: 0,
      ),
      body: Center(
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
                child: const Icon(Icons.school_rounded,
                    size: 56, color: Color(0xFF2563EB)),
              ),
              const SizedBox(height: 24),
              Text(
                'Tutor Profile',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF0F172A),
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                'Loading tutor with ID: $tutorId',
                style: const TextStyle(color: Color(0xFF64748B)),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              FilledButton(
                onPressed: () => Navigator.pushReplacementNamed(
                    context, AppRoutes.tutors),
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF2563EB),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 28, vertical: 14),
                ),
                child: const Text('Browse All Tutors',
                    style: TextStyle(fontWeight: FontWeight.w700)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Generic placeholder screen  (Booking, Progress, Profile)
// ---------------------------------------------------------------------------
class _PlaceholderScreen extends StatelessWidget {
  final IconData icon;
  final String title, subtitle;

  const _PlaceholderScreen({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4FF),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2563EB),
        foregroundColor: Colors.white,
        title: Text(title),
        elevation: 0,
      ),
      body: Center(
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
                child: Icon(icon, size: 56, color: const Color(0xFF2563EB)),
              ),
              const SizedBox(height: 24),
              Text(title,
                  style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF0F172A))),
              const SizedBox(height: 8),
              Text(subtitle,
                  style: const TextStyle(
                      fontSize: 15, color: Color(0xFF64748B)),
                  textAlign: TextAlign.center),
              const SizedBox(height: 32),
              OutlinedButton(
                // onPressed: () => Navigator.pushReplacementNamed(
                //     context, AppRoutes.home),

                onPressed: () {
                    switch (title.toLowerCase()) {
                      case 'profile':
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ProfileScreen(),
                          ),
                        );
                        break;

                      case 'home':
                        Navigator.pushReplacementNamed(context, AppRoutes.home);
                        break;

                      default:
                        Navigator.pushReplacementNamed(context, AppRoutes.home);
                    }
                  },
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFF2563EB)),
                  foregroundColor: const Color(0xFF2563EB),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 28, vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Go to Home',
                    style: TextStyle(fontWeight: FontWeight.w700)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// 404 — unknown route
// ---------------------------------------------------------------------------
class _NotFoundScreen extends StatelessWidget {
  final String path;
  const _NotFoundScreen({required this.path});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4FF),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('404',
                  style: TextStyle(
                      fontSize: 72,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF2563EB))),
              const SizedBox(height: 8),
              const Text('Page Not Found',
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0F172A))),
              const SizedBox(height: 8),
              Text('No route defined for: $path',
                  style: const TextStyle(color: Color(0xFF64748B)),
                  textAlign: TextAlign.center),
              const SizedBox(height: 32),
              FilledButton(
                onPressed: () => Navigator.pushReplacementNamed(
                    context, AppRoutes.home),
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF2563EB),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 28, vertical: 14),
                ),
                child: const Text('Go Home',
                    style: TextStyle(fontWeight: FontWeight.w700)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}