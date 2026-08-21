import 'package:provider/provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'theme/app_theme.dart';
import 'state/app_state.dart';
import 'screens/splash_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/main_shell_screen.dart';
import 'screens/checkout_flow_screen.dart';
import 'screens/order_tracking_screen.dart';
import 'screens/search_screen.dart';
import 'screens/notifications_screen.dart';
import 'screens/my_orders_screen.dart';
import 'screens/help_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/product_details_screen.dart';

void main() {
  runApp(const FreshGroceryApp());
}

class FreshGroceryApp extends StatefulWidget {
  const FreshGroceryApp({super.key});

  @override
  State<FreshGroceryApp> createState() => _FreshGroceryAppState();
}

class _FreshGroceryAppState extends State<FreshGroceryApp> {
  final AppState _appState = AppState();

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: _appState,
      child: AnimatedBuilder(
        animation: _appState,
        builder: (context, child) {
          return MaterialApp(
            title: 'خيارات الطبيعة - متجر خضروات وفواكه',
            debugShowCheckedModeBanner: false,

            // RTL & Arabic Support
            locale: const Locale('ar', 'SA'),
            supportedLocales: const [Locale('ar', 'SA')],
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],

            // Theme Configuration
            theme: ThemeData(
              useMaterial3: true,
              primaryColor: AppColors.primary,
              scaffoldBackgroundColor: AppColors.background,
              colorScheme: ColorScheme.fromSeed(
                seedColor: AppColors.primary,
                primary: AppColors.primary,
                secondary: AppColors.accent,
              ),
              fontFamily: 'Roboto', // Default clean font
            ),

            // Remove stretchy scroll
            scrollBehavior: const MaterialScrollBehavior().copyWith(
              physics: const ClampingScrollPhysics(),
            ),

            // Navigation Routes & Auth Guard
            initialRoute: '/splash',
            routes: {
              '/splash': (context) => const SplashScreen(),
              '/onboarding': (context) => const OnboardingScreen(),
              '/login': (context) => const LoginScreen(),
              '/register': (context) => const RegisterScreen(),
              '/main': (context) => const AuthGuard(child: MainShellScreen()),
              '/checkout': (context) =>
                  const AuthGuard(child: CheckoutFlowScreen()),
              '/order_tracking': (context) =>
                  const AuthGuard(child: OrderTrackingScreen()),
              '/search': (context) => AuthGuard(
                child: SearchScreen(
                  onSelectProduct: (p) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProductDetailsScreen(product: p),
                      ),
                    );
                  },
                ),
              ),
              '/notifications': (context) =>
                  const AuthGuard(child: NotificationsScreen()),
              '/orders': (context) => const AuthGuard(child: MyOrdersScreen()),
              '/help': (context) => const AuthGuard(child: HelpScreen()),
              '/settings': (context) =>
                  const AuthGuard(child: SettingsScreen()),
            },
          );
        },
      ),
    );
  }
}

/// Frontend Authentication Guard Widget
class AuthGuard extends StatelessWidget {
  final Widget child;

  const AuthGuard({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    if (!appState.isLoggedIn) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
      });
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        ),
      );
    }
    return child;
  }
}
