import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:parcial_1/core/api_services/news_api_service.dart';
import 'package:parcial_1/core/router/app_router.dart';
import 'package:parcial_1/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:parcial_1/presentation/providers/app_localconfig_provider.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  NewsApiService.instance.initialize(
    apiKey: "INSERT NEWSAPI KEY HERE",
  );

  runApp(ProviderScope(child: MainApp()));
}

class MainApp extends ConsumerWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final appConfig = ref.watch(appConfigProvider);
    ref.watch(appConfigProvider.notifier).loadConfig();

    return MaterialApp.router(
      routerConfig: appRouter,
      theme: appConfig.getThemeData(),
    );
  }
}
