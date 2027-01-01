import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:yexpress_app/Constants/app_colors.dart';
import 'package:yexpress_app/Constants/app_strings.dart';
import 'package:yexpress_app/Controllers/app_state_provider.dart';
import 'package:yexpress_app/CustomWidgets/empty_state_widget.dart';
import 'package:yexpress_app/CustomWidgets/operation_widget.dart';
import 'package:yexpress_app/Utils/routing_manager.dart';

/// شاشة البحث العام (`SearchScreen` — `/homeScreen/SearchScreen`).
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ops = context.watch<AppStateProvider>().operations;
    final q = _query.trim().toLowerCase();
    final results = q.isEmpty
        ? ops
        : ops.where((op) {
            return op.clientName.toLowerCase().contains(q) ||
                op.phone.contains(q) ||
                op.numberRequest.toLowerCase().contains(q);
          }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.generalSearch)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            child: TextField(
              controller: _searchController,
              autofocus: true,
              onChanged: (v) => setState(() => _query = v),
              style: const TextStyle(fontFamily: 'Tajawal', fontSize: 14),
              decoration: InputDecoration(
                hintText: AppStrings.searchHint,
                prefixIcon: const Icon(Icons.search_rounded, color: AppColors.brandPurple),
                suffixIcon: _query.isEmpty
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.clear_rounded),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _query = '');
                        },
                      ),
              ),
            ),
          ),
          Expanded(
            child: results.isEmpty
                ? const EmptyStateWidget(
                    icon: Icons.search_off_rounded,
                    title: AppStrings.noData,
                    subtitle: 'لم يتم العثور على نتائج مطابقة لبحثك',
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                    itemCount: results.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final op = results[index];
                      return OperationWidget(
                        operation: op,
                        onTap: () => context.push(
                          AppRoutes.operationDetail,
                          extra: op.numberRequest,
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
