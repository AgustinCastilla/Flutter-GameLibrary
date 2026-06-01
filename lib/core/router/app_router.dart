
import 'package:go_router/go_router.dart';
import 'package:parcial_1/presentation/screens/edit_game_scr.dart';
import 'package:parcial_1/presentation/screens/detail_scr.dart';
import 'package:parcial_1/presentation/screens/home_scr.dart';
import 'package:parcial_1/presentation/screens/loading_scr.dart';
import 'package:parcial_1/presentation/screens/login_scr.dart';
import 'package:parcial_1/presentation/screens/profile_scr.dart';
import 'package:parcial_1/presentation/screens/settings_scr.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(
      path: '/edit/:id',
      builder: (context, state) {
        final stringId = state.pathParameters['id'];
        final userGameId = int.tryParse(stringId ?? '') ?? 0;
        return EditGameScr(userGameId: userGameId);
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
    GoRoute(path: '/profile', builder: (context, state) => const ProfileScr()),
    GoRoute(path: '/settings', builder: (context, state) => const SettingsScr()),
    GoRoute(path: '/loading', builder: (context, state) => const LoadingScr()),
  ],
);