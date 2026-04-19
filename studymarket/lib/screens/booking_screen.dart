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
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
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
            // HEADER CARD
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
                  _field("Parent Name", _parentCtrl, "e.g. Sarah Jenkins"),
                  _field("Student Grade", _gradeCtrl, "Select Grade"),
                  _field("Subject Needed", _subjectCtrl, "Choose Subject"),
                  _field("Phone Number", _phoneCtrl, "+1 (555) 000-0000"),
                  _field("Preferred Date/Time", _dateCtrl, "mm/dd/yyyy --:--"),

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
                      onPressed: () {},
                      child: const Text(
                        "Submit Booking →",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _field(String label, TextEditingController ctrl, String hint) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: ctrl,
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