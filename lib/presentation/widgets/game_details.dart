
import 'package:flutter/material.dart';
import 'package:parcial_1/models/game.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class GameDetails extends StatelessWidget {
  const GameDetails({
    // ignore: unused_element_parameter
    super.key,
    required this.game
  });

  final Game? game;


  @override
  Widget build(BuildContext context) {

    final textStyle = Theme.of(context).textTheme;

    Color colorWindows = Colors.redAccent;
    Color colorLinux = Colors.redAccent;
    Color colorMacOS = Colors.redAccent;
    String idiomas = '';

    if(game!.windowsSupport) colorWindows = Colors.greenAccent;
    if(game!.linuxSupport) colorLinux = Colors.greenAccent;
    if(game!.macOSSupport) colorMacOS = Colors.greenAccent;
    if(game!.englishSupport) idiomas = '$idiomas🇺🇸';
    if(game!.frenchSupport) idiomas = '$idiomas  🇫🇷';
    if(game!.germanSupport) idiomas = '$idiomas  🇩🇪';
    if(game!.spanishSupport) idiomas = '$idiomas  🇮🇹';
    if(game!.italianSupport) idiomas = '$idiomas  🇪🇸';

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(game!.name, style: textStyle.headlineLarge),
          const SizedBox(height: 20),
          Text(game!.description, style: textStyle.bodyLarge),
          const SizedBox(height: 20),
          Text('Género: ${game!.formatGenre(game!.genre.name)}', style: textStyle.titleLarge),
          const SizedBox(height: 12),
          Text('Desarrolladora: ${game!.formatGenre(game!.developer)}', style: textStyle.titleLarge),
          const SizedBox(height: 12),
          Text('Publisher: ${game!.formatGenre(game!.publisher)}', style: textStyle.titleLarge),
          const SizedBox(height: 12),
          Row(
            children: [
              Text('Plataformas: ', style: textStyle.titleLarge),
              const SizedBox(width: 12),
              //(game!.windowsSupport == true) ? FaIcon(FontAwesomeIcons.windows, color: Colors.greenAccent, size: 27) : FaIcon(FontAwesomeIcons.windows, color: Colors.redAccent, size: 27),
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
          Text('metaCritic: ${game!.metaCritic}/100', style: textStyle.titleLarge),
          const SizedBox(height: 12),
          Text('Fecha de publicación: ${game!.release.day}/${game!.release.month}/${game!.release.year}', style: textStyle.titleLarge),
        ],
      ),
    );
  }
}