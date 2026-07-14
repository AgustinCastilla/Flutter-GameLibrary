import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
//import 'package:parcial_1/core/database/database_helper.dart';
import 'package:parcial_1/models/game.dart';
//import 'package:parcial_1/models/local_user.dart';
import 'package:parcial_1/models/user_game.dart';
import 'package:parcial_1/presentation/providers/app_user_provider.dart';
import 'package:parcial_1/presentation/utils/base_screen_state.dart';
import 'package:parcial_1/presentation/viewmodels/providers.dart';
import 'package:parcial_1/presentation/widgets/error_dialog.dart';
//import 'package:parcial_1/presentation/widgets/drawer_menu.dart';
import 'package:parcial_1/presentation/widgets/snack_bar.dart';
import 'package:parcial_1/presentation/widgets/user_game_details.dart';

class DetailScr extends ConsumerStatefulWidget {
  const DetailScr({super.key, required this.gameId});

  final int gameId;

  @override
  ConsumerState<DetailScr> createState() => _DetailScrState();
}

class _DetailScrState extends ConsumerState<DetailScr> {

  @override
  void initState() {
    super.initState();

    // Fetch the game details after the first frame is rendered
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(gameDetailsViewModelProvider.notifier).fetchGame(widget.gameId);
    });
  }

  @override
  Widget build(BuildContext context) {
    
    final state = ref.watch(gameDetailsViewModelProvider);
    final localUser = ref.watch(appUserProvider);

    
    
    return Scaffold(
      appBar: AppBar(
        title: Text((state.game == null) ? 'Cargando...' : state.game!.name),
      ),

      body: state.screenState.when(
        idle: () {
          return (state.game == null)
          ? const Center(
            child: Column(
              children: [
                SizedBox(height: 30),
                Text('Juego no encontrado.'),
                SizedBox(height: 10),
              ],
            ),
          ) 
          : _DetailView(game: state.game!, userGame: localUser.getUserGameByGameId(state.game!.id!));
        },
        loading: () => const Center(
          child: Column(
            children: [
              SizedBox(height: 30),
              CircularProgressIndicator(),
              SizedBox(height: 10),
              Text('Cargando juego...'),
              SizedBox(height: 10),
            ],
          ),
        ),
        error: () => Center(
          child: Text('Error: ${state.error ?? 'Unknown'}'),
        ),
      ),
      floatingActionButton: (state.game != null)
        ? FloatingActionButton(
          child: localUser.hasGame(state.game!.id!)
            ? const Icon(Icons.mode)
            : const Icon(Icons.add),
          onPressed: () async {
            if(localUser.hasGame(state.game!.id!))
            {
              context.push('/edit/${state.game!.id!}');
            }
            else
            {
              if(localUser.user == null) {
                showErrorDialog(context, 'Error', 'Hay un error con la cuenta del usuario.\nReinicie la aplicación');
                return;
              }
              showSnackBar(context, 'Juego agregado y guardado!', 3000);
              UserGame userGame = UserGame(
                userId: localUser.user!.uid,
                gameId: state.game!.id!,
                completed: false,
                achievements: false,
                favorite: false,
                liked: false,
                disliked: false
              );
              ref.read(appUserProvider.notifier).addGame(userGame);
              if(!context.mounted) return;
              context.push('/edit/${userGame.gameId}');
            }
          },
        )
        : null,
    );
  }
}

class _DetailView extends StatelessWidget {
  const _DetailView({
    // ignore: unused_element_parameter
    super.key,
    required this.game,
    required this.userGame
  });

  final Game game;
  final UserGame? userGame;

  @override
  Widget build(BuildContext context) {

    return Wrap(
      children: [
        Image(
          width: double.infinity,
          fit: BoxFit.cover,
          image: (game.bannerUrl != null)
            ? NetworkImage(game.bannerUrl!)
            : NetworkImage('https://steamdb.info/static/img/applogo.svg'),
          frameBuilder: (context, child, frame, sync) { 
            if (frame == null) { 
              return SizedBox(
                width: double.infinity,
                height: 120,
                child: Center(
                  child: const SizedBox(
                    width: 30,
                    height: 30,
                    child:  CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
              );
            }
            return child;
          }
        ),
        _GameDetails(game: game),
        ?(userGame != null)
        ? Wrap(
          children: [
            Divider(),
            UserGameDetails(userGame: userGame!),
          ],
        ) : null,
      ]
    );
  }
}

class _GameDetails extends StatelessWidget {
  const _GameDetails({
    // ignore: unused_element_parameter
    super.key,
    required this.game
  });

  final Game game;


  @override
  Widget build(BuildContext context) {

    final textStyle = Theme.of(context).textTheme;

    Color colorWindows = Colors.redAccent;
    Color colorLinux = Colors.redAccent;
    Color colorMacOS = Colors.redAccent;
    String idiomas = '';

    if(game.windowsSupport) colorWindows = Colors.greenAccent;
    if(game.linuxSupport) colorLinux = Colors.greenAccent;
    if(game.macOSSupport) colorMacOS = Colors.greenAccent;
    if(game.englishSupport) idiomas = '$idiomas🇺🇸';
    if(game.frenchSupport) idiomas = '$idiomas  🇫🇷';
    if(game.germanSupport) idiomas = '$idiomas  🇩🇪';
    if(game.spanishSupport) idiomas = '$idiomas  🇮🇹';
    if(game.italianSupport) idiomas = '$idiomas  🇪🇸';

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(game.name, style: textStyle.headlineLarge),
          const SizedBox(height: 20),
          Text(game.description, style: textStyle.bodyLarge),
          const SizedBox(height: 20),
          Text('Género: ${game.formatGenre(game.genre.name)}', style: textStyle.titleLarge),
          const SizedBox(height: 12),
          Text('Desarrolladora: ${game.formatGenre(game.developer)}', style: textStyle.titleLarge),
          const SizedBox(height: 12),
          Text('Publisher: ${game.formatGenre(game.publisher)}', style: textStyle.titleLarge),
          const SizedBox(height: 12),
          Row(
            children: [
              Text('Plataformas: ', style: textStyle.titleLarge),
              const SizedBox(width: 12),
              FaIcon(FontAwesomeIcons.windows, color: colorWindows, size: 27),
              const SizedBox(width: 12),
              FaIcon(FontAwesomeIcons.linux, color: colorLinux, size: 27),
              const SizedBox(width: 12),
              FaIcon(FontAwesomeIcons.apple, color: colorMacOS, size: 27),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Text('Idiomas: ', style: textStyle.titleLarge),
              const SizedBox(width: 8),
              Text(idiomas, style: textStyle.titleLarge),
            ],
          ),
          const SizedBox(height: 12),
          Text('metaCritic: ${game.metaCritic}/100', style: textStyle.titleLarge),
          const SizedBox(height: 12),
          Text('Fecha de publicación: ${game.release.day}/${game.release.month}/${game.release.year}', style: textStyle.titleLarge),
        ],
      ),
    );
  }
}