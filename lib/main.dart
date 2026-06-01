import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:parcial_1/core/router/app_router.dart';
import 'package:parcial_1/presentation/providers/app_theme_provider.dart';

void main() {
  runApp(ProviderScope(child: MainApp()));
}

class MainApp extends ConsumerWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final appTheme = ref.watch(appThemeProvider);

    return MaterialApp.router(
      routerConfig: appRouter,
      theme: appTheme.getThemeData(),
    );
  }
}
