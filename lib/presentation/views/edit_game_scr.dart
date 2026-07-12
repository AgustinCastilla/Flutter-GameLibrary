import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:parcial_1/presentation/providers/app_user_provider.dart';
import 'package:parcial_1/presentation/widgets/snack_bar.dart';

class EditGameScr extends ConsumerStatefulWidget {
  const EditGameScr({super.key, required this.gameId});

  final int gameId;

  @override
  ConsumerState<EditGameScr> createState() => _EditGameScrState();
}

class _EditGameScrState extends ConsumerState<EditGameScr> {

  bool completed = false;
  bool achievements = false;
  List<bool> liked = [false, false];
  List<bool> favorite = [false];
  bool toBeApplied = false;
  
  @override
  void initState() {
    super.initState();

    //final userGame = ref.read(appUserProvider).getUserGameByIndex(widget.userGameIndex);
    final userGame = ref.read(appUserProvider).getUserGameByGameId(widget.gameId);
    if (userGame != null) {
      completed = userGame.completed;
      achievements = userGame.achievements;
      liked = [userGame.disliked, userGame.liked];
      favorite = [userGame.favorite];
    }
  }

  @override
  Widget build(BuildContext context) {

    //final userGame = ref.read(appUserProvider).getUserGameByIndex(widget.userGameIndex);
    final userGame = ref.read(appUserProvider).getUserGameByGameId(widget.gameId);
    //final textStyle = Theme.of(context).textTheme;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        
        if(!toBeApplied) {
          context.pop();
          //context.pop();
          return;
        }
                      
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text('Retroceder'),
            content: const Text('¿Desea volver a la pantalla informativa del juego?\nLos cambios se perderan si no los aplica!'),
            actions: <Widget>[
              FilledButton(
                onPressed: () { 
                  //showSnackBar(context, 'Cambios descartados!', 3000);
                  context.pop();
                  context.pop();
                },
                child: const Text('Salir'),
              ),
              OutlinedButton(
                onPressed: () { 
                  context.pop();
                },
                child: const Text('Cancelar'),
              ),
            ],
          ),
        );
        
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Editar juego'),
        ),
        body: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            children: [
              SwitchListTile(
                title: const Text('Juego completado'),
                //subtitle: const Text('Receive real-time alerts'), // Optional secondary text
                value: completed,
                onChanged: (bool value) {
                  setState(() {
                    completed = value;
                    toBeApplied = true;
                  });
                },
              ),
              SwitchListTile(
                title: const Text('Todos los logros'),
                //subtitle: const Text('Receive real-time alerts'), // Optional secondary text
                value: achievements,
                onChanged: (bool value) {
                  setState(() {
                    achievements = value;
                    toBeApplied = true;
                  });
                },
              ),
              ListTile(
                title: const Text('Me gusta'),
                trailing: IntrinsicWidth(
                  child: ToggleButtons(
                    isSelected: liked,
                    borderRadius: const BorderRadius.all(Radius.circular(10)),
                    children: const [
                      Icon(Icons.thumb_down),
                      Icon(Icons.thumb_up),
                    ],
                    onPressed: (int index) {
                      setState(() {
                        toBeApplied = true;
                        for (int buttonIndex = 0; buttonIndex < liked.length; buttonIndex++) {
                          if (buttonIndex == index) {
                            liked[buttonIndex] = !liked[buttonIndex];
                          } else {
                            liked[buttonIndex] = false;
                          }
                        }
                      });
                    },
                  )
                ),
              ),
              ListTile(
                title: const Text('Favorito'),
                trailing: ToggleButtons(
                  isSelected: favorite,
                    borderRadius: const BorderRadius.all(Radius.circular(10)),
                    children: [const Icon(Icons.favorite)],
                    onPressed: (int index) {
                      setState(() {
                        toBeApplied = true;
                        favorite[index] = !favorite[index];
                      });
                    },
                ),
              ),
              SizedBox(height: 50),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(width: 15),
                  OutlinedButton(
                    onPressed: () {
                      if(userGame != null) {
                        showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            title: const Text('Eliminar'),
                            content: const Text('¿Desea eliminar el juego agregado?\nEste cambio no se puede deshacer!'),
                            actions: <Widget>[
                              FilledButton(
                                onPressed: () { 
                                  ref.read(appUserProvider.notifier).removeGame(userGame.gameId);
                                  showSnackBar(context, 'Juego eliminado!', 3000);
                                  context.pop();
                                  context.pop();
                                },
                                child: const Text('Eliminar'),
                              ),
                              OutlinedButton(
                                onPressed: () { 
                                  context.pop();
                                },
                                child: const Text('Cancelar'),
                              ),
                            ],
                          ),
                        );
                      }
                    },
                    child: const Text('Eliminar'),
                  ),
                  Spacer(),
                  OutlinedButton(
                    onPressed: () {
                      context.pop();
                    },
                    child: const Text('Cancelar'),
                  ),
                  Spacer(),
                  FilledButton(
                    onPressed: (toBeApplied == true) ? () {
                      if(userGame != null) {
                        userGame.completed = completed;
                        userGame.achievements = achievements;
                        userGame.disliked = liked[0];
                        userGame.liked = liked[1];
                        userGame.favorite = favorite[0];
                        ref.read(appUserProvider.notifier).updateGame(userGame);
                        setState(() {
                          toBeApplied = false;
                        });
                        showSnackBar(context, 'Cambios aplicados!', 3000);
                      }
                    } : null,
                    child: const Text('Aplicar'),
                  ),
                  SizedBox(width: 15),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}