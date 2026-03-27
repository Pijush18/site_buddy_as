import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// ============================================================================
// Relative Imports for Feature Screens
// ============================================================================
import '../../features/home/presentation/home_screen.dart';

// ============================================================================
// Application Routing Configuration using GoRouter
// ============================================================================

abstract class AppRouter {
  /// Global navigator key
  static final GlobalKey<NavigatorState> _rootNavigatorKey =
      GlobalKey<NavigatorState>(debugLabel: 'root');

  /// Shell navigator key for the main navigation
  static final GlobalKey<NavigatorState> _shellNavigatorKey =
      GlobalKey<NavigatorState>(debugLabel: 'shell');

  /// Router configuration
  static final GoRouter router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/home',
    debugLogDiagnostics: true,
    routes: [
      // ======================================================================
      // Shell Route for persistent bottom navigation
      // ======================================================================
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MainNavigationShell(navigationShell: navigationShell);
        },
        branches: [
          // ------------------------------------------------------------------
          // HOME BRANCH
          // ------------------------------------------------------------------
          StatefulShellBranch(
            navigatorKey: GlobalKey<NavigatorState>(debugLabel: 'home'),
            routes: [
              GoRoute(
                path: '/home',
                name: 'home',
                builder: (context, state) => const HomeScreen(),
                routes: [
                  GoRoute(
                    path: 'assistant',
                    name: 'assistant',
                    builder: (context, state) => const AssistantScreen(),
                  ),
                ],
              ),
            ],
          ),
          // ------------------------------------------------------------------
          // RCC DESIGN BRANCH
          // ------------------------------------------------------------------
          StatefulShellBranch(
            navigatorKey: GlobalKey<NavigatorState>(debugLabel: 'rcc'),
            routes: [
              GoRoute(
                path: '/rcc',
                name: 'rcc',
                builder: (context, state) => const RCCDesignScreen(),
                routes: [
                  GoRoute(
                    path: 'beam',
                    name: 'beam-design',
                    builder: (context, state) => const BeamDesignScreen(),
                  ),
                  GoRoute(
                    path: 'column',
                    name: 'column-design',
                    builder: (context, state) => const ColumnDesignScreen(),
                  ),
                  GoRoute(
                    path: 'slab',
                    name: 'slab-design',
                    builder: (context, state) => const SlabDesignScreen(),
                  ),
                  GoRoute(
                    path: 'foundation',
                    name: 'foundation-design',
                    builder: (context, state) => const FoundationDesignScreen(),
                  ),
                  GoRoute(
                    path: 'project/:projectId',
                    name: 'rcc-project',
                    builder: (context, state) {
                      final projectId = state.pathParameters['projectId'];
                      return RCCProjectScreen(projectId: projectId);
                    },
                  ),
                ],
              ),
            ],
          ),
          // ------------------------------------------------------------------
          // STEEL DESIGN BRANCH
          // ------------------------------------------------------------------
          StatefulShellBranch(
            navigatorKey: GlobalKey<NavigatorState>(debugLabel: 'steel'),
            routes: [
              GoRoute(
                path: '/steel',
                name: 'steel',
                builder: (context, state) => const SteelDesignScreen(),
                routes: [
                  GoRoute(
                    path: 'connection',
                    name: 'steel-connection',
                    builder: (context, state) => const SteelConnectionScreen(),
                  ),
                  GoRoute(
                    path: 'section',
                    name: 'steel-section',
                    builder: (context, state) => const SteelSectionScreen(),
                  ),
                  GoRoute(
                    path: 'project/:projectId',
                    name: 'steel-project',
                    builder: (context, state) {
                      final projectId = state.pathParameters['projectId'];
                      return SteelProjectScreen(projectId: projectId);
                    },
                  ),
                ],
              ),
            ],
          ),
          // ------------------------------------------------------------------
          // SURVEY BRANCH
          // ------------------------------------------------------------------
          StatefulShellBranch(
            navigatorKey: GlobalKey<NavigatorState>(debugLabel: 'survey'),
            routes: [
              GoRoute(
                path: '/survey',
                name: 'survey',
                builder: (context, state) => const SurveyScreen(),
                routes: [
                  GoRoute(
                    path: 'new',
                    name: 'new-survey',
                    builder: (context, state) => const NewSurveyScreen(),
                  ),
                  GoRoute(
                    path: ':surveyId',
                    name: 'survey-detail',
                    builder: (context, state) {
                      final surveyId = state.pathParameters['surveyId'];
                      return SurveyDetailScreen(surveyId: surveyId);
                    },
                  ),
                ],
              ),
            ],
          ),
          // ------------------------------------------------------------------
          // MANAGEMENT BRANCH
          // ------------------------------------------------------------------
          StatefulShellBranch(
            navigatorKey: GlobalKey<NavigatorState>(debugLabel: 'management'),
            routes: [
              GoRoute(
                path: '/management',
                name: 'management',
                builder: (context, state) => const ManagementScreen(),
                routes: [
                  GoRoute(
                    path: 'projects',
                    name: 'all-projects',
                    builder: (context, state) => const AllProjectsScreen(),
                  ),
                  GoRoute(
                    path: 'project/:projectId',
                    name: 'manage-project',
                    builder: (context, state) {
                      final projectId = state.pathParameters['projectId'];
                      return ManageProjectScreen(projectId: projectId);
                    },
                  ),
                  GoRoute(
                    path: 'team',
                    name: 'team-management',
                    builder: (context, state) => const TeamManagementScreen(),
                  ),
                  GoRoute(
                    path: 'reports',
                    name: 'reports',
                    builder: (context, state) => const ReportsScreen(),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
      // ======================================================================
      // Global Routes (outside shell)
      // ======================================================================
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        name: 'register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/settings',
        name: 'settings',
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: '/analytics',
        name: 'analytics',
        builder: (context, state) => const AnalyticsScreen(),
      ),
      GoRoute(
        path: '/splash',
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
    ],
    errorBuilder: (context, state) => ErrorScreen(error: state.error),
  );

  // =========================================================================
  // Navigation Helpers
  // =========================================================================

  /// Navigate to home tab
  static void goHome(BuildContext context) {
    context.go('/home');
  }

  /// Navigate to RCC design tab
  static void goRCC(BuildContext context) {
    context.go('/rcc');
  }

  /// Navigate to steel design tab
  static void goSteel(BuildContext context) {
    context.go('/steel');
  }

  /// Navigate to survey tab
  static void goSurvey(BuildContext context) {
    context.go('/survey');
  }

  /// Navigate to management tab
  static void goManagement(BuildContext context) {
    context.go('/management');
  }

  /// Navigate to beam design
  static void goBeamDesign(BuildContext context) {
    context.go('/rcc/beam');
  }

  /// Navigate to column design
  static void goColumnDesign(BuildContext context) {
    context.go('/rcc/column');
  }

  /// Navigate to slab design
  static void goSlabDesign(BuildContext context) {
    context.go('/rcc/slab');
  }

  /// Navigate to foundation design
  static void goFoundationDesign(BuildContext context) {
    context.go('/rcc/foundation');
  }

  /// Navigate to specific RCC project
  static void goRCCProject(BuildContext context, String projectId) {
    context.go('/rcc/project/$projectId');
  }

  /// Navigate to specific survey
  static void goSurveyDetail(BuildContext context, String surveyId) {
    context.go('/survey/$surveyId');
  }

  /// Navigate to settings
  static void goSettings(BuildContext context) {
    context.go('/settings');
  }

  /// Navigate to analytics
  static void goAnalytics(BuildContext context) {
    context.go('/analytics');
  }

  /// Navigate to login
  static void goLogin(BuildContext context) {
    context.go('/login');
  }

  /// Push a route onto the stack
  static void push(BuildContext context, String location) {
    context.push(location);
  }

  /// Replace current route
  static void replace(BuildContext context, String location) {
    context.pushReplacement(location);
  }

  /// Pop to root
  static void popToRoot(BuildContext context) {
    context.go('/home');
  }

  /// Pop current route
  static void pop(BuildContext context) {
    context.pop();
  }
}

// ============================================================================
// Main Navigation Shell Widget
// ============================================================================

class MainNavigationShell extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const MainNavigationShell({
    super.key,
    required this.navigationShell,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (index) {
          navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          );
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.grid_on_outlined),
            selectedIcon: Icon(Icons.grid_on),
            label: 'RCC',
          ),
          NavigationDestination(
            icon: Icon(Icons.precision_manufacturing_outlined),
            selectedIcon: Icon(Icons.precision_manufacturing),
            label: 'Steel',
          ),
          NavigationDestination(
            icon: Icon(Icons.terrain_outlined),
            selectedIcon: Icon(Icons.terrain),
            label: 'Survey',
          ),
          NavigationDestination(
            icon: Icon(Icons.folder_outlined),
            selectedIcon: Icon(Icons.folder),
            label: 'Manage',
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// Placeholder Screens (Replace with actual implementations)
// ============================================================================

// Home screens
class AssistantScreen extends StatelessWidget {
  const AssistantScreen({super.key});
  @override Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Smart Assistant')));
}

// RCC Design screens
class RCCDesignScreen extends StatelessWidget {
  const RCCDesignScreen({super.key});
  @override Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('RCC Design')));
}

class BeamDesignScreen extends StatelessWidget {
  const BeamDesignScreen({super.key});
  @override Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Beam Design')));
}

class ColumnDesignScreen extends StatelessWidget {
  const ColumnDesignScreen({super.key});
  @override Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Column Design')));
}

class SlabDesignScreen extends StatelessWidget {
  const SlabDesignScreen({super.key});
  @override Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Slab Design')));
}

class FoundationDesignScreen extends StatelessWidget {
  const FoundationDesignScreen({super.key});
  @override Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Foundation Design')));
}

class RCCProjectScreen extends StatelessWidget {
  final String? projectId;
  const RCCProjectScreen({super.key, this.projectId});
  @override Widget build(BuildContext context) => Scaffold(body: Center(child: Text('RCC Project: $projectId')));
}

// Steel Design screens
class SteelDesignScreen extends StatelessWidget {
  const SteelDesignScreen({super.key});
  @override Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Steel Design')));
}

class SteelConnectionScreen extends StatelessWidget {
  const SteelConnectionScreen({super.key});
  @override Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Steel Connection')));
}

class SteelSectionScreen extends StatelessWidget {
  const SteelSectionScreen({super.key});
  @override Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Steel Section')));
}

class SteelProjectScreen extends StatelessWidget {
  final String? projectId;
  const SteelProjectScreen({super.key, this.projectId});
  @override Widget build(BuildContext context) => Scaffold(body: Center(child: Text('Steel Project: $projectId')));
}

// Survey screens
class SurveyScreen extends StatelessWidget {
  const SurveyScreen({super.key});
  @override Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Survey')));
}

class NewSurveyScreen extends StatelessWidget {
  const NewSurveyScreen({super.key});
  @override Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('New Survey')));
}

class SurveyDetailScreen extends StatelessWidget {
  final String? surveyId;
  const SurveyDetailScreen({super.key, this.surveyId});
  @override Widget build(BuildContext context) => Scaffold(body: Center(child: Text('Survey: $surveyId')));
}

// Management screens
class ManagementScreen extends StatelessWidget {
  const ManagementScreen({super.key});
  @override Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Management')));
}

class AllProjectsScreen extends StatelessWidget {
  const AllProjectsScreen({super.key});
  @override Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('All Projects')));
}

class ManageProjectScreen extends StatelessWidget {
  final String? projectId;
  const ManageProjectScreen({super.key, this.projectId});
  @override Widget build(BuildContext context) => Scaffold(body: Center(child: Text('Manage Project: $projectId')));
}

class TeamManagementScreen extends StatelessWidget {
  const TeamManagementScreen({super.key});
  @override Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Team Management')));
}

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});
  @override Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Reports')));
}

// Auth screens
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
  @override Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Login')));
}

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});
  @override Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Register')));
}

// Settings screen
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});
  @override Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Settings')));
}

// Analytics screen
class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});
  @override Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Analytics')));
}

// Splash screen
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});
  @override Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Splash')));
}

// Error screen
class ErrorScreen extends StatelessWidget {
  final Object? error;
  const ErrorScreen({super.key, this.error});
  @override Widget build(BuildContext context) => Scaffold(
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 64, color: Colors.red),
          const SizedBox(height: 16),
          Text('Page Not Found', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 8),
          Text('$error', textAlign: TextAlign.center),
        ],
      ),
    ),
  );
}
