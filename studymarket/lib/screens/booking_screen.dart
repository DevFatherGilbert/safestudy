import 'package:flutter/material.dart';

const _blue = Color(0xFF2563EB);
const _bg = Color(0xFFF0F4FF);
const _card = Colors.white;
const _text = Color(0xFF0F172A);
const _muted = Color(0xFF64748B);

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  final _formKey = GlobalKey<FormState>();

  final _parentCtrl = TextEditingController();
  final _gradeCtrl = TextEditingController();
  final _subjectCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _dateCtrl = TextEditingController();

  @override
  void dispose() {
    _parentCtrl.dispose();
    _gradeCtrl.dispose();
    _subjectCtrl.dispose();
    _phoneCtrl.dispose();
    _dateCtrl.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (!_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please fix errors before submitting"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Booking submitted successfully!"),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 2),
      ),
    );

    Future.delayed(const Duration(seconds: 2), () {
      Navigator.popUntil(context, (route) => route.isFirst);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Book Your Session",
          style: TextStyle(color: _text, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: _text),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // HEADER
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _card,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Row(
                children: [
                  Icon(Icons.verified, color: Colors.green),
                  SizedBox(width: 8),
                  Text(
                    "Secure Booking",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // FORM
            Form(
              key: _formKey,
              child: Column(
                children: [
                  _field(
                    "Parent Name",
                    _parentCtrl,
                    "e.g. Sarah Jenkins",
                    validator: (v) =>
                        v == null || v.trim().isEmpty
                            ? "Parent name is required"
                            : null,
                  ),
                  _field(
                    "Student Grade",
                    _gradeCtrl,
                    "Select Grade",
                    validator: (v) =>
                        v == null || v.trim().isEmpty
                            ? "Grade is required"
                            : null,
                  ),
                  _field(
                    "Subject Needed",
                    _subjectCtrl,
                    "Choose Subject",
                    validator: (v) =>
                        v == null || v.trim().isEmpty
                            ? "Subject is required"
                            : null,
                  ),
                  _field(
                    "Phone Number",
                    _phoneCtrl,
                    "+250 7XX XXX XXX",
                    keyboardType: TextInputType.phone,
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) {
                        return "Phone number is required";
                      }
                      if (v.length < 10) {
                        return "Enter a valid phone number";
                      }
                      return null;
                    },
                  ),
                  _field(
                    "Preferred Date/Time",
                    _dateCtrl,
                    "mm/dd/yyyy --:--",
                    validator: (v) =>
                        v == null || v.trim().isEmpty
                            ? "Date & time required"
                            : null,
                  ),

                  const SizedBox(height: 20),

                  // GUARANTEE CARD
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.green),
                    ),
                    child: const Column(
                      children: [
                        Row(
                          children: [
                            Icon(Icons.verified, color: Colors.green),
                            SizedBox(width: 8),
                            Text(
                              "StudySafe Guarantee",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: _blue),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Text(
                          "Every session is monitored for safety and quality. "
                          "If you're not satisfied within first 15 minutes, "
                          "we’ll find you a new tutor for free.",
                          style: TextStyle(color: _muted),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // BUTTON
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _blue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: _submitForm,
                      child: const Text(
                        "Submit Booking →",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // FIELD WIDGET WITH VALIDATION
  Widget _field(
    String label,
    TextEditingController ctrl,
    String hint, {
    String? Function(String?)? validator,
    TextInputType? keyboardType,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: ctrl,
        keyboardType: keyboardType,
        validator: validator,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          filled: true,
          fillColor: Colors.grey.shade200,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}