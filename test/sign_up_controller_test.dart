import 'package:daftari_app_project/controllers/sign_up_controller.dart';
import 'package:daftari_app_project/models/sign_up_form.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final controller = SignUpController();

  test('Reject blank store and owner names', () {
    expect(controller.validateStore('   '), isNotNull);
    expect(controller.validateOwner(''), isNotNull);
    expect(controller.validateStore('متجر تجريبي'), isNull);
    expect(controller.validateOwner('اسم تجريبي'), isNull);
  });

  test('Phone accepts Arabic and Western digits, not letters', () {
    expect(controller.validatePhone('0590000000'), isNull);
    expect(controller.validatePhone('٠٥٩٠٠٠٠٠٠٠'), isNull);
    expect(controller.validatePhone('059abc1234'), isNotNull);
    expect(controller.validatePhone('123'), isNotNull);
    expect(controller.validatePhone(null), isNotNull);
  });

  test('Strength responds to typing and clearing the password', () {
    expect(PasswordStrength.measure(''), PasswordStrength.empty);
    expect(PasswordStrength.measure('abc'), PasswordStrength.weak);
    expect(PasswordStrength.measure('Abcdef'), PasswordStrength.medium);
    expect(PasswordStrength.measure('Abcdef12'), PasswordStrength.good);
    expect(PasswordStrength.measure('Daftari!20'), PasswordStrength.strong);
    expect(controller.validatePassword('       '), isNotNull);
    expect(controller.validatePassword('Daftari!20'), isNull);
  });
  test('Email is optional, but a supplied address must be formatted', () {
    expect(controller.validateEmail(' '), isNull);
    expect(controller.validateEmail('store@gmail.com'), isNull);
    expect(controller.validateEmail('store@'), isNotNull);
    expect(controller.validatePassword('12345'), isNotNull);
    expect(controller.validatePassword('123456'), isNull);
  });
}
