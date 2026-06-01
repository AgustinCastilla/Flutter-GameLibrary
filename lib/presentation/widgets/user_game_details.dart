
import 'package:flutter/material.dart';
import 'package:parcial_1/models/user_game.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

const List<Widget> icons = <Widget>[
  Icon(Icons.thumb_up),
  Icon(Icons.thumb_down),
];

class UserGameDetails extends StatefulWidget {
  const UserGameDetails({
    // ignore: unused_element_parameter
    super.key,
    required this.userGame
  });

  final UserGame userGame;

  @override
  State<UserGameDetails> createState() => _UserGameDetailsState();
}

class _UserGameDetailsState extends State<UserGameDetails> {

  @override
  Widget build(BuildContext context) {

    final textStyle = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    //bool favorite;
    //bool liked;
    //bool disliked;

    return Column(
      children: [
        Text('¡Juego en posesión!', style: textStyle.titleMedium),
        const SizedBox(height: 12),
        Row(children: [
          Spacer(),
          ?(widget.userGame.completed) ? Container(
            padding: const EdgeInsets.all(5.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadiusGeometry.all(Radius.circular(10)),
              border: Border.all(color: colorScheme.primary, width: 1.2),
            ),
            child: Text('100%', style: textStyle.titleLarge,), //FaIcon(FontAwesomeIcons.check, size: 25),
          ) : null,
          ?(widget.userGame.completed) ? const SizedBox(width: 20) : null,
          ?(widget.userGame.achievements) ? Container(
            padding: const EdgeInsets.all(9.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadiusGeometry.all(Radius.circular(10)),
              border: Border.all(color: colorScheme.primary, width: 1.2),
            ),
            child: FaIcon(FontAwesomeIcons.trophy, size: 20, color: colorScheme.onSurface),
          ) : null,
          ?(widget.userGame.achievements) ? const SizedBox(width: 20) : null,
          ?(widget.userGame.liked) ? Container(
            padding: const EdgeInsets.all(9.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadiusGeometry.all(Radius.circular(10)),
              border: Border.all(color: colorScheme.primary, width: 1.2),
            ),
            child: Icon(Icons.thumb_up, size: 20, color: colorScheme.onSurface),
          ) : null,
          ?(widget.userGame.liked) ? const SizedBox(width: 20) : null,
          ?(widget.userGame.disliked) ? Container(
            padding: const EdgeInsets.all(9.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadiusGeometry.all(Radius.circular(10)),
              border: Border.all(color: colorScheme.primary, width: 1.2),
            ),
            child: Icon(Icons.thumb_down, size: 20, color: colorScheme.onSurface),
          ) : null,
          Spacer(),
        ]),
      ],
    );
  }
}