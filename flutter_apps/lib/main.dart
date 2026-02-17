import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/presentation/pages/login_page.dart';
import 'features/auth/presentation/pages/signup_page.dart';
import 'features/auth/presentation/pages/forgot_password_page.dart';
import 'features/bachelor/presentation/pages/home_page.dart';
import 'features/bachelor/presentation/pages/search_page.dart';
import 'features/bachelor/presentation/pages/saved_page.dart';
import 'features/bachelor/presentation/pages/nearby_page.dart';
import 'features/bachelor/presentation/pages/profile_page.dart';
import 'features/bachelor/presentation/pages/property_details_page.dart';
import 'features/bachelor/presentation/layout/bachelor_layout.dart';
import 'features/owner/presentation/pages/owner_dashboard.dart';
import 'features/splash/presentation/pages/splash_screen.dart';
import 'screens/responsive_home.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';



final GoRouter _router = GoRouter(
  initialLocation: '/',
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return const SplashScreen();
      },
    ),
    GoRoute(
      path: '/login',
      builder: (BuildContext context, GoRouterState state) {
        return const LoginPage();
      },
    ),
    GoRoute(
      path: '/signup',
      builder: (BuildContext context, GoRouterState state) {
        return const SignupPage();
      },
    ),
    GoRoute(
      path: '/forgot_password',
      builder: (BuildContext context, GoRouterState state) {
        return const ForgotPasswordPage();
      },
    ),
    GoRoute(
      path: '/property/:id',
      builder: (context, state) {
        final id = state.pathParameters['id']!;
        return PropertyDetailsPage(propertyId: id);
      },
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return BachelorMainLayout(navigationShell: navigationShell);
      },
      branches: [
        // 0: Home
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/bachelor/home',
              builder: (context, state) => const BachelorHomePage(),
            ),
          ],
        ),
        // 1: Search
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/bachelor/search',
              builder: (context, state) => const SearchPage(),
            ),
          ],
        ),
        // 2: Nearby (Center FAB)
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/bachelor/nearby',
              builder: (context, state) => const NearbyPage(),
            ),
          ],
        ),
        // 3: Saved
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/bachelor/saved',
              builder: (context, state) => const SavedPage(),
            ),
          ],
        ),
        // 4: Profile
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/bachelor/profile',
              builder: (context, state) => const ProfilePage(),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: '/owner/dashboard',
      builder: (BuildContext context, GoRouterState state) {
        return const OwnerDashboardPage();
      },
    ),
    GoRoute(
      path: '/responsive_design_task',
      builder: (BuildContext context, GoRouterState state) {
        return const ResponsiveHome();
      },
    ),
  ],
);
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'BachelorHome',
      theme: AppTheme.lightTheme,
      routerConfig: _router,
      debugShowCheckedModeBanner: false,
    );
  }
}