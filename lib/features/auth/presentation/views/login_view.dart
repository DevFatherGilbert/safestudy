import 'package:flutter/material.dart';
import '../../api/auth_api_service.dart';
import 'signup_view.dart';
import '../../../tutor/presentation/tutor_dashboard_screen.dart';
import '../../../../core/utils/error_helpers.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _formKey = GlobalKey<FormState>();
  final _authService = AuthApiService();
  
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  
  bool _isPasswordObscured = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // Temporary helper to build a responsive dashboard view on the fly without extra files
  Widget _buildPlaceholderDashboard(String roleName) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F172A) : Colors.white,
      appBar: AppBar(
        title: Text('${roleName[0].toUpperCase()}${roleName.substring(1)} Dashboard'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.dashboard_customize_outlined, size: 80, color: isDark ? Colors.grey[700] : Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              "Workspace Loading",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black),
            ),
            const SizedBox(height: 8),
            Text("StudySafe dashboard views are loading...", style: TextStyle(color: isDark ? Colors.grey[400] : Colors.grey[600])),
          ],
        ),
      ),
    );
  }
Future<void> _handleLogin() async {
  if (!_formKey.currentState!.validate()) return;

  setState(() => _isLoading = true);

  try {
    print("🧪 LOGIN STARTED");

    final user = await _authService.signInWithEmail(
      email: _emailController.text.trim(),
      password: _passwordController.text,
    );

    print("🧪 USER RESULT: $user");

    if (!mounted) return;

    if (user == null) {
      print("❌ USER IS NULL AFTER LOGIN");
      return;
    }

    print("🧪 FETCHING PROFILE...");

    final profile = await _authService.fetchUserProfile();

    print("🧪 PROFILE RAW RESPONSE: $profile");

    if (!mounted) return;

    if (profile == null) {
      print("❌ PROFILE IS NULL");
      throw Exception("Profile not found");
    }

    final String role =
        (profile['role'] ?? 'student').toString().trim().toLowerCase();

    final String name = profile['full_name'] ?? 'User';

    print("🧪 CLEANED ROLE: '$role'");
    print("🧪 USER NAME: $name");

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Welcome back, $name ($role)"),
        backgroundColor: Colors.green,
      ),
    );

    print("🧪 ROUTING STARTED...");

    if (!mounted) {
      print("❌ CONTEXT NOT MOUNTED BEFORE NAVIGATION");
      return;
    }

    Widget nextPage;

    if (role == 'student') {
      print("➡️ GOING TO STUDENT DASHBOARD");
      nextPage = _buildPlaceholderDashboard('student');
    } else if (role == 'parent') {
      print("➡️ GOING TO PARENT DASHBOARD");
      nextPage = _buildPlaceholderDashboard('parent');
    } else if (role == 'teacher') {
      print("➡️ GOING TO TEACHER DASHBOARD");
      nextPage = _buildPlaceholderDashboard('teacher');
    } else if (role == 'tutor') {
      print("➡️ GOING TO TUTOR DASHBOARD");
      nextPage = const TutorBookDashboardScreen();
    } else {
      print("❌ UNKNOWN ROLE: $role → defaulting to student");
      nextPage = _buildPlaceholderDashboard('student');
    }

    print("🔥 ABOUT TO NAVIGATE");

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => nextPage),
      (route) => false,
    );

    print("🔥 NAVIGATION COMPLETED");
  } catch (error) {
    print("❌ LOGIN ERROR: $error");

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          getPrettyErrorMessage(error),
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
        ),
        backgroundColor: getErrorBackgroundColor(context),
      ),
    );
  } finally {
    if (mounted) setState(() => _isLoading = false);
    print("🧪 LOGIN FINISHED");
  }
}

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F172A) : Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded, color: isDark ? Colors.white : Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Welcome Back",
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black87, letterSpacing: -0.5),
                  ),
                  const SizedBox(height: 8),
                  Text("Log in to resume your guarded learning sessions.", style: TextStyle(fontSize: 16, color: isDark ? Colors.grey[400] : Colors.grey[600])),
                  const SizedBox(height: 40),

                  // Email Address
                  _buildFieldLabel("Email Address", isDark),
                  TextFormField(
                    controller: _emailController,
                    enabled: !_isLoading,
                    keyboardType: TextInputType.emailAddress,
                    style: TextStyle(color: isDark ? Colors.white : Colors.black87),
                    decoration: _buildInputDecoration("name@example.com", Icons.email_outlined, isDark),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "Please enter your email address";
                      }
                      if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value.trim())) {
                        return "Please enter a valid email address structure";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),

                  // Password
                  _buildFieldLabel("Password", isDark),
                  TextFormField(
                    controller: _passwordController,
                    enabled: !_isLoading,
                    obscureText: _isPasswordObscured,
                    style: TextStyle(color: isDark ? Colors.white : Colors.black87),
                    decoration: _buildInputDecoration("••••••••", Icons.lock_outline, isDark).copyWith(
                      suffixIcon: IconButton(
                        icon: Icon(_isPasswordObscured ? Icons.visibility_off_outlined : Icons.visibility_outlined, color: isDark ? Colors.grey[400] : Colors.grey[600]),
                        onPressed: () => setState(() => _isPasswordObscured = !_isPasswordObscured),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter your account password";
                      }
                      if (value.length < 6) {
                        return "Password must be at least 6 characters long";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 36),

                  // Submit button
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _handleLogin,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        foregroundColor: Colors.white,
                        disabledBackgroundColor: Colors.blueAccent.withAlpha(120),
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: _isLoading
                          ? const SizedBox(height: 24, width: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2.5))
                          : const Text("Sign In", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Router fallback link
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("New to StudySafe? ", style: TextStyle(color: isDark ? Colors.grey[400] : Colors.grey[600])),
                      GestureDetector(
                        onTap: _isLoading
                            ? null
                            : () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const SignupPage())),
                        child: const Text(
                          "Create Account",
                          style: TextStyle(color: Colors.blueAccent, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFieldLabel(String labelText, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(labelText, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: isDark ? Colors.grey[300] : Colors.grey[800])),
    );
  }

  InputDecoration _buildInputDecoration(String hint, IconData prefixIcon, bool isDark) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: isDark ? Colors.grey[500] : Colors.grey[400], fontSize: 15),
      prefixIcon: Icon(prefixIcon, color: isDark ? Colors.grey[400] : Colors.grey[600], size: 22),
      filled: true,
      fillColor: isDark ? const Color(0xFF1E293B) : Colors.grey[50],
      contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      errorStyle: const TextStyle(color: Colors.red, fontWeight: FontWeight.w500),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: isDark ? const Color(0xFF334155) : Colors.grey[300]!)),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: isDark ? const Color(0xFF1E293B) : Colors.grey[200]!)),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Colors.blueAccent, width: 2)),
      errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Colors.red, width: 1.5)),
      focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Colors.red, width: 2.5)),
    );
  }
}