import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:yexpress_app/Constants/app_colors.dart';
import 'package:yexpress_app/Constants/app_strings.dart';
import 'package:yexpress_app/Controllers/app_state_provider.dart';
import 'package:yexpress_app/Views/financialBalance/financial_balance_screen.dart';
import 'package:yexpress_app/Views/home/home_screen.dart';
import 'package:yexpress_app/Views/myRequests/my_requests_screen.dart';
import 'package:yexpress_app/Views/notification/notification_screen.dart';
import 'package:yexpress_app/Views/profile/profile_screen.dart';

/// الهيكل الرئيسي مع شريط تنقل سفلي دائم (مستلهم من `persistent_bottom_nav_bar`).
/// الترتيب: الرئيسية، العمليات، الاشعارات، التقارير المالية، حسابي.
class MainShellScreen extends StatefulWidget {
  const MainShellScreen({super.key});

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  int _currentIndex = 0;

  void _switchTab(int index) {
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final unreadCount = context.watch<AppStateProvider>().unreadNotificationsCount;

    final pages = [
      HomeScreen(onSwitchTab: _switchTab),
      const MyRequestsScreen(),
      const NotificationScreen(),
      const FinancialBalanceScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: pages,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 16,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: _switchTab,
          items: [
            const BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home_rounded),
              label: AppStrings.home,
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.receipt_long_outlined),
              activeIcon: Icon(Icons.receipt_long_rounded),
              label: AppStrings.operations,
            ),
            BottomNavigationBarItem(
              icon: Badge(
                isLabelVisible: unreadCount > 0,
                backgroundColor: AppColors.primaryOrange,
                label: Text('$unreadCount'),
                child: const Icon(Icons.notifications_outlined),
              ),
              activeIcon: Badge(
                isLabelVisible: unreadCount > 0,
                backgroundColor: AppColors.primaryOrange,
                label: Text('$unreadCount'),
                child: const Icon(Icons.notifications_rounded),
              ),
              label: AppStrings.notifications,
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.account_balance_wallet_outlined),
              activeIcon: Icon(Icons.account_balance_wallet_rounded),
              label: AppStrings.financialBalance,
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.person_outline_rounded),
              activeIcon: Icon(Icons.person_rounded),
              label: AppStrings.profile,
            ),
          ],
        ),
      ),
    );
  }
}
