import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:yexpress_app/Constants/app_strings.dart';
import 'package:yexpress_app/Constants/app_theme.dart';
import 'package:yexpress_app/Controllers/app_state_provider.dart';
import 'package:yexpress_app/CustomWidgets/internet_connection.dart';
import 'package:yexpress_app/Utils/routing_manager.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const YExpressApp());
}

class YExpressApp extends StatefulWidget {
  const YExpressApp({super.key, this.initialLocation = AppRoutes.splash});

  final String initialLocation;

  @override
  State<YExpressApp> createState() => _YExpressAppState();
}

class _YExpressAppState extends State<YExpressApp> {
  late final GoRouter _router =
      RoutingManager.createRouter(initialLocation: widget.initialLocation);

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AppStateProvider(),
      child: MaterialApp.router(
        title: AppStrings.appName,
        debugShowCheckedModeBanner: false,
        theme: AppThemes.lightTheme,
        locale: const Locale('ar'),
        supportedLocales: const [Locale('ar')],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        routerConfig: _router,
        builder: (context, child) {
          final isOffline = context.watch<AppStateProvider>().isOfflineSimulated;
          return Directionality(
            textDirection: TextDirection.rtl,
            child: Stack(
              children: [
                child ?? const SizedBox.shrink(),
                if (isOffline)
                  Positioned.fill(
                    child: InternetConnectionScreen(
                      onRetry: () => context
                          .read<AppStateProvider>()
                          .toggleOfflineSimulation(false),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
