import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthApiService {
  final SupabaseClient _client = Supabase.instance.client;

  void _log(String message) {
    if (kDebugMode) {
      print("🧪 StudySafe AUTH DEBUG: $message");
    }
  }

  Future<void> debugCheckProfileExists(String userId) async {
  try {
    print("🧪 CHECKING PROFILE IN DB FOR: $userId");

    final data = await _client
        .from('profiles')
        .select('*')
        .eq('id', userId)
        .maybeSingle();

    print("🧪 PROFILE CHECK RESULT: $data");

    if (data == null) {
      print("❌ PROFILE DOES NOT EXIST");
    } else {
      print("✅ PROFILE EXISTS!");
      print("🧪 ROLE: ${data['role']}");
    }
  } catch (e) {
    print("❌ PROFILE CHECK ERROR: $e");
  }
}

  /// =========================
  /// SIGN UP + PROFILE CREATION (FIXED)
  /// =========================
  Future<User?> signUpWithEmail({
    required String email,
    required String password,
    required String fullName,
    required String phoneNumber,
    required String role,
  }) async {
    try {
      _log("SIGNUP STARTED");

      final AuthResponse response = await _client.auth.signUp(
        email: email,
        password: password,
        data: {
          'full_name': fullName,
          'phone_number': phoneNumber,
          'role': role,
        },
      );

      final user = response.user;

      if (user == null) {
        _log("❌ USER NOT CREATED");
        return null;
      }

      _log("✅ USER CREATED: ${user.id}");

      /// 🔥 CRITICAL FIX: CREATE PROFILE IMMEDIATELY HERE
      await createUserProfile(
        userId: user.id,
        role: role,
        fullName: fullName,
        phoneNumber: phoneNumber,
      );

      _log("🚀 PROFILE CREATED SUCCESSFULLY");

      return user;
    } on AuthException catch (e) {
      _log("❌ AUTH ERROR: ${e.message}");
      throw Exception(e.message);
    } catch (e) {
      _log("❌ SIGNUP ERROR: $e");
      throw Exception(e.toString());
    }
  }

  /// =========================
  /// CREATE PROFILE (SAFE INSERT)
  /// =========================
  Future<void> createUserProfile({
    required String userId,
    required String role,
    required String fullName,
    required String phoneNumber,
  }) async {
    try {
      _log("PROFILE CREATION STARTED");

      await _client.from('profiles').insert({
        'id': userId,
        'role': role,
        'full_name': fullName,
        'phone_number': phoneNumber,
      });

      _log("✅ PROFILE INSERTED");

      /// Role-based tables
      if (role == 'teacher') {
        await _client.from('teachers').insert({
          'id': userId,
          'verification_status': false,
        });
        _log("✅ TEACHER CREATED");
      }

      if (role == 'tutor') {
        await _client.from('tutors').insert({
          'id': userId,
          'subjects': [],
          'hourly_rate': 0,
          'rating': 0,
          'verification_level': 'basic',
        });
        _log("✅ TUTOR CREATED");
      }
    } catch (e) {
      _log("❌ PROFILE ERROR: $e");
      throw Exception("Profile creation failed: $e");
    }
  }

  /// =========================
  /// OTP VERIFY
  /// =========================
  Future<AuthResponse> verifyEmailOtp({
    required String email,
    required String token,
  }) async {
    final response = await _client.auth.verifyOTP(
      email: email,
      token: token,
      type: OtpType.signup,
    );

    _log("✅ OTP VERIFIED");
    return response;
  }

  /// =========================
  /// RESEND OTP
  /// =========================
  Future<void> resendEmailOtp({required String email}) async {
    await _client.auth.resend(
      type: OtpType.signup,
      email: email,
    );

    _log("✅ OTP RESENT");
  }

  /// =========================
  /// SIGN IN
  /// =========================
  Future<User?> signInWithEmail({
    required String email,
    required String password,
  }) async {
    final response = await _client.auth.signInWithPassword(
      email: email,
      password: password,
    );

    return response.user;
  }

  /// =========================
  /// FETCH PROFILE
  /// =========================
Future<Map<String, dynamic>?> fetchUserProfile() async {
  try {
    final user = _client.auth.currentUser;

    _log("FETCHING PROFILE...");
    _log("AUTH USER: ${user?.id}");

    if (user == null) {
      _log("❌ NO AUTH USER");
      return null;
    }

    final response = await _client
        .from('profiles')
        .select()
        .eq('id', user.id)
        .maybeSingle();

    _log("PROFILE RAW RESPONSE: $response");

    if (response == null) {
      _log("❌ PROFILE NOT FOUND OR BLOCKED BY RLS");
      return null;
    }

    return response;
  } catch (e) {
    _log("❌ PROFILE FETCH ERROR: $e");
    return null;
  }
}

  /// =========================
  /// SIGN OUT
  /// =========================
  Future<void> signOut() async {
    await _client.auth.signOut();
  }

  User? get currentUser => _client.auth.currentUser;
}