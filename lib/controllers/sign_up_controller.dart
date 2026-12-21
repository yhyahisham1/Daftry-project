import '../models/sign_up_form.dart';

class SignUpController {
  String? validateStore(String? value) {
    if (value == null || value.trim().isEmpty) return 'أدخل اسم المتجر';
    return null;
  }

  String? validateOwner(String? value) {
    if (value == null || value.trim().isEmpty) return 'أدخل اسمك';
    return null;
  }

  String? validatePhone(String? value) {
    final phone = value?.trim() ?? '';
    if (phone.isEmpty) return 'أدخل رقم الهاتف';
    final number = phone.replaceAll(RegExp(r'[\s()-]'), '');
    if (!RegExp(r'^\+?[0-9٠-٩۰-۹]{7,15}$').hasMatch(number)) {
      return 'تحقق من رقم الهاتف';
    }
    return null;
  }

  String? validateEmail(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) return null;
    if (!RegExp(r'^[^\s@]+@[^\s@]+[.][^\s@]+$').hasMatch(email)) {
      return 'تحقق من البريد الإلكتروني';
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.trim().isEmpty) return 'أدخل كلمة المرور';
    if (PasswordStrength.measure(value) == PasswordStrength.weak) {
      return 'أدخل 6 أحرف على الأقل';
    }
    return null;
  }
}
