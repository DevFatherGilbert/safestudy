import 'package:flutter/material.dart';

/// Full-screen dim layer shown when Study Safe Mode locks the shell.
/// Exit runs [onRequestExit] so the parent can validate a parent PIN (mock).
class SafeModeOverlay extends StatelessWidget {
  const SafeModeOverlay({
    super.key,
    required this.onRequestExit,
  });

  final Future<void> Function() onRequestExit;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: Colors.black.withValues(alpha: 0.72),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Card(
              elevation: 6,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.lock_rounded, size: 56, color: Theme.of(context).colorScheme.primary),
                    const SizedBox(height: 16),
                    Text(
                      'Safe Mode Active — Focus on Learning',
                      textAlign: TextAlign.center,
                      style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Navigation and marketplace actions are paused. '
                      'Parents can exit with their PIN.',
                      textAlign: TextAlign.center,
                      style: textTheme.bodyMedium?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
                    ),
                    const SizedBox(height: 24),
                    FilledButton.icon(
                      onPressed: () async => onRequestExit(),
                      icon: const Icon(Icons.verified_user_outlined),
                      label: const Text('Exit Safe Mode'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
