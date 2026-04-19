import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/theme.dart';
import '../widgets/study_safe_app_bar.dart';

class BookSessionScreen extends StatefulWidget {
  const BookSessionScreen({super.key, this.prefilledTutorName});

  final String? prefilledTutorName;

  @override
  State<BookSessionScreen> createState() => _BookSessionScreenState();
}

class _BookSessionScreenState extends State<BookSessionScreen> {
  final _parentName = TextEditingController();
  String? _grade;
  String? _subject;
  final _phone = TextEditingController();
  DateTime? _slot;

  static const _grades = ['K–2', '3–5', '6–8', '9–10', '11–12', 'College'];
  static const _subjects = ['Math', 'Science', 'English', 'SAT/ACT', 'Other'];

  @override
  void dispose() {
    _parentName.dispose();
    _phone.dispose();
    super.dispose();
  }

  Future<void> _pickDateTime() async {
    final date = await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      initialDate: DateTime.now().add(const Duration(days: 1)),
    );
    if (!mounted || date == null) return;
    final time = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 16, minute: 30),
    );
    if (!mounted || time == null) return;
    setState(() {
      _slot = DateTime(date.year, date.month, date.day, time.hour, time.minute);
    });
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Booking received — we will confirm shortly.')),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: AppTheme.screenBackground,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back_rounded),
                  onPressed: () => Navigator.of(context).pop(),
                ),
                const Expanded(child: StudySafeAppBar()),
              ],
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFFD1FAE5),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.verified_rounded, size: 18, color: cs.secondary),
                          const SizedBox(width: 6),
                          Text(
                            'SECURE BOOKING',
                            style: textTheme.labelSmall?.copyWith(
                              color: const Color(0xFF065F46),
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Book Your Session',
                      style: textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFF111827),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Fill in the details below to match with your perfect tutor.',
                      style: textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
                    ),
                    const SizedBox(height: 24),
                    Text('Parent Name', style: _label(textTheme)),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _parentName,
                      textCapitalization: TextCapitalization.words,
                      decoration: const InputDecoration(hintText: 'e.g. Sarah Jenkins'),
                    ),
                    const SizedBox(height: 16),
                    Text('Student Grade', style: _label(textTheme)),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      // ignore: deprecated_member_use
                      value: _grade,
                      hint: const Text('Select Grade'),
                      items: _grades
                          .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                          .toList(),
                      onChanged: (v) => setState(() => _grade = v),
                      decoration: const InputDecoration(),
                    ),
                    const SizedBox(height: 16),
                    Text('Subject Needed', style: _label(textTheme)),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      // ignore: deprecated_member_use
                      value: _subject,
                      hint: const Text('Choose Subject'),
                      items: _subjects
                          .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                          .toList(),
                      onChanged: (v) => setState(() => _subject = v),
                      decoration: const InputDecoration(
                        suffixIcon: Icon(Icons.menu_book_outlined),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text('Phone Number', style: _label(textTheme)),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _phone,
                      keyboardType: TextInputType.phone,
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'[0-9+()\-\s]')),
                      ],
                      decoration: const InputDecoration(
                        hintText: '+1 (555) 000-0000',
                        prefixIcon: Icon(Icons.phone_outlined, color: AppTheme.primaryBlue),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text('Preferred Date/Time', style: _label(textTheme)),
                    const SizedBox(height: 8),
                    InkWell(
                      onTap: _pickDateTime,
                      borderRadius: BorderRadius.circular(12),
                      child: InputDecorator(
                        decoration: const InputDecoration(
                          suffixIcon: Icon(Icons.calendar_month_outlined),
                        ),
                        child: Text(
                          _slot == null
                              ? 'mm/dd/yyyy, --:-- --'
                              : '${MaterialLocalizations.of(context).formatFullDate(_slot!)}, '
                                    '${MaterialLocalizations.of(context).formatTimeOfDay(
                                      TimeOfDay.fromDateTime(_slot!),
                                      alwaysUse24HourFormat: false,
                                    )}',
                          style: textTheme.bodyLarge?.copyWith(
                            color: _slot == null ? cs.onSurfaceVariant : cs.onSurface,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    _GuaranteeCard(textTheme: textTheme, cs: cs),
                    const SizedBox(height: 24),
                    DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF1E6FD9), AppTheme.primaryBlueDeep],
                        ),
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: AppTheme.primaryBlue.withValues(alpha: 0.35),
                            blurRadius: 12,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: FilledButton.icon(
                        onPressed: _submit,
                        style: FilledButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          foregroundColor: Colors.white,
                          elevation: 0,
                        ),
                        icon: const Icon(Icons.arrow_forward_rounded),
                        label: const Padding(
                          padding: EdgeInsets.symmetric(vertical: 4),
                          child: Text('Submit Booking', style: TextStyle(fontSize: 16)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  TextStyle? _label(TextTheme t) =>
      t.titleSmall?.copyWith(fontWeight: FontWeight.w700, color: const Color(0xFF111827));
}

class _GuaranteeCard extends StatelessWidget {
  const _GuaranteeCard({required this.textTheme, required this.cs});

  final TextTheme textTheme;
  final ColorScheme cs;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border(
          left: BorderSide(color: cs.secondary, width: 5),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            right: -8,
            bottom: -16,
            child: Icon(
              Icons.shield_outlined,
              size: 96,
              color: const Color(0xFFE5E7EB).withValues(alpha: 0.9),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 16,
                    backgroundColor: const Color(0xFFD1FAE5),
                    child: Icon(Icons.check_rounded, color: cs.secondary, size: 20),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    'StudySafe Guarantee',
                    style: textTheme.titleMedium?.copyWith(
                      color: AppTheme.primaryBlue,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                'Every session is monitored for safety and quality. If you are not '
                'satisfied with your first 15 minutes, we will find you a new tutor for free.',
                style: textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant, height: 1.4),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
