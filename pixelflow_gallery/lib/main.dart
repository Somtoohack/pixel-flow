import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'features/auth/views/login_screen.dart';
import 'features/gallery/views/gallery_screen.dart';
import 'shared/services/appwrite_service.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  AppwriteService.I.init(
    endpoint: const String.fromEnvironment(
      'APPWRITE_ENDPOINT',
      defaultValue: 'http://localhost/v1',
    ),
    projectId: const String.fromEnvironment(
      'APPWRITE_PROJECT_ID',
      defaultValue: 'projectId',
    ),
  );
  runApp(const ProviderScope(child: MyApp()));
}

final _router = GoRouter(
  initialLocation: '/login',
  routes: <RouteBase>[
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/gallery',
      builder: (context, state) => const GalleryScreen(),
    ),
  ],
);

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'PixelFlow Gallery',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      routerConfig: _router,
    );
  }
}
