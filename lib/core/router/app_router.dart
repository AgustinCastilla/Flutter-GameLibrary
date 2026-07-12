
import 'package:go_router/go_router.dart';
import 'package:parcial_1/presentation/views/edit_game_scr.dart';
import 'package:parcial_1/presentation/views/detail_scr.dart';
import 'package:parcial_1/presentation/views/home_scr.dart';
import 'package:parcial_1/presentation/views/loading_scr.dart';
import 'package:parcial_1/presentation/views/login_scr.dart';
import 'package:parcial_1/presentation/views/news_list_scr.dart';
import 'package:parcial_1/presentation/views/profile_scr.dart';
import 'package:parcial_1/presentation/views/register_scr.dart';
import 'package:parcial_1/presentation/views/settings_scr.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(
      path: '/edit/:id',
      builder: (context, state) {
        final stringId = state.pathParameters['id'];
        final gameId = int.tryParse(stringId ?? '') ?? 0;
        return EditGameScr(gameId: gameId);
      }
    ),
    GoRoute(
      path: '/detail/:id',
      builder: (context, state) => DetailScr(
        gameId: state.pathParameters['id']!,
      )
    ),
    GoRoute(path: '/home', builder: (context, state) => HomeScr()),
    GoRoute(path: '/login', builder: (context, state) => LoginScr()),
    GoRoute(path: '/register', builder: (context, state) => RegisterScr()),
    GoRoute(path: '/news', builder: (context, state) => NewsScr()),
    GoRoute(path: '/profile', builder: (context, state) => const ProfileScr()),
    GoRoute(path: '/settings', builder: (context, state) => const SettingsScr()),
    GoRoute(path: '/loading', builder: (context, state) => const LoadingScr()),
  ],
);