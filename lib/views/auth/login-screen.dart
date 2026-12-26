import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/constants/app_colors.dart';
import 'signup_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

enum _Biometric { idle, checking, success }

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phoneCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  bool _usePhone = true;
  bool _obscure = true;
  bool _remember = true;
  int _countryIndex = 0;
  _Biometric _biometric = _Biometric.idle;

  static const _countries = [
    (flag: '🇸🇦', code: '+966'),
    (flag: '🇦🇪', code: '+971'),
    (flag: '🇪🇬', code: '+20'),
    (flag: '🇵🇰', code: '+92'),
  ];

  // ألوان من التصميم، انقلها إلى AppColors إذا حبيت
  static const _primaryFixed = Color(0xFFB0F0D6);
  static const _onPrimaryFixed = Color(0xFF002117);

  static const _logoUrl =
      'https://lh3.googleusercontent.com/aida/ALJJyrCMgX7pfezFHthoh8Q7fkZF-bw0nbId1QvD0bvH2J3brbn5YqPJX-uC5NdTv-cRZoI6XYU7MQeugd2O7NJdxBiakM4XvQBCp2t-XqZ23h3yBU1ph-teuMjYMRPliSY_pvoYIcR66mHjHXjg0SOyS8OVh0lGIhFgr_Mz4BJbpSg7PMRXPaFp6-3dmTalT7IEwwGcHeN77iYPe5bpDdOuQL8kz8fGoEN2O0ERf80Q0BvYMQ';

  @override
  void dispose() {
    _phoneCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final id = _usePhone
        ? '${_countries[_countryIndex].code} ${_phoneCtrl.text}'
        : _emailCtrl.text.trim();
    debugPrint('login: $id / remember: $_remember');
  }

  // TODO: محاكاة فقط مثل التصميم، استبدلها بتحقق حقيقي عبر local_auth
  Future<void> _simulateBiometric() async {
    if (_biometric != _Biometric.idle) return;
    setState(() => _biometric = _Biometric.checking);
    await Future.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    setState(() => _biometric = _Biometric.success);
    await Future.delayed(const Duration(milliseconds: 1800));
    if (!mounted) return;
    setState(() => _biometric = _Biometric.idle);
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.surface,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _header(),
                const SizedBox(height: 24),
                _loginCard(),
                const SizedBox(height: 20),
                _signupCard(),
                const SizedBox(height: 24),
                _trustFooter(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _header() {
    return Column(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 80,
              height: 80,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainer,
                borderRadius: BorderRadius.circular(16),
                boxShadow: _shadow,
              ),
              child: Image.network(
                _logoUrl,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => const Icon(
                  Icons.menu_book,
                  size: 40,
                  color: AppColors.primary,
                ),
              ),
            ),
            PositionedDirectional(
              end: -4,
              bottom: -4,
              child: Container(
                width: 20,
                height: 20,
                decoration: const BoxDecoration(
                  color: AppColors.secondaryContainer,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.verified,
                  size: 13,
                  color: AppColors.onSecondaryContainer,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        const Text(
          'دفتري',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w700,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'إدارة الديون الذكية لأصحاب المتاجر والمحلات',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.secondary,
          ),
        ),
      ],
    );
  }

  Widget _loginCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: _cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _welcome(),
          const SizedBox(height: 24),
          _form(),
          const SizedBox(height: 20),
          _orDivider(),
          const SizedBox(height: 12),
          _biometricButton(),
        ],
      ),
    );
  }

  Widget _welcome() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainer,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.storefront_outlined,
                      size: 14,
                      color: AppColors.secondary,
                    ),
                    SizedBox(width: 6),
                    Text(
                      'بوابة التاجر',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.secondary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'أهلاً بك مجدداً',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColors.onSurface,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'سجّل الدخول للوصول إلى دفتر حساباتك وإدارة أرصدة العملاء',
                style: TextStyle(
                  fontSize: 12,
                  height: 1.6,
                  color: AppColors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Container(
          width: 40,
          height: 40,
          decoration: const BoxDecoration(
            color: _primaryFixed,
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.menu_book, size: 20, color: _onPrimaryFixed),
        ),
      ],
    );
  }

  Widget _form() {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _modeSwitcher(),
          const SizedBox(height: 16),
          _usePhone ? _phoneField() : _emailField(),
          const SizedBox(height: 16),
          _passwordField(),
          const SizedBox(height: 8),
          _rememberRow(),
          const SizedBox(height: 16),
          _submitButton(),
        ],
      ),
    );
  }

  Widget _modeSwitcher() {
    Widget tab(String text, bool isPhone) {
      final active = _usePhone == isPhone;
      return Expanded(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => setState(() => _usePhone = isPhone),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              color: active ? AppColors.primary : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                color: active ? Colors.white : AppColors.onSurfaceVariant,
              ),
            ),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [tab('رقم الهاتف', true), tab('البريد الإلكتروني', false)],
      ),
    );
  }

  Widget _phoneField() {
    final country = _countries[_countryIndex];
    return Column(
      key: const ValueKey('phone'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _fieldLabel('رقم هاتف المتجر المسجل'),
        const SizedBox(height: 6),
        TextFormField(
          controller: _phoneCtrl,
          keyboardType: TextInputType.phone,
          textInputAction: TextInputAction.next,
          textDirection: TextDirection.ltr,
          textAlign: TextAlign.right,
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[0-9 ]')),
          ],
          style: _inputStyle,
          decoration: _decoration(
            hint: '50 123 4567',
            prefix: _countryButton(country.flag, country.code),
            suffix: _icon(Icons.smartphone),
          ),
          validator: _required('الرجاء إدخال رقم الهاتف'),
        ),
      ],
    );
  }

  Widget _countryButton(String flag, String code) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 8, end: 10),
      child: Material(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(8),
        child: InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: () => setState(
                () => _countryIndex = (_countryIndex + 1) % _countries.length,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              textDirection: TextDirection.ltr,
              children: [
                Text(
                  '$flag $code',
                  textDirection: TextDirection.ltr,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.onSurface,
                  ),
                ),
                const Icon(
                  Icons.expand_more,
                  size: 16,
                  color: AppColors.outline,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _emailField() {
    return Column(
      key: const ValueKey('email'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _fieldLabel('البريد الإلكتروني للمتجر'),
        const SizedBox(height: 6),
        TextFormField(
          controller: _emailCtrl,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          textDirection: TextDirection.ltr,
          textAlign: TextAlign.right,
          style: _inputStyle,
          decoration: _decoration(
            hint: 'owner@store.com',
            prefix: _icon(Icons.mail_outline),
          ),
          validator: (v) {
            if (v == null || v.trim().isEmpty) {
              return 'الرجاء إدخال البريد الإلكتروني';
            }
            return RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v.trim())
                ? null
                : 'بريد إلكتروني غير صالح';
          },
        ),
      ],
    );
  }

  Widget _passwordField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _fieldLabel('رمز الدخول أو كلمة المرور', hint: '(6+ خانات)'),
        const SizedBox(height: 6),
        TextFormField(
          controller: _passCtrl,
          obscureText: _obscure,
          onFieldSubmitted: (_) => _submit(),
          style: _inputStyle,
          decoration: _decoration(
            hint: '••••••••',
            prefix: _icon(Icons.lock_outline),
            suffix: IconButton(
              icon: Icon(
                _obscure
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
                size: 20,
                color: AppColors.outline,
              ),
              onPressed: () => setState(() => _obscure = !_obscure),
            ),
          ),
          validator: (v) => (v == null || v.length < 6)
              ? 'كلمة المرور 6 أحرف على الأقل'
              : null,
        ),
      ],
    );
  }

  Widget _rememberRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        InkWell(
          onTap: () => setState(() => _remember = !_remember),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 18,
                  height: 18,
                  decoration: BoxDecoration(
                    color: _remember
                        ? AppColors.secondary
                        : AppColors.surfaceHigh,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: _remember
                      ? const Icon(Icons.check, size: 14, color: Colors.white)
                      : null,
                ),
                const SizedBox(width: 8),
                const Text(
                  'تذكر هذا المتجر',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
        TextButton(
          onPressed: () {},
          style: TextButton.styleFrom(
            foregroundColor: AppColors.secondary,
            padding: const EdgeInsets.symmetric(horizontal: 4),
          ),
          child: const Text(
            'نسيت كلمة المرور؟',
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
          ),
        ),
      ],
    );
  }

  Widget _submitButton() {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.centerRight,
          end: Alignment.centerLeft,
          colors: [AppColors.primaryContainer, AppColors.secondary],
        ),
        borderRadius: BorderRadius.circular(999),
        boxShadow: _shadow,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(999),
          onTap: _submit,
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'تسجيل الدخول إلى الدفتر',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              SizedBox(width: 8),
              // ينعكس تلقائياً في RTL فيشير لليسار
              Icon(Icons.arrow_forward, size: 20, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }

  Widget _orDivider() {
    final line = Expanded(
      child: Container(height: 1, color: AppColors.surfaceHighest),
    );
    return Row(
      children: [
        line,
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            'دخول سريع',
            style: TextStyle(fontSize: 12, color: AppColors.outline),
          ),
        ),
        line,
      ],
    );
  }

  Widget _biometricButton() {
    final Widget leading;
    final String label;
    switch (_biometric) {
      case _Biometric.idle:
        leading = Container(
          width: 28,
          height: 28,
          decoration: const BoxDecoration(
            color: AppColors.secondaryContainer,
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.fingerprint,
            size: 18,
            color: AppColors.onSecondaryContainer,
          ),
        );
        label = 'أو الدخول بواسطة بصمة الإصبع';
      case _Biometric.checking:
        leading = const SizedBox(
          width: 18,
          height: 18,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: AppColors.secondary,
          ),
        );
        label = 'جارٍ التحقق من البصمة...';
      case _Biometric.success:
        leading = const Icon(
          Icons.check_circle,
          size: 18,
          color: AppColors.secondary,
        );
        label = 'تم تأكيد البصمة بنجاح!';
    }

    return Material(
      color: AppColors.surfaceLow,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: _simulateBiometric,
        child: SizedBox(
          height: 48,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              leading,
              const SizedBox(width: 10),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: _biometric == _Biometric.success
                      ? AppColors.secondary
                      : AppColors.onSurface,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _signupCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration,
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.surfaceContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.add_business_outlined,
              size: 22,
              color: AppColors.secondary,
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'صاحب محل جديد؟',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
                Text(
                  'ابدأ دفترك الرقمي الآن',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.onSurface,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          TextButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SignupScreen()),
            ),
            style: TextButton.styleFrom(
              backgroundColor: AppColors.secondaryContainer,
              foregroundColor: AppColors.onSecondaryContainer,
              shape: const StadiumBorder(),
              padding: const EdgeInsets.symmetric(horizontal: 14),
            ),
            child: const Text(
              'إنشاء حساب متجر',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }

  Widget _trustFooter() {
    Widget badge(IconData icon, String text) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: AppColors.secondary),
        const SizedBox(width: 4),
        Text(
          text,
          style: const TextStyle(fontSize: 12, color: AppColors.outline),
        ),
      ],
    );

    return Column(
      children: [
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 12,
          runSpacing: 8,
          children: [
            badge(Icons.verified_user_outlined, 'تشفير آمن 256 بت'),
            badge(Icons.cloud_sync_outlined, 'حفظ سحابي تلقائي'),
            badge(Icons.wifi_off, 'يعمل بدون إنترنت'),
          ],
        ),
        const SizedBox(height: 8),
        const Text(
          'نظام دفتري المالي المتكامل لإدارة المتاجر v2.4',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: AppColors.outline,
          ),
        ),
      ],
    );
  }

  static const _inputStyle = TextStyle(
    fontSize: 14,
    color: AppColors.onSurface,
  );

  List<BoxShadow> get _shadow => [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.05),
      blurRadius: 3,
      offset: const Offset(0, 1),
    ),
  ];

  BoxDecoration get _cardDecoration => BoxDecoration(
    color: AppColors.surfaceLowest,
    borderRadius: BorderRadius.circular(16),
    border: Border.all(
      color: AppColors.surfaceHighest.withValues(alpha: 0.4),
    ),
    boxShadow: _shadow,
  );

  FormFieldValidator<String> _required(String msg) =>
          (v) => (v == null || v.trim().isEmpty) ? msg : null;

  Widget _icon(IconData icon) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 14),
    child: Icon(icon, size: 20, color: AppColors.outline),
  );

  Widget _fieldLabel(String text, {String? hint}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          text,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: AppColors.onSurfaceVariant,
          ),
        ),
        if (hint != null)
          Text(
            hint,
            style: const TextStyle(fontSize: 11, color: AppColors.outline),
          ),
      ],
    );
  }

  InputDecoration _decoration({
    String? hint,
    Widget? prefix,
    Widget? suffix,
  }) {
    OutlineInputBorder border(Color c, double w) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: w == 0 ? BorderSide.none : BorderSide(color: c, width: w),
    );
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: AppColors.outline),
      filled: true,
      fillColor: AppColors.surfaceLow,
      prefixIcon: prefix,
      suffixIcon: suffix,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      constraints: const BoxConstraints(minHeight: 52),
      border: border(Colors.transparent, 0),
      enabledBorder: border(Colors.transparent, 0),
      focusedBorder: border(AppColors.secondary, 1.5),
      errorBorder: border(AppColors.error, 1),
      focusedErrorBorder: border(AppColors.error, 1.5),
    );
  }
}