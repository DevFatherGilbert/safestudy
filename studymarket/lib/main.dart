import 'package:flutter/material.dart';

import 'app/routes.dart';
import 'models/user.dart';
import 'screens/booking_form_screen.dart';
import 'screens/progress_dashboard_screen.dart';
import 'screens/study_safe_home_screen.dart';
import 'screens/study_safe_profile_tab.dart';
import 'screens/tutor_detail_screen.dart';
import 'screens/tutors_discover_screen.dart';
import 'theme/theme.dart';
import 'widgets/safe_mode_overlay.dart';

void main() {
  runApp(const StudySafeApp());
}

/// Root app: Material 3 theme + **named routes** for tutor + booking flows.
class StudySafeApp extends StatelessWidget {
  const StudySafeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'StudySafe',
      theme: AppTheme.lightTheme,
      initialRoute: AppRoutes.home,
      routes: {
        AppRoutes.home: (_) => const StudySafeShell(),
        AppRoutes.tutorDetail: (context) {
          final args = ModalRoute.of(context)?.settings.arguments;
          if (args is! Tutor) {
            return const _RouteErrorScreen(
              message: 'Open a tutor from the home or tutors list.',
            );
          }
          return TutorDetailScreen(tutor: args);
        },
        AppRoutes.bookingForm: (context) {
          final args = ModalRoute.of(context)?.settings.arguments;
          final tutor = args is Tutor ? args : null;
          return BookingFormScreen(preselectedTutor: tutor);
        },
      },
    );
  }
}

/// Main shell: bottom navigation + **Study Safe Mode** stack overlay (PIN exit).
class StudySafeShell extends StatefulWidget {
  const StudySafeShell({super.key});

  @override
  State<StudySafeShell> createState() => _StudySafeShellState();
}

class _StudySafeShellState extends State<StudySafeShell> {
  int _index = 0;

  /// When true, a full-screen dim overlay blocks study distractions (mock lock).
  bool _isSafeMode = false;

  /// Mock parent PIN — capstone demo only (not secure storage).
  static const String _mockParentPin = '1234';

  Future<void> _handleExitSafeMode() async {
    final pin = await showDialog<String>(
      context: context,
      builder: (ctx) {
        final controller = TextEditingController();
        return AlertDialog(
          title: const Text('Parent PIN required'),
          content: TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            obscureText: true,
            decoration: const InputDecoration(hintText: 'Enter PIN'),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, controller.text.trim()),
              child: const Text('Unlock'),
            ),
          ],
        );
      },
    );

    if (!mounted) return;
    if (pin == null) return;

    if (pin == _mockParentPin) {
      setState(() => _isSafeMode = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Safe Mode turned off.')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Incorrect PIN — try again.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Scaffold(
          body: IndexedStack(
            index: _index,
            children: [
              StudySafeHomeScreen(
                isSafeMode: _isSafeMode,
                onSafeModeChanged: (enabled) => setState(() => _isSafeMode = enabled),
              ),
              TutorsDiscoverScreen(safeModeEnabled: _isSafeMode),
              const ProgressDashboardScreen(),
              const StudySafeProfileTab(),
            ],
          ),
          bottomNavigationBar: AbsorbPointer(
            absorbing: _isSafeMode,
            child: Opacity(
              opacity: _isSafeMode ? 0.35 : 1,
              child: NavigationBar(
                selectedIndex: _index,
                onDestinationSelected: _isSafeMode
                    ? (_) {
                        // Block tab changes while overlay is active.
                      }
                    : (i) => setState(() => _index = i),
                destinations: const [
                  NavigationDestination(
                    icon: Icon(Icons.home_outlined),
                    selectedIcon: Icon(Icons.home_rounded),
                    label: 'Home',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.school_outlined),
                    selectedIcon: Icon(Icons.school_rounded),
                    label: 'Tutors',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.show_chart_outlined),
                    selectedIcon: Icon(Icons.trending_up_rounded),
                    label: 'Progress',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.person_outline),
                    selectedIcon: Icon(Icons.person_rounded),
                    label: 'Profile',
                  ),
                ],
              ),
            ),
          ),
        ),
        if (_isSafeMode)
          Positioned.fill(
            child: SafeModeOverlay(onRequestExit: _handleExitSafeMode),
          ),
      ],
    );
  }
}

class _RouteErrorScreen extends StatelessWidget {
  const _RouteErrorScreen({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('StudySafe')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(message, textAlign: TextAlign.center),
        ),
      ),
    );
  }
}
