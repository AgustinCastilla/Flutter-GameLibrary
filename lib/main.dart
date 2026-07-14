import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:parcial_1/core/api_services/games_api_service.dart';
import 'package:parcial_1/core/api_services/news_api_service.dart';
import 'package:parcial_1/core/router/app_router.dart';
import 'package:parcial_1/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:parcial_1/presentation/providers/app_localconfig_provider.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  GamesApiService.instance.database;

  await Firebase.initializeApp(
    name: 'parcial_1-DDM',
    options: DefaultFirebaseOptions.currentPlatform,
  );

  NewsApiService.instance.initialize(
    apiKey: "INSERT API KEY HERE",
  );

  runApp(ProviderScope(child: MainApp()));
}

class MainApp extends ConsumerWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final appConfig = ref.watch(appConfigProvider);

    return MaterialApp.router(
      routerConfig: appRouter,
      theme: appConfig.getThemeData(),
    );
  }
}
