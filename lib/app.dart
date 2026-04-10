import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'services/auth_service.dart';
import 'utils/app_colors.dart';
import 'views/home_view.dart';
import 'views/login_view.dart';

class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
    required this.startupState,
  });

  final AppStartupState startupState;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'finBrain',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Inter',
        scaffoldBackgroundColor: AppColors.background,
      ),
      home: startupState.whenReady(
        ready: const _AuthGate(),
      ),
    );
  }
}

class _AuthGate extends StatelessWidget {
  const _AuthGate();

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();

    return StreamBuilder<User?>(
      stream: authService.authStateChanges,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const _StartupMessageView(
            title: 'Cargando finBrain',
            message: 'Estamos preparando tu informacion.',
            showLoader: true,
          );
        }

        if (snapshot.hasData) {
          return const HomeView();
        }

        return const LoginView();
      },
    );
  }
}

class AppStartupState {
  const AppStartupState._({
    required this.isReady,
    required this.title,
    required this.message,
  });

  const AppStartupState.ready()
    : this._(
        isReady: true,
        title: '',
        message: '',
      );

  const AppStartupState.unsupportedPlatform()
    : this._(
        isReady: false,
        title: 'Plataforma no configurada',
        message:
            'Este proyecto tiene Firebase configurado para Android, iOS y Web. '
            'Si deseas usar escritorio, necesitas generar firebase_options para esa plataforma.',
      );

  const AppStartupState.failure(String error)
    : this._(
        isReady: false,
        title: 'No se pudo iniciar la app',
        message:
            'Ocurrio un problema al inicializar Firebase.\n\n$error',
      );

  final bool isReady;
  final String title;
  final String message;

  Widget whenReady({required Widget ready}) {
    if (isReady) {
      return ready;
    }

    return _StartupMessageView(
      title: title,
      message: message,
    );
  }
}

class _StartupMessageView extends StatelessWidget {
  const _StartupMessageView({
    required this.title,
    required this.message,
    this.showLoader = false,
  });

  final String title;
  final String message;
  final bool showLoader;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: AppColors.pageGradient,
        ),
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 480),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (showLoader) ...[
                      const CircularProgressIndicator(
                        color: AppColors.primary,
                      ),
                      const SizedBox(height: 20),
                    ] else ...[
                      const Icon(
                        Icons.info_outline_rounded,
                        size: 52,
                        color: AppColors.primary,
                      ),
                      const SizedBox(height: 20),
                    ],
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      message,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 15,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
