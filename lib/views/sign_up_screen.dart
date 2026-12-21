import 'package:flutter/material.dart';

import '../controllers/sign_up_controller.dart';
import '../models/sign_up_form.dart';

const _ink = Color(0xFF111E19);
const _primary = Color(0xFF003527);
const _dark = Color(0xFF064E3B);
const _green = Color(0xFF006C4A);
const _surface = Color(0xFFEDFDF3);
const _soft = Color(0xFFE7F7EE);
const _tint = Color(0xFFE2F2E8);
const _muted = Color(0xFF404944);
const _line = Color(0x66BFC9C3);
const _small = TextStyle(color: _muted, fontSize: 12, height: 1.4);
const _label = TextStyle(
  color: _ink,
  fontSize: 14,
  height: 1.45,
  fontWeight: FontWeight.w600,
);
const _box = BoxDecoration(
  color: Colors.white,
  borderRadius: BorderRadius.all(Radius.circular(12)),
  boxShadow: [
    BoxShadow(color: Color(0x0D000000), blurRadius: 2, offset: Offset(0, 1)),
  ],
);

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key, this.onLogin});

  final VoidCallback? onLogin;

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _controller = SignUpController();
  PasswordStrength _strength = PasswordStrength.empty;
  bool _hidePassword = true;
  bool _agreed = true;

  void _updateStrength(String value) {
    final strength = PasswordStrength.measure(value);
    if (_strength != strength) setState(() => _strength = strength);
  }

  void _notice(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            text,
            textDirection: TextDirection.rtl,
            style: const TextStyle(fontFamily: 'Cairo'),
          ),
          behavior: SnackBarBehavior.floating,
          backgroundColor: _primary,
        ),
      );
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    final errors = _formKey.currentState!.validateGranularly();
    if (errors.isNotEmpty) {
      Scrollable.ensureVisible(
        errors.first.context,
        alignment: 0.25,
        duration: const Duration(milliseconds: 200),
      );
      return;
    }
    if (!_agreed) {
      _notice('راجع شروط الخدمة وسياسة الخصوصية أولاً');
      return;
    }
    _notice('تم التحقق من البيانات التجريبية دون حفظها');
  }

  void _goToLogin() {
    if (widget.onLogin != null) {
      widget.onLogin!();
    } else if (Navigator.canPop(context)) {
      Navigator.pop(context);
    } else {
      _notice('شاشة تسجيل الدخول غير متصلة بهذه المعاينة');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Theme(
        data: Theme.of(context).copyWith(
          textTheme: Theme.of(
            context,
          ).textTheme.apply(fontFamily: 'Cairo', bodyColor: _ink),
        ),
        child: Scaffold(
          backgroundColor: _surface,
          appBar: AppBar(
            backgroundColor: _surface,
            surfaceTintColor: Colors.transparent,
            elevation: 2,
            shadowColor: const Color(0x17000000),
            toolbarHeight: 64,
            automaticallyImplyLeading: false,
            titleSpacing: 16,
            title: Row(
              children: [
                IconButton(
                  tooltip: 'رجوع',
                  icon: const Icon(
                    Icons.arrow_forward,
                    textDirection: TextDirection.ltr,
                    color: _ink,
                  ),
                  onPressed: () {
                    if (Navigator.canPop(context)) {
                      Navigator.pop(context);
                    } else {
                      _notice('أنت في معاينة شاشة إنشاء الحساب');
                    }
                  },
                ),
                const SizedBox(width: 6),
                const Expanded(
                  child: Text(
                    'إنشاء حساب متجر جديد دفتري',
                    maxLines: 2,
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 18,
                      height: 1.35,
                      fontWeight: FontWeight.w600,
                      color: _ink,
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                const CircleAvatar(
                  radius: 16,
                  backgroundColor: _dark,
                  child: Icon(
                    Icons.store_outlined,
                    color: Color(0xFF80BEA6),
                    size: 18,
                  ),
                ),
              ],
            ),
          ),
          body: SafeArea(
            top: false,
            child: Align(
              alignment: Alignment.topCenter,
              child: SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 30),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _intro(),
                        _field(
                          label: 'اسم صاحب المتجر',
                          badge: 'مطلوب',
                          hint: 'مثال: عبد الله بن خالد',
                          icon: Icons.person_outline,
                          validator: _controller.validateOwner,
                        ),
                        _field(
                          label: 'اسم المتجر أو النشاط التجاري',
                          badge: 'مطلوب',
                          hint: 'مثال: تموينات الياسمين، مخبز البركة',
                          icon: Icons.storefront_outlined,
                          validator: _controller.validateStore,
                        ),
                        _field(
                          label: 'رقم هاتف المتجر / واتساب',
                          hint: '59 123 4567',
                          type: TextInputType.phone,
                          icon: Icons.call_outlined,
                          validator: _controller.validatePhone,
                          note:
                              'يُستخدم للدخول وإرسال تذكيرات الديون الآلية للعملاء',
                        ),
                        _field(
                          label: 'البريد الإلكتروني (Gmail)',
                          badge: 'اختياري',
                          hint: 'store@gmail.com',
                          type: TextInputType.emailAddress,
                          icon: Icons.mail_outline,
                          validator: _controller.validateEmail,
                          note:
                              'لاستلام تقارير الحسابات والنسخ الاحتياطي السحابي',
                        ),
                        _field(
                          label: 'كلمة المرور',
                          hint: '••••••••',
                          type: TextInputType.visiblePassword,
                          icon: Icons.lock_outline,
                          validator: _controller.validatePassword,
                        ),
                        _StrengthMeter(_strength),
                        const SizedBox(height: 20),
                        _benefits(),
                        const SizedBox(height: 16),
                        _terms(),
                        const SizedBox(height: 18),
                        _submitButton(),
                        const SizedBox(height: 14),
                        Wrap(
                          alignment: WrapAlignment.center,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            const Text(
                              'لديك حساب متجر بالفعل؟',
                              style: TextStyle(fontSize: 14, color: _muted),
                            ),
                            TextButton(
                              onPressed: _goToLogin,
                              child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    'تسجيل الدخول',
                                    style: TextStyle(
                                      fontFamily: 'Cairo',
                                      fontSize: 14,
                                      color: _green,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  SizedBox(width: 3),
                                  Icon(
                                    Icons.arrow_back,
                                    size: 16,
                                    color: _green,
                                    textDirection: TextDirection.ltr,
                                  ),
                                ],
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
          ),
        ),
      ),
    );
  }

  Widget _intro() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: const Color(0xFF82F5C1),
            borderRadius: BorderRadius.circular(40),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.bolt, size: 16, color: _green),
              SizedBox(width: 5),
              Flexible(
                child: Text(
                  'تسجيل مجاني سريع في دقيقة واحدة',
                  style: TextStyle(
                    color: _green,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'انضم إلى دفتري',
          style: TextStyle(
            fontSize: 26,
            height: 1.36,
            fontWeight: FontWeight.bold,
            color: _ink,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'ابدأ بإدارة ديون ومبيعات متجرك بذكاء وراحة بال',
          style: TextStyle(fontSize: 14, height: 1.45, color: _muted),
        ),
        const SizedBox(height: 24),
        OutlinedButton.icon(
          icon: Image.asset(
            'assets/icons/google.png',
            width: 20,
            height: 20,
            excludeFromSemantics: true,
          ),
          label: const Text(
            'التسجيل السريع عبر Google',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Cairo',
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          style: OutlinedButton.styleFrom(
            foregroundColor: _ink,
            backgroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 52),
            side: const BorderSide(color: _line),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onPressed: () => _notice('التسجيل عبر Google غير مفعّل في المعاينة'),
        ),
        const Padding(
          padding: EdgeInsets.only(top: 9, bottom: 19),
          child: Row(
            children: [
              Expanded(child: Divider(color: _line)),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: Text('أو التعبئة يدوياً', style: _small),
              ),
              Expanded(child: Divider(color: _line)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _field({
    required String label,
    required String hint,
    required IconData icon,
    required FormFieldValidator<String> validator,
    String? badge,
    String? note,
    TextInputType type = TextInputType.text,
  }) {
    final password = type == TextInputType.visiblePassword;
    final phone = type == TextInputType.phone;
    final email = type == TextInputType.emailAddress;
    final shape = OutlineInputBorder(
      borderSide: BorderSide.none,
      borderRadius: BorderRadius.circular(12),
    );
    return Padding(
      padding: EdgeInsets.only(bottom: password ? 0 : 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(child: Text(label, style: _label)),
              if (badge != null) Text(badge, style: _small),
            ],
          ),
          const SizedBox(height: 6),
          DecoratedBox(
            decoration: _box,
            child: Semantics(
              label: label,
              child: TextFormField(
                validator: validator,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                keyboardType: type,
                textInputAction: password
                    ? TextInputAction.done
                    : TextInputAction.next,
                textDirection: phone || email
                    ? TextDirection.ltr
                    : TextDirection.rtl,
                textAlign: TextAlign.right,
                obscureText: password && _hidePassword,
                autocorrect: false,
                enableSuggestions: !password,
                onChanged: password ? _updateStrength : null,
                onFieldSubmitted: password ? (_) => _submit() : null,
                style: const TextStyle(fontSize: 14, height: 1.45, color: _ink),
                decoration: InputDecoration(
                  hintText: hint,
                  hintTextDirection: phone || email
                      ? TextDirection.ltr
                      : TextDirection.rtl,
                  hintStyle: const TextStyle(
                    color: Color(0xFF707974),
                    fontSize: 14,
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 15,
                    horizontal: 14,
                  ),
                  prefixIconConstraints: const BoxConstraints(
                    minHeight: 52,
                    minWidth: 44,
                  ),
                  prefixIcon: phone
                      ? const _DialCode()
                      : Icon(icon, size: 20, color: _muted),
                  suffixIcon: password
                      ? IconButton(
                          tooltip: _hidePassword
                              ? 'إظهار كلمة المرور'
                              : 'إخفاء كلمة المرور',
                          icon: Icon(
                            _hidePassword
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                            size: 20,
                            color: _muted,
                          ),
                          onPressed: () =>
                              setState(() => _hidePassword = !_hidePassword),
                        )
                      : phone
                      ? Icon(icon, size: 20, color: _muted)
                      : email
                      ? const Icon(
                          Icons.mark_email_read_outlined,
                          size: 18,
                          color: _green,
                        )
                      : null,
                  border: shape,
                  focusedBorder: shape.copyWith(
                    borderSide: const BorderSide(color: _green),
                  ),
                  errorBorder: shape.copyWith(
                    borderSide: const BorderSide(color: Color(0xFFBA1A1A)),
                  ),
                  errorStyle: const TextStyle(height: 1.45),
                  errorMaxLines: 2,
                ),
              ),
            ),
          ),
          if (note != null)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Row(
                children: [
                  const Icon(Icons.info_outline, size: 15, color: _green),
                  const SizedBox(width: 4),
                  Expanded(child: Text(note, style: _small)),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _benefits() {
    Widget item(IconData icon, String title, String detail) {
      return Row(
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: _tint,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: _green, size: 18),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: _small.copyWith(
                    fontWeight: FontWeight.w700,
                    color: _ink,
                  ),
                ),
                Text(detail, style: _small),
              ],
            ),
          ),
        ],
      );
    }

    return Container(
      padding: const EdgeInsets.all(8),
      decoration: _box.copyWith(color: _soft),
      child: Row(
        children: [
          Expanded(
            child: item(
              Icons.cloud_sync_outlined,
              'حفظ سحابي فوري',
              'نسخ آمن ومشفّر',
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: item(
              Icons.wifi_off,
              'يعمل بلا إنترنت',
              'مزامنة عند الاتصال',
            ),
          ),
        ],
      ),
    );
  }

  Widget _terms() {
    Widget link(String text) => InkWell(
      onTap: () => _notice('$text غير متاحة في المعاينة'),
      child: Text(
        text,
        style: _small.copyWith(
          color: _green,
          decoration: TextDecoration.underline,
        ),
      ),
    );
    return Row(
      children: [
        SizedBox.square(
          dimension: 28,
          child: Checkbox(
            value: _agreed,
            activeColor: _green,
            semanticLabel: 'الموافقة على الشروط',
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5),
            ),
            onChanged: (value) => setState(() => _agreed = value ?? false),
          ),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Wrap(
            spacing: 4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              const Text('أوافق على', style: _small),
              link('شروط الخدمة'),
              const Text('و', style: _small),
              link('سياسة الخصوصية'),
              const Text('الخاصة بدفتري', style: _small),
            ],
          ),
        ),
      ],
    );
  }

  Widget _submitButton() {
    return DecoratedBox(
      decoration: const ShapeDecoration(
        gradient: LinearGradient(colors: [_primary, _dark]),
        shape: StadiumBorder(),
        shadows: [
          BoxShadow(
            color: Color(0x26003527),
            offset: Offset(0, 3),
            blurRadius: 6,
          ),
        ],
      ),
      child: TextButton.icon(
        style: TextButton.styleFrom(
          minimumSize: const Size.fromHeight(52),
          foregroundColor: Colors.white,
        ),
        onPressed: _submit,
        icon: const Icon(Icons.how_to_reg, size: 20),
        label: const Text(
          'إنشاء الحساب وبدء الاستخدام',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'Cairo',
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}

class _DialCode extends StatelessWidget {
  const _DialCode();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.only(end: 10),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: const BoxDecoration(
        color: _tint,
        borderRadius: BorderRadius.horizontal(right: Radius.circular(12)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Semantics(
            label: 'فلسطين',
            image: true,
            child: const CustomPaint(
              size: Size(24, 12),
              painter: _PalestineFlag(),
            ),
          ),
          const SizedBox(width: 6),
          const Text(
            '+970',
            textDirection: TextDirection.ltr,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: _ink,
            ),
          ),
        ],
      ),
    );
  }
}

class _PalestineFlag extends CustomPainter {
  const _PalestineFlag();

  @override
  void paint(Canvas canvas, Size size) {
    final band = size.height / 3;
    final paint = Paint();
    canvas.drawRect(Offset.zero & size, paint..color = Colors.white);
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, band),
      paint..color = Colors.black,
    );
    canvas.drawRect(
      Rect.fromLTWH(0, 2 * band, size.width, band),
      paint..color = const Color(0xFF009736),
    );
    final triangle = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width / 3, size.height / 2)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(triangle, paint..color = const Color(0xFFEE2A35));
  }

  @override
  bool shouldRepaint(_PalestineFlag oldDelegate) => false;
}

class _StrengthMeter extends StatelessWidget {
  const _StrengthMeter(this.strength);
  final PasswordStrength strength;

  @override
  Widget build(BuildContext context) {
    final color = switch (strength) {
      PasswordStrength.weak => const Color(0xFFBA1A1A),
      PasswordStrength.medium => const Color(0xFF68DBA9),
      PasswordStrength.good => _green,
      PasswordStrength.strong => _dark,
      PasswordStrength.empty => Colors.transparent,
    };
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Column(
        children: [
          Row(
            children: [
              for (int i = 0; i < 4; i++) ...[
                if (i > 0) const SizedBox(width: 6),
                Expanded(
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    height: 6,
                    decoration: BoxDecoration(
                      color: i < strength.index
                          ? color
                          : const Color(0xFFD6E6DD),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('قوة الحماية', style: _small),
              Flexible(child: Text(strength.label, style: _small)),
            ],
          ),
        ],
      ),
    );
  }
}
