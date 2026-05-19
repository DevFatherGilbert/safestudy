import 'package:flutter/material.dart';

/// Unified educational marketplace user-friendly error helper mapping.
Color getErrorBackgroundColor(BuildContext context) {
  final isDark = Theme.of(context).brightness == Brightness.dark;
  return isDark ? const Color(0xFF7F1D1D) : const Color(0xFFDC2626); // Tailwind deep dark red vs premium light red
}

String getPrettyErrorMessage(dynamic error) {
  final errStr = error.toString().toLowerCase();

  if (errStr.contains('invalid_credentials') || 
      errStr.contains('invalid login credentials') || 
      errStr.contains('invalid credentials')) {
    return 'Invalid email or password. Please verify your credentials and try again.';
  }

  if (errStr.contains('email_not_confirmed') || 
      errStr.contains('email not confirmed') || 
      errStr.contains('email_not_verified')) {
    return 'Your email address is not verified yet. Please check your inbox for the OTP.';
  }

  if (errStr.contains('invalid email') || 
      errStr.contains('email is invalid') || 
      errStr.contains('invalid_email')) {
    return 'Please enter a valid email address format.';
  }

  if (errStr.contains('network') || 
      errStr.contains('socketexception') || 
      errStr.contains('connection failed') || 
      errStr.contains('failed host lookup')) {
    return 'Connection issue. Please check your internet connection and try again.';
  }

  if (errStr.contains('rate limit') || 
      errStr.contains('too many requests') || 
      errStr.contains('rate_limit_exceeded')) {
    return 'Too many login attempts. Please wait a few moments and try again.';
  }

  if (errStr.contains('user not found') || 
      errStr.contains('user_not_found')) {
    return 'No registered account was found with this email address.';
  }

  if (errStr.contains('password is too short') || 
      errStr.contains('weak password')) {
    return 'Password is too weak. Please use at least 6 characters.';
  }

  // Fallback to clean standard parsing without technical jargon prefix
  return error.toString()
      .replaceAll('Exception: ', '')
      .replaceAll('AuthApiException:', '')
      .replaceAll('AuthException:', '')
      .trim();
}
