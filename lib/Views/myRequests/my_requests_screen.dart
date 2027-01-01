import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:yexpress_app/Constants/app_colors.dart';
import 'package:yexpress_app/Constants/app_strings.dart';
import 'package:yexpress_app/Controllers/app_state_provider.dart';
import 'package:yexpress_app/Utils/routing_manager.dart';
import 'package:yexpress_app/Views/myRequests/operationScreen/all_operation_screen.dart';
import 'package:yexpress_app/Views/myRequests/operationScreen/operation_suspended_screen.dart';

/// شاشة الطلبات والعمليات (`MyRequestsScreen`).
/// تستخدم `TabController` (مطابقة لـ `TickerProviderStateMixin` المرصود في المواصفات).
class MyRequestsScreen extends StatefulWidget {
  const MyRequestsScreen({super.key});

  @override
  State<MyRequestsScreen> createState() => _MyRequestsScreenState();
}

class _MyRequestsScreenState extends State<MyRequestsScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final suspendedCount = context.watch<AppStateProvider>().suspendedOperations.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.operations),
        actions: [
          IconButton(
            tooltip: AppStrings.generalSearch,
            onPressed: () => context.push(AppRoutes.search),
            icon: const Icon(Icons.search_rounded),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColors.brandPurple,
          unselectedLabelColor: AppColors.textSecondary,
          indicatorColor: AppColors.primaryOrange,
          indicatorWeight: 3,
          labelStyle: const TextStyle(fontFamily: 'Tajawal', fontWeight: FontWeight.w700),
          tabs: [
            const Tab(text: 'كل العمليات'),
            Tab(text: suspendedCount > 0 ? 'المعلّقة ($suspendedCount)' : 'المعلّقة'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          AllOperationScreen(),
          OperationSuspendedScreen(),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.primaryOrange,
        foregroundColor: Colors.white,
        onPressed: () => context.push(AppRoutes.createRequest),
        icon: const Icon(Icons.add_rounded),
        label: const Text(
          'طلب جديد',
          style: TextStyle(fontFamily: 'Tajawal', fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}
