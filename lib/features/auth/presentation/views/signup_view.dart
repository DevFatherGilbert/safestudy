import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import '../../api/auth_api_service.dart';
import '../../../../core/utils/error_helpers.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formKey = GlobalKey<FormState>();
  final _authService = AuthApiService();
  
  // Input tracking controllers
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  
  String _completePhoneNumber = '';
  String _selectedRole = 'student';
  bool _isPasswordObscured = true;
  bool _isConfirmPasswordObscured = true;
  bool _isLoading = false;

  // Real-time password requirement tracking states
  bool _hasMinLength = false;
  bool _hasUppercase = false;
  bool _hasLowercase = false;
  bool _hasNumber = false;
  bool _hasSpecialChar = false;

  final List<Map<String, String>> _roles = [
    {'value': 'student', 'label': 'Student'},
    // {'value': 'parent', 'label': 'Parent'},
    // {'value': 'teacher', 'label': 'Teacher'},
    {'value': 'tutor', 'label': 'Writer/Tutor'},
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  // Evaluates the text parameter in real-time to adjust condition parameters
  void _checkPasswordStrength(String value) {
    setState(() {
      _hasMinLength = value.length >= 8;
      _hasUppercase = RegExp(r'(?=.*[A-Z])').hasMatch(value);
      _hasLowercase = RegExp(r'(?=.*[a-z])').hasMatch(value);
      _hasNumber = RegExp(r'(?=.*\d)').hasMatch(value);
      _hasSpecialChar = RegExp(r'(?=.*[-/_!@#\$&*~])').hasMatch(value);
    });
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;

    if (_completePhoneNumber.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(
            "Please enter a valid phone number according to the selected country.",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
          ),
          backgroundColor: getErrorBackgroundColor(context),
        ),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final user = await _authService.signUpWithEmail(
        email: _emailController.text.trim(),
        password: _passwordController.text,
        fullName: _nameController.text.trim(),
        phoneNumber: _completePhoneNumber,
        role: _selectedRole,
      );

      if (!mounted) return;

      if (user != null) {
        _showOtpVerificationSheet(context, _emailController.text.trim());
      }
    } catch (error) {
      String errorMessage = error.toString().replaceAll("Exception: ", "");
      if (errorMessage.contains("profiles_phone_number_key")) {
        errorMessage = "This phone number is already registered. Please use a different number or log in.";
      } else if (errorMessage.contains("profiles_id_fkey")) {
        errorMessage = "An account with this email address already exists. Please log in instead.";
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            errorMessage,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
          ), 
          backgroundColor: getErrorBackgroundColor(context),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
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
          icon: Icon(Icons.arrow_back_ios_new, color: isDark ? Colors.white : Colors.black87, size: 20),
          onPressed: () => _isLoading ? null : Navigator.maybePop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Create Account",
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black87, letterSpacing: -0.5),
                ),
                const SizedBox(height: 8),
                Text("Join StudySafe to guard and fast-track your learning.", style: TextStyle(fontSize: 16, color: isDark ? Colors.grey[400] : Colors.grey[600])),
                const SizedBox(height: 32),

                // Full Name Input
                _buildFieldLabel("Full Name", isDark),
                TextFormField(
                  controller: _nameController,
                  enabled: !_isLoading,
                  textCapitalization: TextCapitalization.words,
                  style: TextStyle(color: isDark ? Colors.white : Colors.black87),
                  decoration: _buildInputDecoration("Enter your full name", Icons.person_outline, isDark),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) return "Please enter your full name";
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // Phone Number Input
                _buildFieldLabel("Phone Number", isDark),
                IntlPhoneField(
                  enabled: !_isLoading,
                  initialCountryCode: 'RW', 
                  disableLengthCheck: false,
                  dropdownIconPosition: IconPosition.trailing,
                  dropdownDecoration: BoxDecoration(
                    color: Colors.transparent,
                  ),
                  style: TextStyle(fontSize: 16, color: isDark ? Colors.white : Colors.black87),
                  dropdownTextStyle: TextStyle(color: isDark ? Colors.white : Colors.black87),
                  decoration: _buildInputDecoration("Phone Number", null, isDark).copyWith(
                    prefixIcon: null, 
                    counterText: "",  
                  ),
                  onChanged: (phone) {
                    setState(() {
                      _completePhoneNumber = phone.completeNumber; 
                    });
                  },
                  onCountryChanged: (country) {
                    setState(() {
                      _completePhoneNumber = ''; 
                    });
                  },
                ),
                const SizedBox(height: 20),

                // Account Role Selection
                _buildFieldLabel("Account Type", isDark),
                DropdownButtonFormField<String>(
                  value: _selectedRole,
                  decoration: _buildInputDecoration("Select your role", Icons.assignment_ind_outlined, isDark),
                  dropdownColor: isDark ? const Color(0xFF1E293B) : Colors.white,
                  style: TextStyle(color: isDark ? Colors.white : Colors.black87),
                  items: _roles.map((role) {
                    return DropdownMenuItem<String>(
                      value: role['value'], 
                      child: Text(role['label']!, style: TextStyle(color: isDark ? Colors.white : Colors.black87)),
                    );
                  }).toList(),
                  onChanged: _isLoading ? null : (newValue) {
                    if (newValue != null) setState(() => _selectedRole = newValue);
                  },
                ),
                const SizedBox(height: 20),

                // Email Address Input
                _buildFieldLabel("Email Address", isDark),
                TextFormField(
                  controller: _emailController,
                  enabled: !_isLoading,
                  keyboardType: TextInputType.emailAddress,
                  style: TextStyle(color: isDark ? Colors.white : Colors.black87),
                  decoration: _buildInputDecoration("name@example.com", Icons.email_outlined, isDark),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) return "Please enter your email";
                    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value.trim())) {
                      return "Please enter a valid email address";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // Password Input
                _buildFieldLabel("Password", isDark),
                TextFormField(
                  controller: _passwordController,
                  enabled: !_isLoading,
                  obscureText: _isPasswordObscured,
                  onChanged: _checkPasswordStrength, 
                  style: TextStyle(color: isDark ? Colors.white : Colors.black87),
                  decoration: _buildInputDecoration("••••••••", Icons.lock_outline, isDark).copyWith(
                    suffixIcon: IconButton(
                      icon: Icon(_isPasswordObscured ? Icons.visibility_off_outlined : Icons.visibility_outlined, color: isDark ? Colors.grey[400] : Colors.grey[600]),
                      onPressed: () => setState(() => _isPasswordObscured = !_isPasswordObscured),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) return "Please enter a password";
                    if (!_hasMinLength || !_hasUppercase || !_hasLowercase || !_hasNumber || !_hasSpecialChar) {
                      return "Password does not fulfill strength configurations below";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),

                // Visual live feedback requirement indicators
                Wrap(
                  spacing: 12,
                  runSpacing: 6,
                  children: [
                    _buildValidationIndicator("8+ Characters", _hasMinLength, isDark),
                    _buildValidationIndicator("Uppercase (A-Z)", _hasUppercase, isDark),
                    _buildValidationIndicator("Lowercase (a-z)", _hasLowercase, isDark),
                    _buildValidationIndicator("Number (0-9)", _hasNumber, isDark),
                    _buildValidationIndicator("Special (-/_!@#\$&*)", _hasSpecialChar, isDark),
                  ],
                ),
                const SizedBox(height: 20),

                // NEW: Confirm Password Input
                _buildFieldLabel("Confirm Password", isDark),
                TextFormField(
                  controller: _confirmPasswordController,
                  enabled: !_isLoading,
                  obscureText: _isConfirmPasswordObscured,
                  style: TextStyle(color: isDark ? Colors.white : Colors.black87),
                  decoration: _buildInputDecoration("••••••••", Icons.lock_clock_outlined, isDark).copyWith(
                    suffixIcon: IconButton(
                      icon: Icon(_isConfirmPasswordObscured ? Icons.visibility_off_outlined : Icons.visibility_outlined, color: isDark ? Colors.grey[400] : Colors.grey[600]),
                      onPressed: () => setState(() => _isConfirmPasswordObscured = !_isConfirmPasswordObscured),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please re-enter your selection to confirm";
                    }
                    if (value != _passwordController.text) {
                      return "Passwords do not match";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 36),

                // Action Submission Button
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _submitForm,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      foregroundColor: Colors.white,
                      disabledBackgroundColor: Colors.blueAccent.withAlpha(120),
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: _isLoading
                        ? const SizedBox(height: 24, width: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2.5))
                        : const Text("Create Account", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(height: 24),

                // Navigation Link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Already have an account? ", style: TextStyle(color: isDark ? Colors.grey[400] : Colors.grey[600])),
                    GestureDetector(
                      onTap: _isLoading ? null : () => Navigator.maybePop(context),
                      child: Text("Sign In", style: TextStyle(color: _isLoading ? Colors.grey : Colors.blueAccent, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildValidationIndicator(String label, bool isValid, bool isDark) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          isValid ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
          color: isValid ? Colors.green : (isDark ? Colors.grey[600] : Colors.grey[400]),
          size: 16,
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: isValid ? FontWeight.w600 : FontWeight.normal,
            color: isValid ? (isDark ? Colors.green[300] : Colors.green[700]) : (isDark ? Colors.grey[400] : Colors.grey[500]),
          ),
        ),
      ],
    );
  }

  void _showOtpVerificationSheet(BuildContext context, String targetEmail) {
    final tokenController = TextEditingController();
    final otpFormKey = GlobalKey<FormState>();
    bool dialogLoading = false;
    bool resendLoading = false;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Dialog(
              backgroundColor: isDark ? const Color(0xFF1E293B) : Colors.white,
              elevation: 12,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
              child: Container(
                constraints: const BoxConstraints(maxWidth: 440),
                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
                child: Form(
                  key: otpFormKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Verify Your Email",
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black87),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        "We sent a 6-digit confirmation code to $targetEmail. Please enter it below:",
                        style: TextStyle(fontSize: 14, color: isDark ? Colors.grey[300] : Colors.grey[600], height: 1.4),
                      ),
                      const SizedBox(height: 28),
                      
                      TextFormField(
                        controller: tokenController,
                        enabled: !dialogLoading && !resendLoading,
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, letterSpacing: 8, color: isDark ? Colors.white : Colors.black87),
                        maxLength: 6,
                        decoration: InputDecoration(
                          hintText: "000000",
                          hintStyle: TextStyle(color: isDark ? Colors.grey[600] : Colors.grey[300], letterSpacing: 8),
                          counterText: "",
                          filled: true,
                          fillColor: isDark ? const Color(0xFF0F172A) : Colors.grey[50],
                          errorStyle: const TextStyle(color: Colors.red, fontWeight: FontWeight.w500),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: isDark ? const Color(0xFF334155) : Colors.grey[300]!)),
                          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: isDark ? const Color(0xFF0F172A) : Colors.grey[200]!)),
                          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Colors.blueAccent, width: 2)),
                          errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Colors.red, width: 1.5)),
                          focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Colors.red, width: 2.5)),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().length != 6) {
                            return "Please enter a complete 6-digit confirmation code";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),
                      
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: (dialogLoading || resendLoading)
                              ? null
                              : () async {
                                  setModalState(() => resendLoading = true);
                                  try {
                                    await _authService.resendEmailOtp(email: targetEmail);
                                    if (!mounted) return;
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text("A fresh verification token has been sent to your inbox!"), backgroundColor: Colors.blueAccent),
                                    );
                                  } catch (error) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          error.toString().replaceAll("Exception: ", ""),
                                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
                                        ),
                                        backgroundColor: getErrorBackgroundColor(context),
                                      ),
                                    );
                                  } finally {
                                    setModalState(() => resendLoading = false);
                                  }
                                },
                          child: resendLoading
                              ? const SizedBox(height: 16, width: 16, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.blueAccent))
                              : const Text("Resend Code", style: TextStyle(color: Colors.blueAccent, fontWeight: FontWeight.bold)),
                        ),
                      ),
                      const SizedBox(height: 16),
                      
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: (dialogLoading || resendLoading) 
                                  ? null 
                                  : () => Navigator.of(context).pop(),
                              style: OutlinedButton.styleFrom(
                                minimumSize: const Size.fromHeight(52),
                                side: BorderSide(color: isDark ? const Color(0xFF334155) : Colors.grey[300]!),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                              child: Text("Cancel", style: TextStyle(color: isDark ? Colors.grey[300] : Colors.grey[700], fontWeight: FontWeight.bold)),
                            ),
                          ),
                          const SizedBox(width: 12),
                          
                          Expanded(
                            child: ElevatedButton(
                              onPressed: (dialogLoading || resendLoading) ? null : () async {
                                if (!otpFormKey.currentState!.validate()) return;
                                
                                setModalState(() => dialogLoading = true);
                                
                                try {
                                  await _authService.verifyEmailOtp(
                                    email: targetEmail,
                                    token: tokenController.text.trim(),
                                  );
                                  
                                  if (!mounted) return;
                                  
                                  Navigator.of(context).pop(); 
                                  
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text("Email confirmed successfully! Please log in."), backgroundColor: Colors.green),
                                  );

                                  Navigator.of(context).pop();
                                  
                                } catch (error) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        error.toString().replaceAll("Exception: ", ""),
                                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
                                      ),
                                      backgroundColor: getErrorBackgroundColor(context),
                                    ),
                                  );
                                } finally {
                                  setModalState(() => dialogLoading = false);
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blueAccent,
                                foregroundColor: Colors.white,
                                minimumSize: const Size.fromHeight(52),
                                elevation: 0,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                              child: dialogLoading
                                  ? const SizedBox(height: 24, width: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2.5))
                                  : const Text("Verify", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildFieldLabel(String labelText, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(labelText, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: isDark ? Colors.grey[300] : Colors.grey[800])),
    );
  }

  InputDecoration _buildInputDecoration(String hint, IconData? prefixIcon, bool isDark) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: isDark ? Colors.grey[500] : Colors.grey[400], fontSize: 15),
      prefixIcon: prefixIcon != null ? Icon(prefixIcon, color: isDark ? Colors.grey[400] : Colors.grey[600], size: 22) : null,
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
