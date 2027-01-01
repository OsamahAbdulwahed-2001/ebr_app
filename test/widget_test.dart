import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yexpress_app/Constants/app_strings.dart';
import 'package:yexpress_app/Utils/routing_manager.dart';
import 'package:yexpress_app/main.dart';

void main() {
  testWidgets('App starts in RTL Arabic with Tajawal font and shows SignIn', (tester) async {
    await tester.pumpWidget(const YExpressApp(initialLocation: AppRoutes.signIn));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.signIn), findsWidgets);
    expect(find.text(AppStrings.phoneNumber), findsOneWidget);

    final context = tester.element(find.text(AppStrings.phoneNumber));
    expect(Directionality.of(context), TextDirection.rtl);
    expect(Theme.of(context).textTheme.bodyMedium?.fontFamily, 'Tajawal');
  });

  testWidgets('Main shell renders all 5 tabs in Arabic', (tester) async {
    await tester.pumpWidget(const YExpressApp(initialLocation: AppRoutes.home));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.home), findsOneWidget);
    expect(find.text(AppStrings.operations), findsOneWidget);
    expect(find.text(AppStrings.notifications), findsOneWidget);
    expect(find.text(AppStrings.financialBalance), findsWidgets);
    expect(find.text(AppStrings.profile), findsOneWidget);
  });
}
