import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:parcial_1/models/game.dart';
import 'package:parcial_1/models/local_user.dart';
import 'package:parcial_1/presentation/providers/app_localconfig_provider.dart';
import 'package:parcial_1/presentation/providers/app_user_provider.dart';
import 'package:parcial_1/presentation/utils/base_screen_state.dart';
import 'package:parcial_1/presentation/viewmodels/providers.dart';
import 'package:parcial_1/presentation/widgets/drawer_menu.dart';
import 'package:parcial_1/presentation/widgets/error_dialog.dart';


class HomeScr extends ConsumerStatefulWidget {
  const HomeScr({
    // ignore: unused_element_parameter
    super.key,
  });

  @override
  ConsumerState<HomeScr> createState() => _HomeViewState();
}

class _HomeViewState extends ConsumerState<HomeScr> {

  int actualPage = 1;
  int gameCount = 0;

  @override
  void initState() {
    super.initState();

    // Fetch games after the first frame is rendered
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(homeViewModelProvider.notifier).fetchGames();
    });
  }

  @override
  Widget build(BuildContext context) {

    final localUser = ref.watch(appUserProvider);
    final state = ref.watch(homeViewModelProvider);
    final gamesPerPage = ref.watch(appConfigProvider).listPaging;
    final pagesCount = (state.games.length / gamesPerPage).ceil();
    
    final colorScheme = Theme.of(context).colorScheme;
    Color accentColor = colorScheme.primaryContainer;

    final ownedGames = (localUser.games == null) ? 0 : localUser.games!.length;

    return Scaffold(
      appBar: AppBar(
        title: Text('Juegos'),
        actions: [
          Text('$ownedGames / ${state.games.length} juegos'),
          const SizedBox(width: 30),
        ],
      ),
      body: state.screenState.when(
        idle: () {
          return (state.games.isEmpty)
          ? const Center(
            child: Column(
              children: [
                SizedBox(height: 30),
                Text('No hay juegos para mostrar'),
                SizedBox(height: 10),
              ],
            ),
          )
          : _HomeList(
            localUser: localUser,
            games: state.games,
            onGameTap: (game) => _onGameTap(context, game),
            onRefresh: _onRefresh,
            highlightColor: accentColor,
            gamesPerPage: gamesPerPage,
            actualPage: actualPage,
          );
        },
        loading: () => const Center(
          child: Column(
            children: [
              SizedBox(height: 30),
              CircularProgressIndicator(),
              SizedBox(height: 10),
              Text('Cargando juegos...'),
              SizedBox(height: 10),
            ],
          ),
        ),
        error: () => Center(
          child: Text('Error: ${state.error ?? 'Unknown'}'),
        ),
      ),
      persistentFooterAlignment: AlignmentDirectional.center,
      persistentFooterButtons: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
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
          ],
        ),
      ],
      drawer: DrawerMenu(),
    );

  }

  Future<void> _onRefresh() async {
    await ref.read(homeViewModelProvider.notifier).refresh();
  }

  Future<void> _onGameTap(BuildContext context, Game game) async {
    if(game.id != null) {
      context.push('/detail/${game.id}');
    }
    else {
      showErrorDialog(context, 'Error', 'El juego seleccionado no tiene un número identificador.');
    }
  } 

}

class _HomeList extends StatelessWidget {
  const _HomeList({
    required this.localUser,
    required this.games,
    required this.onRefresh,
    required this.onGameTap,
    required this.highlightColor,
    required this.gamesPerPage,
    required this.actualPage,
  });

  final LocalUser localUser;
  final List<Game> games;
  final Future<void> Function() onRefresh;
  final Future<void> Function(Game) onGameTap;
  final Color highlightColor;
  final int gamesPerPage;
  final int actualPage;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView.builder(
        itemCount: (games.length - (actualPage - 1) * gamesPerPage).clamp(0, gamesPerPage).toInt(),
        itemBuilder: (context, index) {
          final startListIndex = (actualPage - 1) * gamesPerPage;
          return _HomeItem(
            localUser: localUser,
            game: games[startListIndex + index],
            onGameTap: onGameTap,
            accentColor: highlightColor,
          );
        }
      ),
    );
  }

}

class _HomeItem extends StatelessWidget {
  const _HomeItem({
    // ignore: unused_element_parameter
    super.key,
    required this.localUser,
    required this.game,
    required this.onGameTap,
    required this.accentColor,
  });

  final LocalUser localUser;
  final Game game;
  final Future<void> Function(Game) onGameTap;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {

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
      onTap: () => onGameTap(game),
    );
  }
}