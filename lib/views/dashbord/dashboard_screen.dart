import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0; // 0 = الرئيسية (Dashboard)

  // ألوان التصميم (من DESIGN.md)
  static const Color cBackground = Color(0xFFEDFDF3);
  static const Color cSurface = Color(0xFFFFFFFF);
  static const Color cSurfaceLow = Color(0xFFE7F7EE);
  static const Color cSurfaceContainer = Color(0xFFE2F2E8);
  static const Color cSurfaceHighest = Color(0xFFD6E6DD);
  static const Color cPrimary = Color(0xFF003527);
  static const Color cPrimaryContainer = Color(0xFF064E3B);
  static const Color cSecondary = Color(0xFF006C4A);
  static const Color cSecondaryContainer = Color(0xFF82F5C1);
  static const Color cSecondaryFixed = Color(0xFF85F8C4);
  static const Color cOnSurface = Color(0xFF111E19);
  static const Color cOnSurfaceVariant = Color(0xFF404944);
  static const Color cOutline = Color(0xFF707974);
  static const Color cError = Color(0xFFBA1A1A);
  static const Color cErrorContainer = Color(0xFFFFDAD6);

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: cBackground,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 100),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 16),
                      _buildGreetingSection(),
                      const SizedBox(height: 20),
                      _buildBalanceCard(),
                      const SizedBox(height: 20),
                      _buildQuickActions(),
                      const SizedBox(height: 20),
                      _buildAlertBanner(),
                      const SizedBox(height: 20),
                      _buildRecentTransactions(),
                      const SizedBox(height: 16),
                      _buildProgressCard(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: _buildBottomNav(),
      ),
    );
  }

  // ------------------------------------------------------------
  // Header
  // ------------------------------------------------------------
  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: cBackground.withOpacity(0.9),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 36, height: 36,
                decoration: const BoxDecoration(
                  color: cPrimaryContainer,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.storefront, color: Color(0xFFB0F0D6), size: 20),
              ),
              const SizedBox(width: 8),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('بقالة البركة',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: cOnSurface)),
                  Text('Dashboard Screen',
                      style: TextStyle(fontSize: 11, color: cOnSurfaceVariant)),
                ],
              ),
            ],
          ),
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.notifications_none, color: cOnSurfaceVariant),
                onPressed: () {},
              ),
              Container(
                width: 32, height: 32,
                decoration: const BoxDecoration(color: cPrimary, shape: BoxShape.circle),
                child: const Icon(Icons.person, color: Colors.white, size: 18),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ------------------------------------------------------------
  // Greeting
  // ------------------------------------------------------------
  Widget _buildGreetingSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  width: 44, height: 44,
                  decoration: const BoxDecoration(color: cSecondaryFixed, shape: BoxShape.circle),
                  child: const Icon(Icons.waving_hand, color: Color(0xFF005137), size: 24),
                ),
                const SizedBox(width: 12),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('صباح الخير والبركة',
                        style: TextStyle(fontSize: 11, color: cOnSurfaceVariant)),
                    Text('مرحباً، أبو طارق',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: cOnSurface)),
                  ],
                ),
              ],
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: cSurfaceContainer,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Row(
                children: [
                  CircleAvatar(radius: 4, backgroundColor: cSecondary),
                  SizedBox(width: 6),
                  Text('سحابي متصل', style: TextStyle(fontSize: 11, color: cOnSurfaceVariant)),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text('اليوم الخميس، 24 أكتوبر 2024',
                style: TextStyle(fontSize: 11, color: cOutline)),
            Text('مُحدّث قبل دقيقة',
                style: TextStyle(fontSize: 11, color: cOutline)),
          ],
        ),
      ],
    );
  }

  // ------------------------------------------------------------
  // Balance Card
  // ------------------------------------------------------------
  Widget _buildBalanceCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cSurface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 12, offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: const [
                  CircleAvatar(radius: 5, backgroundColor: cSecondary),
                  SizedBox(width: 8),
                  Text('إجمالي الديون المستحقة على العملاء',
                      style: TextStyle(fontSize: 14, color: cOnSurfaceVariant, fontWeight: FontWeight.w500)),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: cSurfaceLow,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text('دفتر الآجل',
                    style: TextStyle(fontSize: 11, color: cSecondary, fontWeight: FontWeight.w600)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text('14,850.00 ₪',
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: cOnSurface, letterSpacing: -0.5)),
          const SizedBox(height: 4),
          const Text('المبالغ قيد التحصيل لدى زبائن المتجر النشطين',
              style: TextStyle(fontSize: 12, color: cOutline)),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _statBadge(
                  icon: Icons.south_west,
                  iconBg: cSecondaryFixed,
                  iconColor: const Color(0xFF005137),
                  label: 'المحصّل هذا الشهر',
                  value: '+8,420.00 ₪',
                  valueColor: cSecondary,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _statBadge(
                  icon: Icons.group,
                  iconBg: cSurfaceHighest,
                  iconColor: cOnSurface,
                  label: 'المدينون النشطون',
                  value: '18 عميلاً',
                  valueColor: cOnSurface,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statBadge({
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required String label,
    required String value,
    required Color valueColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(color: cSurfaceLow, borderRadius: BorderRadius.circular(8)),
      child: Row(
        children: [
          Container(
            width: 32, height: 32,
            decoration: BoxDecoration(color: iconBg, shape: BoxShape.circle),
            child: Icon(icon, color: iconColor, size: 18),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontSize: 10, color: cOnSurfaceVariant)),
                Text(value,
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: valueColor)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ------------------------------------------------------------
  // Quick Actions
  // ------------------------------------------------------------
  Widget _buildQuickActions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text('إجراءات سريعة',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: cOnSurface)),
            Text('نقرة واحدة', style: TextStyle(fontSize: 11, color: cOutline)),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _quickAction(icon: Icons.person_add, bg: cSecondaryFixed, color: const Color(0xFF005137), label: '+ عميل'),
            _quickAction(icon: Icons.post_add, bg: cErrorContainer, color: const Color(0xFF93000A), label: 'دَين جديد'),
            _quickAction(icon: Icons.payments, bg: cSecondaryContainer, color: cSecondary, label: 'قبض دفعة'),
            _quickAction(icon: Icons.summarize, bg: cSurfaceHighest, color: cOnSurface, label: 'كشف سريع'),
          ],
        ),
      ],
    );
  }

  Widget _quickAction({
    required IconData icon,
    required Color bg,
    required Color color,
    required String label,
  }) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
        decoration: BoxDecoration(
          color: cSurface,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 6, offset: const Offset(0, 1)),
          ],
        ),
        child: Column(
          children: [
            Container(
              width: 48, height: 48,
              decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(height: 6),
            Text(label,
                style: const TextStyle(fontSize: 11, color: cOnSurface, fontWeight: FontWeight.w500),
                overflow: TextOverflow.ellipsis),
          ],
        ),
      ),
    );
  }

  // ------------------------------------------------------------
  // Alert Banner
  // ------------------------------------------------------------
  Widget _buildAlertBanner() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cSurface,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 36, height: 36,
                decoration: BoxDecoration(color: cSurfaceContainer, shape: BoxShape.circle),
                child: const Icon(Icons.notifications_active, color: cSecondary, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Text('متابعة المستحقات',
                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: cOnSurface)),
                        SizedBox(width: 6),
                        CircleAvatar(radius: 3, backgroundColor: cError),
                      ],
                    ),
                    const Text('3 عملاء تجاوزوا 30 يوماً دون سداد أي دفعة',
                        style: TextStyle(fontSize: 12, color: cOnSurfaceVariant)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: const [
                  Icon(Icons.timer, size: 14, color: cOutline),
                  SizedBox(width: 4),
                  Text('إجمالي متأخر: 1,120 ₪', style: TextStyle(fontSize: 11, color: cOutline)),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: cSurfaceHighest,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.chat, size: 16, color: cSecondary),
                    SizedBox(width: 6),
                    Text('إرسال تذكير ودي واتساب',
                        style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: cOnSurface)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ------------------------------------------------------------
  // Recent Transactions
  // ------------------------------------------------------------
  Widget _buildRecentTransactions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                const Text('أحدث المعاملات اليومية',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: cOnSurface)),
                const SizedBox(width: 6),
                Container(
                  width: 20, height: 20,
                  decoration: BoxDecoration(color: cSurfaceContainer, shape: BoxShape.circle),
                  alignment: Alignment.center,
                  child: const Text('3', style: TextStyle(fontSize: 11, color: cOnSurfaceVariant)),
                ),
              ],
            ),
            const Text('اليوم', style: TextStyle(fontSize: 11, color: cSecondary)),
          ],
        ),
        const SizedBox(height: 10),
        _transactionTile(
          initial: 'ر',
          name: 'رشيد أحمد',
          subtitle: 'دفعة نقدية مستلمة • منذ ساعتين',
          amount: '+150.00 ₪',
          amountColor: cSecondary,
          tag: 'قبض',
          tagBg: cSecondaryContainer,
          tagColor: cSecondary,
          avatarBg: cSecondaryFixed,
          avatarColor: const Color(0xFF005137),
          icon: Icons.check_circle,
        ),
        const SizedBox(height: 8),
        _transactionTile(
          initial: 'س',
          name: 'سوبرماركت بلال',
          subtitle: 'بضاعة بالأجل • الساعة 1:20 م',
          amount: '-480.00 ₪',
          amountColor: cError,
          tag: 'آجل',
          tagBg: cErrorContainer,
          tagColor: const Color(0xFF93000A),
          avatarBg: cErrorContainer,
          avatarColor: const Color(0xFF93000A),
          icon: Icons.shopping_bag,
        ),
        const SizedBox(height: 8),
        _transactionTile(
          initial: 'ط',
          name: 'طارق محمود',
          subtitle: 'سداد قسط نقدي • الساعة 10:45 ص',
          amount: '+80.00 ₪',
          amountColor: cSecondary,
          tag: 'قبض',
          tagBg: cSecondaryContainer,
          tagColor: cSecondary,
          avatarBg: cSecondaryFixed,
          avatarColor: const Color(0xFF005137),
          icon: Icons.check_circle,
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(color: cSurfaceContainer, borderRadius: BorderRadius.circular(12)),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('عرض كافة المعاملات (86)',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: cOnSurfaceVariant)),
              SizedBox(width: 6),
              Icon(Icons.arrow_back, size: 18, color: cOnSurfaceVariant),
            ],
          ),
        ),
      ],
    );
  }

  Widget _transactionTile({
    required String initial,
    required String name,
    required String subtitle,
    required String amount,
    required Color amountColor,
    required String tag,
    required Color tagBg,
    required Color tagColor,
    required Color avatarBg,
    required Color avatarColor,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: cSurface,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 6, offset: const Offset(0, 1)),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 40, height: 40,
            decoration: BoxDecoration(color: avatarBg, shape: BoxShape.circle),
            alignment: Alignment.center,
            child: Text(initial, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: avatarColor)),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: cOnSurface)),
                Row(
                  children: [
                    Icon(icon, size: 14, color: amountColor),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(subtitle,
                          style: const TextStyle(fontSize: 11, color: cOutline),
                          overflow: TextOverflow.ellipsis),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(amount, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: amountColor)),
              Container(
                margin: const EdgeInsets.only(top: 4),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(color: tagBg, borderRadius: BorderRadius.circular(20)),
                child: Text(tag, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: tagColor)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ------------------------------------------------------------
  // Progress Card
  // ------------------------------------------------------------
  Widget _buildProgressCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: cSurfaceLow, borderRadius: BorderRadius.circular(12)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: const [
          Expanded(
            child: Row(
              children: [
                Icon(Icons.health_and_safety, color: cSecondary, size: 22),
                SizedBox(width: 8),
                Expanded(
                  child: Text('نسبة التحصيل الشهري ممتازة (68% من الهدف)',
                      style: TextStyle(fontSize: 12, color: cOnSurfaceVariant)),
                ),
              ],
            ),
          ),
          Text('ممتاز', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: cSecondary)),
        ],
      ),
    );
  }

  // ------------------------------------------------------------
  // Bottom Navigation Bar
  // ------------------------------------------------------------
  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: cBackground.withOpacity(0.95),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 12, offset: const Offset(0, -2)),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (i) => setState(() => _selectedIndex = i),
        backgroundColor: Colors.transparent,
        elevation: 0,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: cSecondary,
        unselectedItemColor: cOnSurfaceVariant,
        selectedFontSize: 11,
        unselectedFontSize: 11,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'الرئيسية'),
          BottomNavigationBarItem(icon: Icon(Icons.group), label: 'العملاء'),
          BottomNavigationBarItem(icon: Icon(Icons.receipt_long), label: 'المعاملات'),
          BottomNavigationBarItem(icon: Icon(Icons.psychology), label: 'المساعد الذكي'),
          BottomNavigationBarItem(icon: Icon(Icons.menu), label: 'المزيد'),
        ],
      ),
    );
  }
}