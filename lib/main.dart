import 'package:flutter/material.dart';
import 'core/constants/app_colors.dart';
import 'core/di/app_scope.dart';
import 'views/auth/login_screen.dart';
import 'views/main_navigation_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final dependencies = AppDependencies();
  await dependencies.authViewModel.initSession();

  runApp(MetroCapstoneApp(dependencies: dependencies));
}

class MetroCapstoneApp extends StatelessWidget {
  final AppDependencies dependencies;

  const MetroCapstoneApp({
    super.key,
    required this.dependencies,
  });

  @override
  Widget build(BuildContext context) {
    return AppScope(
      dependencies: dependencies,
      child: MaterialApp(
        title: 'Metro Institute Capstone',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: AppColors.primary,
            primary: AppColors.primary,
            secondary: AppColors.secondary,
            surface: AppColors.surface,
          ),
          scaffoldBackgroundColor: AppColors.background,
          appBarTheme: const AppBarTheme(
            elevation: 0,
            backgroundColor: Colors.white,
            foregroundColor: AppColors.textPrimary,
            centerTitle: false,
          ),
        ),
        home: dependencies.authViewModel.isLoggedIn
            ? const MainNavigationScreen()
            : const LoginScreen(),
      ),
    );
  }
}
