import 'package:daftari_app_project/views/dashbord/dashboard_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppColors {
  static const surface = Color(0xFFEDFDF3);
  static const surfaceLow = Color(0xFFE7F7EE);
  static const surfaceContainer = Color(0xFFE2F2E8);
  static const surfaceHigh = Color(0xFFDCECE2);
  static const surfaceHighest = Color(0xFFD6E6DD);
  static const surfaceLowest = Color(0xFFFFFFFF);
  static const primary = Color(0xFF003527);
  static const primaryContainer = Color(0xFF064E3B);
  static const onPrimaryContainer = Color(0xFF80BEA6);
  static const secondary = Color(0xFF006C4A);
  static const secondaryContainer = Color(0xFF82F5C1);
  static const secondaryFixedDim = Color(0xFF68DBA9);
  static const onSecondaryContainer = Color(0xFF00714E);
  static const error = Color(0xFFBA1A1A);
  static const onSurface = Color(0xFF111E19);
  static const onSurfaceVariant = Color(0xFF404944);
  static const outline = Color(0xFF707974);
  static const outlineVariant = Color(0xFFBFC9C3);
}

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _merchantCtrl = TextEditingController();
  final _storeCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  bool _obscure = true;
  bool _agreed = true;
  String _password = '';

  @override
  void dispose() {
    _merchantCtrl.dispose();
    _storeCtrl.dispose();
    _phoneCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  // ───────── Password strength ─────────
  ({int bars, Color color, String label}) get _strength {
    final len = _password.length;
    if (len == 0) {
      return (
        bars: 0,
        color: AppColors.surfaceHighest,
        label: 'أدخل 6 أحرف على الأقل'
      );
    }
    if (len < 6) return (bars: 1, color: AppColors.error, label: 'ضعيفة جداً');
    if (len < 8) {
      return (bars: 2, color: AppColors.secondaryFixedDim, label: 'متوسطة');
    }
    if (len < 10) return (bars: 3, color: AppColors.secondary, label: 'جيدة');
    return (
      bars: 4,
      color: AppColors.primaryContainer,
      label: 'قوية وممتازة'
    );
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    if (!_agreed) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('يجب الموافقة على الشروط والسياسة')),
      );
      return;
    }
    // TODO: أنشئ الحساب
    debugPrint('signup: ${_merchantCtrl.text} / ${_storeCtrl.text}');
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.surface,
        appBar: _appBar(),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _header(),
                const SizedBox(height: 24),
                _googleButton(),
                const SizedBox(height: 8),
                _orDivider(),
                const SizedBox(height: 16),
                _form(),
                const SizedBox(height: 24),
                _loginLink(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ───────── App bar ─────────
  PreferredSizeWidget _appBar() {
    return AppBar(
      backgroundColor: AppColors.surface,
      surfaceTintColor: Colors.transparent,
      scrolledUnderElevation: 1,
      toolbarHeight: 64,
      titleSpacing: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_forward, color: AppColors.onSurface),
        onPressed: () => Navigator.maybePop(context),
      ),
      title: const Text(
        'إنشاء حساب متجر جديد   دفتري',
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: AppColors.onSurface,
        ),
      ),
      actions: [
        Container(
          width: 32,
          height: 32,
          margin: const EdgeInsetsDirectional.only(end: 16),
          decoration: const BoxDecoration(
            color: AppColors.primaryContainer,
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.store_outlined,
              size: 18, color: AppColors.onPrimaryContainer),
        ),
      ],
    );
  }

  // ───────── Header / value proposition ─────────
  Widget _header() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.secondaryContainer,
            borderRadius: BorderRadius.circular(999),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.bolt, size: 15, color: AppColors.onSecondaryContainer),
              SizedBox(width: 6),
              Text(
                'تسجيل مجاني سريع في دقيقة واحدة',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: AppColors.onSecondaryContainer,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'انضم إلى دفتري',
          style: TextStyle(
            fontSize: 26,
            height: 1.3,
            fontWeight: FontWeight.w700,
            color: AppColors.onSurface,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'ابدأ بإدارة ديون ومبيعات متجرك بذكاء وراحة بال',
          style: TextStyle(fontSize: 14, color: AppColors.onSurfaceVariant),
        ),
      ],
    );
  }

  // ───────── Google button + divider ─────────
  Widget _googleButton() {
    return Material(
      color: AppColors.surfaceLowest,
      borderRadius: BorderRadius.circular(12),
      elevation: 1,
      shadowColor: Colors.black26,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          // TODO: Google sign-in
        },
        child: Container(
          height: 52,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
                color: AppColors.outlineVariant.withOpacity(0.4)),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // استبدلها بصورة شعار Google الرسمي (Image.asset) عند الإنتاج
              Text(
                'G',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF4285F4),
                ),
              ),
              SizedBox(width: 12),
              Text(
                'التسجيل السريع عبر Google',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.onSurface,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _orDivider() {
    final line = Expanded(
      child: Container(
          height: 1, color: AppColors.outlineVariant.withOpacity(0.4)),
    );
    return Row(
      children: [
        line,
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            'أو التعبئة يدوياً',
            style: TextStyle(fontSize: 11, color: AppColors.onSurfaceVariant),
          ),
        ),
        line,
      ],
    );
  }

  // ───────── Form ─────────
  Widget _form() {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _fieldLabel('اسم صاحب المتجر', hint: 'مطلوب'),
          const SizedBox(height: 6),
          TextFormField(
            controller: _merchantCtrl,
            textInputAction: TextInputAction.next,
            style: _inputStyle,
            decoration: _decoration(
              hint: 'مثال: عبد الله بن خالد',
              prefix: _icon(Icons.person_outline),
            ),
            validator: _required('الرجاء إدخال اسم صاحب المتجر'),
          ),
          const SizedBox(height: 16),
          _fieldLabel('اسم المتجر أو النشاط التجاري', hint: 'مطلوب'),
          const SizedBox(height: 6),
          TextFormField(
            controller: _storeCtrl,
            textInputAction: TextInputAction.next,
            style: _inputStyle,
            decoration: _decoration(
              hint: 'مثال: تموينات الياسمين، مخبز البركة',
              prefix: _icon(Icons.storefront_outlined),
            ),
            validator: _required('الرجاء إدخال اسم المتجر'),
          ),
          const SizedBox(height: 16),
          _phoneField(),
          const SizedBox(height: 16),
          _emailField(),
          const SizedBox(height: 16),
          _passwordField(),
          const SizedBox(height: 16),
          _trustBadges(),
          const SizedBox(height: 12),
          _termsRow(),
          const SizedBox(height: 16),
          _submitButton(),
        ],
      ),
    );
  }

  Widget _phoneField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _fieldLabel('رقم هاتف المتجر / واتساب'),
        const SizedBox(height: 6),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surfaceLowest,
            borderRadius: BorderRadius.circular(12),
            boxShadow: _shadow,
          ),
          clipBehavior: Clip.antiAlias,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 52,
                padding: const EdgeInsetsDirectional.only(start: 14, end: 12),
                color: AppColors.surfaceContainer,
                child: const Row(
                  children: [
                    Text('🇸🇦', style: TextStyle(fontSize: 16)),
                    SizedBox(width: 6),
                    Directionality(
                      textDirection: TextDirection.ltr,
                      child: Text(
                        '+966',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppColors.onSurface,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: TextFormField(
                  controller: _phoneCtrl,
                  keyboardType: TextInputType.phone,
                  textDirection: TextDirection.ltr,
                  textAlign: TextAlign.right,
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9 ]')),
                  ],
                  style: _inputStyle,
                  decoration: const InputDecoration(
                    hintText: '5X XXX XXXX',
                    hintStyle: TextStyle(color: AppColors.outline),
                    border: InputBorder.none,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                  ),
                  validator: _required('الرجاء إدخال رقم الهاتف'),
                ),
              ),
              const Padding(
                padding: EdgeInsets.only(left: 14, top: 16),
                child: Icon(Icons.call_outlined,
                    size: 20, color: AppColors.onSurfaceVariant),
              ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        _infoLine('يُستخدم للدخول وإرسال تذكيرات الديون الآلية للعملاء'),
      ],
    );
  }

  Widget _emailField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _fieldLabel('البريد الإلكتروني (Gmail)', hint: 'اختياري'),
        const SizedBox(height: 6),
        TextFormField(
          controller: _emailCtrl,
          keyboardType: TextInputType.emailAddress,
          textDirection: TextDirection.ltr,
          textAlign: TextAlign.right,
          textInputAction: TextInputAction.next,
          style: _inputStyle,
          decoration: _decoration(
            hint: 'store@gmail.com',
            prefix: _icon(Icons.mail_outline),
            suffix: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 14),
              child: Icon(Icons.mark_email_read_outlined,
                  size: 18, color: AppColors.secondary),
            ),
          ),
          validator: (v) {
            if (v == null || v.trim().isEmpty) return null; // اختياري
            return RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v.trim())
                ? null
                : 'بريد إلكتروني غير صالح';
          },
        ),
        const SizedBox(height: 4),
        _infoLine('لاستلام تقارير الحسابات والنسخ الاحتياطي السحابي'),
      ],
    );
  }

  Widget _passwordField() {
    final s = _strength;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _fieldLabel('كلمة المرور'),
        const SizedBox(height: 6),
        TextFormField(
          controller: _passCtrl,
          obscureText: _obscure,
          onChanged: (v) => setState(() => _password = v),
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
                color: AppColors.onSurfaceVariant,
              ),
              onPressed: () => setState(() => _obscure = !_obscure),
            ),
          ),
          validator: (v) => (v == null || v.length < 6)
              ? 'كلمة المرور 6 أحرف على الأقل'
              : null,
        ),
        const SizedBox(height: 8),
        Row(
          children: List.generate(4, (i) {
            final active = i < s.bars;
            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(left: i == 3 ? 0 : 6),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  height: 6,
                  decoration: BoxDecoration(
                    color: active ? s.color : AppColors.surfaceHighest,
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('قوة الحماية',
                style: TextStyle(
                    fontSize: 11, color: AppColors.onSurfaceVariant)),
            Text(s.label,
                style: const TextStyle(
                    fontSize: 11, color: AppColors.onSurfaceVariant)),
          ],
        ),
      ],
    );
  }

  Widget _trustBadges() {
    Widget badge(IconData icon, String title, String sub) => Expanded(
          child: Row(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainer,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, size: 18, color: AppColors.secondary),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: AppColors.onSurface)),
                    Text(sub,
                        style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.onSurfaceVariant)),
                  ],
                ),
              ),
            ],
          ),
        );

    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppColors.surfaceLow,
        borderRadius: BorderRadius.circular(12),
        boxShadow: _shadow,
      ),
      child: Row(
        children: [
          badge(Icons.cloud_sync_outlined, 'حفظ سحابي فوري', 'نسخ آمن ومشفّر'),
          const SizedBox(width: 8),
          badge(Icons.wifi_off, 'يعمل بلا إنترنت', 'مزامنة عند الاتصال'),
        ],
      ),
    );
  }

  Widget _termsRow() {
    const linkStyle = TextStyle(
      fontSize: 11,
      fontWeight: FontWeight.w600,
      color: AppColors.secondary,
      decoration: TextDecoration.underline,
    );
    return InkWell(
      onTap: () => setState(() => _agreed = !_agreed),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: _agreed ? AppColors.secondary : AppColors.surfaceHigh,
                borderRadius: BorderRadius.circular(6),
              ),
              child: _agreed
                  ? const Icon(Icons.check, size: 16, color: Colors.white)
                  : null,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text.rich(
              TextSpan(
                style: const TextStyle(
                    fontSize: 12,
                    height: 1.4,
                    color: AppColors.onSurfaceVariant),
                children: const [
                  TextSpan(text: 'أوافق على '),
                  TextSpan(text: 'شروط الخدمة', style: linkStyle),
                  TextSpan(text: ' و '),
                  TextSpan(text: 'سياسة الخصوصية', style: linkStyle),
                  TextSpan(text: ' الخاصة بدفتري'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _submitButton() {
    return Container(
      height: 52,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.centerRight,
          end: Alignment.centerLeft,
          colors: [AppColors.primary, AppColors.primaryContainer],
        ),
        borderRadius: BorderRadius.circular(999),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(999),
         onTap: _submit,
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.how_to_reg_outlined, size: 20, color: Colors.white),
              SizedBox(width: 8),
              Text(
                'إنشاء الحساب وبدء الاستخدام',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _loginLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          'لديك حساب متجر بالفعل؟',
          style: TextStyle(fontSize: 14, color: AppColors.onSurfaceVariant),
        ),
        TextButton(
          onPressed: () {
            // TODO: انتقل لشاشة تسجيل الدخول
          },
          style: TextButton.styleFrom(
            foregroundColor: AppColors.secondary,
            padding: const EdgeInsets.symmetric(horizontal: 6),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('تسجيل الدخول',
                  style:
                      TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
              SizedBox(width: 2),
              Icon(Icons.arrow_back, size: 16),
            ],
          ),
        ),
      ],
    );
  }

  // ───────── Helpers ─────────
  static const _inputStyle =
      TextStyle(fontSize: 14, color: AppColors.onSurface);

  List<BoxShadow> get _shadow => [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 3,
          offset: const Offset(0, 1),
        ),
      ];

  FormFieldValidator<String> _required(String msg) =>
      (v) => (v == null || v.trim().isEmpty) ? msg : null;

  Widget _icon(IconData icon) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: Icon(icon, size: 20, color: AppColors.onSurfaceVariant),
      );

  Widget _fieldLabel(String text, {String? hint}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          text,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.onSurface,
          ),
        ),
        if (hint != null)
          Text(hint,
              style: const TextStyle(
                  fontSize: 11, color: AppColors.onSurfaceVariant)),
      ],
    );
  }

  Widget _infoLine(String text) {
    return Row(
      children: [
        const Icon(Icons.info_outline, size: 15, color: AppColors.secondary),
        const SizedBox(width: 4),
        Expanded(
          child: Text(text,
              style: const TextStyle(
                  fontSize: 12, color: AppColors.onSurfaceVariant)),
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
      fillColor: AppColors.surfaceLowest,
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
