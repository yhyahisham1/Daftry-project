enum PasswordStrength {
  empty('أدخل 6 أحرف على الأقل'),
  weak('ضعيفة جداً'),
  medium('متوسطة'),
  good('جيدة'),
  strong('قوية وممتازة');

  const PasswordStrength(this.label);
  final String label;

  static PasswordStrength measure(String password) {
    if (password.isEmpty) return PasswordStrength.empty;
    if (password.length < 6) return PasswordStrength.weak;
    if (password.length < 8) return PasswordStrength.medium;
    if (password.length < 10) return PasswordStrength.good;
    return PasswordStrength.strong;
  }
}
