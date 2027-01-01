import 'package:go_router/go_router.dart';
import 'package:yexpress_app/Views/auth/otp_screen.dart';
import 'package:yexpress_app/Views/auth/reset_password_screen.dart';
import 'package:yexpress_app/Views/auth/sign_in_screen.dart';
import 'package:yexpress_app/Views/auth/verification_screen.dart';
import 'package:yexpress_app/Views/createRequest/create_request_screen.dart';
import 'package:yexpress_app/Views/homeDetails/home_details_screen.dart';
import 'package:yexpress_app/Views/main_shell/main_shell_screen.dart';
import 'package:yexpress_app/Views/myRequests/show_operation_detail_screen.dart';
import 'package:yexpress_app/Views/myRequests/widgets/search_screen.dart';
import 'package:yexpress_app/Views/notification/notification_screen.dart';
import 'package:yexpress_app/Views/profile/profile_information_screen.dart';
import 'package:yexpress_app/Views/profile/profile_reset_password_screen.dart';
import 'package:yexpress_app/Views/splash/splash_screen.dart';

/// المسارات النصية المطابقة للقسم 3.1 في `FRONTEND_SPECS.md`.
abstract final class AppRoutes {
  static const String splash = '/';
  static const String signIn = '/SignInScreen';
  static const String otp = '/SignInScreen/OTPScreen';
  static const String verification = '/SignInScreen/VerificationScreen';
  static const String resetPassword = '/SignInScreen/ResetPasswordScreen';
  static const String home = '/homeScreen';
  static const String homeDetails = '/homeScreen/homeDetails';
  static const String createRequest = '/homeScreen/CreateRequestScreen';
  static const String search = '/homeScreen/SearchScreen';
  static const String operationDetail = '/homeScreen/ShowOperationDetailScreen';
  static const String notifications = '/homeScreen/notifications';
  static const String profile = '/homeScreen/profileScreen';
  static const String profileInfo = '/homeScreen/profileScreen/ProfileInformationScreen';
  static const String profileResetPassword = '/homeScreen/profileScreen/ProfileResetPassword';
}

/// مدير التوجيه (`RoutingManager`) باستخدام `go_router`.
abstract final class RoutingManager {
  static GoRouter createRouter({String initialLocation = AppRoutes.splash}) {
    return GoRouter(
      initialLocation: initialLocation,
      routes: [
        GoRoute(
          path: AppRoutes.splash,
          builder: (_, _) => const MyCustomSplashScreen(),
        ),
        GoRoute(
          path: AppRoutes.signIn,
          builder: (_, _) => const SignInScreen(),
        ),
        GoRoute(
          path: AppRoutes.verification,
          builder: (_, _) => const VerificationScreen(),
        ),
        GoRoute(
          path: AppRoutes.otp,
          builder: (_, state) => OTPScreen(
            isPasswordReset: (state.extra as bool?) ?? false,
          ),
        ),
        GoRoute(
          path: AppRoutes.resetPassword,
          builder: (_, _) => const ResetPasswordScreen(),
        ),
        GoRoute(
          path: AppRoutes.home,
          builder: (_, _) => const MainShellScreen(),
        ),
        GoRoute(
          path: AppRoutes.homeDetails,
          builder: (_, _) => const HomeDetailsScreen(),
        ),
        GoRoute(
          path: AppRoutes.createRequest,
          builder: (_, _) => const CreateRequestScreen(),
        ),
        GoRoute(
          path: AppRoutes.search,
          builder: (_, _) => const SearchScreen(),
        ),
        GoRoute(
          path: AppRoutes.operationDetail,
          builder: (_, state) => ShowOperationDetailScreen(
            requestNumber: (state.extra as String?) ?? '',
          ),
        ),
        GoRoute(
          path: AppRoutes.notifications,
          builder: (_, _) => const NotificationScreen(),
        ),
        GoRoute(
          path: AppRoutes.profileInfo,
          builder: (_, _) => const ProfileInformationScreen(),
        ),
        GoRoute(
          path: AppRoutes.profileResetPassword,
          builder: (_, _) => const ProfileResetPasswordScreen(),
        ),
      ],
    );
  }
}
