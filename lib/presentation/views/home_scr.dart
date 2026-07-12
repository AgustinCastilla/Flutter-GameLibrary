import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:parcial_1/core/database/database_helper.dart';
//import 'package:parcial_1/core/theme/app_theme.dart';
import 'package:parcial_1/models/game.dart';
import 'package:parcial_1/models/local_user.dart';
import 'package:parcial_1/presentation/providers/app_localconfig_provider.dart';
//import 'package:parcial_1/presentation/providers/app_theme_provider.dart';
import 'package:parcial_1/presentation/providers/app_user_provider.dart';
import 'package:parcial_1/presentation/widgets/drawer_menu.dart';


class HomeScr extends ConsumerStatefulWidget {
  const HomeScr({
    // ignore: unused_element_parameter
    super.key,
  });

  @override
  ConsumerState<HomeScr> createState() => _HomeViewState();
}

class _HomeViewState extends ConsumerState<HomeScr> {

  final dbHelper = DatabaseHelper();

  List<Game> games = [];
  int pagesCount = 1;
  int actualPage = 1;

  int gameCount = 0;

  //int startListIndex = 0;

  @override
  void initState() {
    super.initState();
    loadGames();
  }

  Future<void> loadGames() async {
    final loadedGames = await dbHelper.getAllGames();
    gameCount = await DatabaseHelper().getGamesCount();

    setState(() {
      games = loadedGames;
    });
  }

  @override
  Widget build(BuildContext context) {

    final localUser = ref.watch(appUserProvider);
    final localConfig = ref.watch(appConfigProvider);
    final gamesPerPage = localConfig.listPaging;
      pagesCount = (gameCount / gamesPerPage).ceil();
    
    final colorScheme = Theme.of(context).colorScheme;
    Color accentColor = colorScheme.primaryContainer;

    return Scaffold(
      appBar: AppBar(
        title: Text('Juegos'),
      ),
      body: ListView.builder(
        //itemCount: games.length,
        itemCount: (games.length - (actualPage - 1) * gamesPerPage).clamp(0, gamesPerPage).toInt(),
        itemBuilder: (context, index) {
          final startListIndex = (actualPage - 1) * gamesPerPage;
          return _HomeItem(
            game: games[startListIndex + index],
            localUser: localUser,
            accentColor: accentColor,
          );
        }
      ),
      persistentFooterAlignment: AlignmentDirectional.center,
      persistentFooterButtons: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //const SizedBox(height: 50),
            //Spacer(),
            IconButton(
              onPressed: (actualPage <= 1) ? null : () {
                setState (() {
                  actualPage --;
                });
            },
            icon: Icon(Icons.arrow_back_ios_new)),
            Text('Mostrando página $actualPage de $pagesCount'),
            IconButton(
              onPressed: (actualPage >= pagesCount) ? null : () {
                setState (() {
                  actualPage ++;
                });
            }, 
            icon: Icon(Icons.arrow_forward_ios)),
            //Spacer(),
          ],
        ),
      ],
      drawer: DrawerMenu(),
    );

  }
}

class _HomeItem extends StatelessWidget {
  const _HomeItem({
    // ignore: unused_element_parameter
    super.key,
    required this.game,
    //required this.userGames,
    required this.localUser,
    required this.accentColor,
  });

  final Game game;
  final LocalUser localUser;
  //final List<UserGame> userGames;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {

    //final textStyle = Theme.of(context).textTheme;

    if(game.id == null) return Text('Error in game.id of game: ${game.name}');

    return GestureDetector(
      child: Card(
        child: ListTile(
          leading: (game.iconUrl != null)
            ? ClipRRect(
              child: Image.network(
                game.iconUrl!,
                frameBuilder: (context, child, frame, sync) { 
                  if (frame == null) { 
                      return const SizedBox(
                        width: 30,
                        height: 30,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      );
                  }
                  return child;
                }
              ),
            )
            : const Icon(Icons.gamepad),
          title: Text(game.name),
          subtitle: Text(game.formatGenre(game.genre.name)),
          trailing: Wrap(
            spacing: 12,
            children: <Widget>[
              //?(userGames.any((userGame) => (userGame.gameId == game.id && userGame.favorite)))
              ? (localUser.hasGameFavorite(game.id!))
                ? const Icon(Icons.star)
                : null,
              const Icon(Icons.arrow_forward_ios),
            ],
          ),
          tileColor: (localUser.hasGame(game.id!))
          ? accentColor
          : null,
        ),
      ),
      onTap: () {
        context.push('/detail/${game.id}');
      },
    );
  }
}