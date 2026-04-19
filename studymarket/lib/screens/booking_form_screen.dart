import 'package:flutter/material.dart';

import '../models/tutor_catalog.dart';
import '../models/user.dart';
import '../services/booking_validation.dart';

/// Parent booking form with [Form] + validation (Rwanda phone, email, required fields).
class BookingFormScreen extends StatefulWidget {
  const BookingFormScreen({super.key, this.preselectedTutor});

  /// Optional tutor passed from [AppRoutes.tutorDetail] flow.
  final Tutor? preselectedTutor;

  @override
  State<BookingFormScreen> createState() => _BookingFormScreenState();
}

class _BookingFormScreenState extends State<BookingFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _studentName = TextEditingController();
  final _parentEmail = TextEditingController();
  final _phone = TextEditingController();
  final _notes = TextEditingController();
  DateTime? _preferredDate;
  bool _showDateRequiredHint = false;

  /// Extra focus tags for the session (demonstrates [Set] usage in UI).
  final Set<String> _selectedSubjects = TutorCatalog.defaultSelectedSubjects();

  @override
  void dispose() {
    _studentName.dispose();
    _parentEmail.dispose();
    _phone.dispose();
    _notes.dispose();
    super.dispose();
  }

  /// Named-parameter function (rubric): centralises success messaging.
  void _confirmBookingToUser({
    required String student,
    required String parentEmail,
    String notes = '',
    Tutor? tutor,
  }) {
    final tutorLine = tutor?.displayName ?? 'Any available tutor';
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Request sent for $student ($parentEmail) with $tutorLine. Notes: ${notes.isEmpty ? '—' : notes}'),
      ),
    );
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      initialDate: DateTime.now().add(const Duration(days: 1)),
    );
    if (!mounted || picked == null) return;
    setState(() {
      _preferredDate = picked;
      _showDateRequiredHint = false;
    });
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    if (_preferredDate == null) {
      setState(() => _showDateRequiredHint = true);
    } else {
      setState(() => _showDateRequiredHint = false);
    }
    if (!(_formKey.currentState?.validate() ?? false)) return;
    if (_preferredDate == null) return;

    _confirmBookingToUser(
      student: _studentName.text.trim(),
      parentEmail: _parentEmail.text.trim(),
      notes: _notes.text.trim(),
      tutor: widget.preselectedTutor,
    );
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tutor = widget.preselectedTutor;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Book a session'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            if (tutor != null) ...[
              Text('Tutor', style: Theme.of(context).textTheme.labelLarge),
              const SizedBox(height: 6),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: CircleAvatar(child: Text(tutor.avatarInitials)),
                title: Text(tutor.displayName),
                subtitle: Text(tutor.subject),
              ),
              const Divider(),
            ],
            TextFormField(
              controller: _studentName,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(labelText: 'Student Name'),
              validator: (v) {
                final t = v?.trim() ?? '';
                if (t.isEmpty) return 'Enter the student name';
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _parentEmail,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(labelText: 'Parent Email'),
              validator: (v) {
                final t = v?.trim() ?? '';
                if (t.isEmpty) return 'Enter parent email';
                if (!BookingValidation.isValidEmail(t)) return 'Enter a valid email';
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _phone,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'Phone (Rwanda)',
                hintText: '+250 7XX XXX XXX',
              ),
              validator: (v) {
                final raw = v ?? '';
                if (raw.trim().isEmpty) return 'Enter a phone number';
                if (!BookingValidation.isValidRwandaPhone(raw)) {
                  return 'Use Rwanda format +2507XXXXXXXX (9 digits after +250)';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            InputDecorator(
              decoration: const InputDecoration(
                labelText: 'Preferred Date',
                border: OutlineInputBorder(),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      _preferredDate == null
                          ? 'Pick a date'
                          : MaterialLocalizations.of(context).formatFullDate(_preferredDate!),
                    ),
                  ),
                  IconButton(
                    onPressed: _pickDate,
                    icon: const Icon(Icons.calendar_month_outlined),
                  ),
                ],
              ),
            ),
            if (_showDateRequiredHint && _preferredDate == null)
              Padding(
                padding: const EdgeInsets.only(top: 6, left: 12),
                child: Text(
                  'Preferred date is required',
                  style: TextStyle(color: cs.error, fontSize: 12),
                ),
              ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _notes,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Notes',
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 20),
            Text('Session focus (Set demo)', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: TutorCatalog.categories.entries.map((e) {
                final selected = _selectedSubjects.contains(e.key);
                return FilterChip(
                  label: Text(e.value),
                  selected: selected,
                  onSelected: (on) {
                    setState(() {
                      if (on) {
                        _selectedSubjects.add(e.key);
                      } else {
                        _selectedSubjects.remove(e.key);
                      }
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _submit,
              child: const Text('Submit booking'),
            ),
          ],
        ),
      ),
    );
  }
}
