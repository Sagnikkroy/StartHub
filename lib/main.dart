import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:start_hub/core/config/firebase_config.dart';
import 'package:start_hub/core/theme/app_theme.dart';
import 'package:start_hub/router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Firebase
  await FirebaseConfig.initialize();
  
  runApp(const ProviderScope(child: StartHubApp()));
}

class StartHubApp extends ConsumerWidget {
  const StartHubApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'StartHub',
      theme: AppTheme.lightTheme,
      routerConfig: router,
    );
  }
}