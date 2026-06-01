
import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:parcial_1/models/game_genres.dart';

class Game {

  int? id;
  String name;
  String description;
  GameGenres genre;
  String developer;
  String publisher;
  String? iconUrl;
  String? bannerUrl;
  bool windowsSupport;
  bool linuxSupport;
  bool macOSSupport;
  DateTime release;
  int metaCritic;
  bool englishSupport;
  bool frenchSupport;
  bool italianSupport;
  bool germanSupport;
  bool spanishSupport;
  String status;

  Game({
    this.id,
    required this.name,
    required this.description,
    required this.genre,
    required this.developer,
    required this.publisher,
    this.iconUrl,
    this.bannerUrl,
    required this.windowsSupport,
    required this.linuxSupport,
    required this.macOSSupport,
    required this.release,
    required this.metaCritic,
    required this.englishSupport,
    required this.frenchSupport,
    required this.italianSupport,
    required this.germanSupport,
    required this.spanishSupport,
    required this.status,
  });

  String formatGenre(String genre) {
    final result = genre.replaceAllMapped(
      RegExp(r'([A-Z])'),
      (match) => ' ${match.group(0)}',
    );

    return result[0].toUpperCase() + result.substring(1);
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'genre': genre.index,
      'developer': developer,
      'publisher': publisher,

      'iconUrl': iconUrl,
      'bannerUrl': bannerUrl,
      'windowsSupport': windowsSupport ? 1 : 0,
      'linuxSupport': linuxSupport ? 1 : 0,
      'macOSSupport': macOSSupport ? 1 : 0,

      'release': release.toIso8601String(),
      'metaCritic': metaCritic,

      'englishSupport': englishSupport ? 1 : 0,
      'frenchSupport': frenchSupport ? 1 : 0,
      'italianSupport': italianSupport ? 1 : 0,
      'germanSupport': germanSupport ? 1 : 0,
      'spanishSupport': spanishSupport ? 1 : 0,

      'status': status,
    };
  }

  factory Game.fromMap(Map<String, dynamic> map) {
    return Game(
      id: map['id'],
      name: map['name'],
      description: map['description'],
      genre: GameGenres.values.elementAt(
        int.parse(map['genre'].toString()),
      ),
      /*genre: GameGenres.values.firstWhere(
        (e) => e.name == map['genre'],
        orElse: () => GameGenres.errorNotFound,
      ),*/
      developer: map['developer'],
      publisher: map['publisher'],

      //iconUrl: map['https://shared.fastly.steamstatic.com/community_assets/images/apps${map['iconUrl']}'],
      //bannerUrl: map['https://shared.fastly.steamstatic.com/community_assets/images/apps${map['bannerUrl']}'],
      iconUrl: map['iconUrl'],
      bannerUrl: map['bannerUrl'],

      windowsSupport: map['windowsSupport'] == 1,
      linuxSupport: map['linuxSupport'] == 1,
      macOSSupport: map['macOSSupport'] == 1,

      release: map['release'] == 'TBA'
        ? DateTime(1970, 1, 1)
        : DateTime.parse(map['release']),
      metaCritic: map['metaCritic'],

      englishSupport: map['englishSupport'] == 1,
      frenchSupport: map['frenchSupport'] == 1,
      italianSupport: map['italianSupport'] == 1,
      germanSupport: map['germanSupport'] == 1,
      spanishSupport: map['spanishSupport'] == 1,

      status: map['status'],
    );
  }

  factory Game.fromJson(Map<String, dynamic> json) {
    return Game(
      //id: json['id'],
      name: json['name'],
      description: json['description'],
      genre: GameGenres.values.firstWhere(
        (e) => e.name == json['genre'],
        orElse: () => GameGenres.errorNotFound,
      ),
      developer: json['developer'],
      publisher: json['publisher'],

      iconUrl: json['iconUrl'],
      //    ? 'https://shared.fastly.steamstatic.com/community_assets/images/apps${json['iconUrl']}'
      bannerUrl: json['bannerUrl'],
      //    ? 'https://shared.fastly.steamstatic.com/community_assets/images/apps${json['iconUrl']}'

      windowsSupport: json['windowsSupport'],
      linuxSupport: json['linuxSupport'],
      macOSSupport: json['macOSSupport'],

      release: json['release'] == 'TBA'
        ? DateTime(1970, 1, 1)
        : DateFormat(
          'd MMMM yyyy – HH:mm:ss \'UTC\'',
      ).parseUtc(
        json['release'],
      ),
      metaCritic: json['metaCritic'],

      englishSupport: json['englishSupport'],
      frenchSupport: json['frenchSupport'],
      italianSupport: json['italianSupport'],
      germanSupport: json['germanSupport'],
      spanishSupport: json['spanishSupport'],
      
      status: json['status'],
    );
  }

  static Future<List<Game>> loadGames() async {
    final jsonString =
        await rootBundle.loadString('assets/data/game_data.json');

    final List<dynamic> jsonList = jsonDecode(jsonString);

    return jsonList
        .map((json) => Game.fromJson(json))
        .toList();
  }

  static Future<Game?> loadGameById(
    String gameId,
  ) async {

    final jsonString =
        await rootBundle.loadString(
      'assets/data/game_data.json',
    );

    final List<dynamic> jsonList =
        jsonDecode(jsonString);

    final gameJson = jsonList.firstWhere(
      (game) => game['id'] == gameId,
      orElse: () => null,
    );

    if (gameJson == null) {
      return null;
    }

    return Game.fromJson(gameJson);
  }

}