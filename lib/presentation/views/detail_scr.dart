import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:parcial_1/core/database/database_helper.dart';
import 'package:parcial_1/models/game.dart';
//import 'package:parcial_1/models/local_user.dart';
import 'package:parcial_1/models/user_game.dart';
import 'package:parcial_1/presentation/providers/app_user_provider.dart';
//import 'package:parcial_1/presentation/widgets/drawer_menu.dart';
import 'package:parcial_1/presentation/widgets/game_details.dart';
import 'package:parcial_1/presentation/widgets/snack_bar.dart';
import 'package:parcial_1/presentation/widgets/user_game_details.dart';

class DetailScr extends ConsumerStatefulWidget {
  const DetailScr({super.key, required this.gameId});

  final String gameId;

  @override
  ConsumerState<DetailScr> createState() => _DetailScrState();
}

class _DetailScrState extends ConsumerState<DetailScr> {

  final dbHelper = DatabaseHelper();
  
  Game? game;
  String displayedName = 'Cargando...';

  @override
  void initState() {
    super.initState();
    loadGame();
  }

  Future<void> loadGame() async {
    //final loadedGame = await Game.loadGameById(widget.gameId);
    final loadedGame = await dbHelper.getGameById(int.parse(widget.gameId));

    setState(() {
      game = loadedGame;
      if(game != null) {
        displayedName = game!.name;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    
    final localUser = ref.watch(appUserProvider);
    //final userGame = user.games!.firstWhere((element) => element.gameId == game?.id);
    //final userGame = user.getUserGameByGameId(game!.id);
    
    return Scaffold(
      appBar: AppBar(
        title: Text(displayedName),
      ),

      body: (game != null)
        ? _DetailView(game: game!, userGame: localUser.getUserGameByGameId(game!.id!))
        //: const Text('Cargando...'),
        : const CircularProgressIndicator(),

      floatingActionButton: (game != null)
        ? FloatingActionButton(
          child: localUser.hasGame(game!.id!)
            ? const Icon(Icons.mode)
            : const Icon(Icons.add),
          onPressed: () async {
            //context.push('/add/${game!.id}');
            if(localUser.hasGame(game!.id!))
            {
              context.push('/edit/${game!.id!}');
            }
            else
            {
              if(localUser.user == null) {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text('Error'),
                    content: const Text('Se ha presentado un error en la base de datos (userid).\nContacte a soporte'),
                    actions: <Widget>[
                      FilledButton(
                        onPressed: () { 
                          context.pop();
                        },
                        child: const Text('Aceptar'),
                      ),
                    ],
                  ),
                );
                return;
              }
              showSnackBar(context, 'Juego agregado y guardado!', 3000);
              UserGame userGame = UserGame(
                userId: localUser.user!.uid,
                gameId: game!.id!,
                completed: false,
                achievements: false,
                favorite: false,
                liked: false,
                disliked: false
              );
              //int key = await ref.read(appUserProvider.notifier).addGame(userGame);
              ref.read(appUserProvider.notifier).addGame(userGame);
              if(!context.mounted) return;
              context.push('/edit/${userGame.gameId}');
            }
          },
        )
        : null,

      //drawer: DrawerMenu(),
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

    //final textStyle = Theme.of(context).textTheme;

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
        GameDetails(game: game),
        ?(userGame != null)
        ? Wrap(
          children: [
            Divider(),
            UserGameDetails(userGame: userGame!),
            //Divider(),
          ],
        ) : null,
      ]
    );
  }
}