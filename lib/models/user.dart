
import 'package:parcial_1/core/database/database_helper.dart';
import 'package:parcial_1/models/user_game.dart';
import 'package:collection/collection.dart';

List<User> defaultUsers = [
  User(name: 'Agustin', password: '1234', listMaxShown: 10, status: 'active'),
  User(name: 'Alejandro', password: '1112', listMaxShown: 10, status: 'active'),
  User(name: 'Juan', password: 'contra', listMaxShown: 10, status: 'active'),
  User(name: 'Pepe', password: 'abcef', listMaxShown: 10, status: 'deleted'),
];

class User {

  int? id;
  String name;
  String password;
  List<UserGame>? games;
  int? iconIndex;
  int? colorIndex;
  int? darkMode;
  int listMaxShown;
  String status;

  User({
    this.id,
    required this.name,
    required this.password,
    this.games,
    this.iconIndex,
    this.colorIndex,
    this.darkMode,
    required this. listMaxShown,
    required this.status
  });

  User copyWith({
    int? id,
    String? name,
    String? password,
    List<UserGame>? games,
    int? iconIndex,
    int? colorIndex,
    int? darkMode,
    int? listMaxShown,
    String? status,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      password: password ?? this.password,
      games: games ?? this.games,
      iconIndex: iconIndex ?? this.iconIndex,
      colorIndex: colorIndex ?? this.colorIndex,
      darkMode: darkMode ?? this.darkMode,
      listMaxShown: listMaxShown ?? this.listMaxShown,
      status: status ?? this.status,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'password': password,
      'iconIndex': iconIndex,
      'colorIndex': colorIndex,
      'darkMode': darkMode,
      'listMaxShown': listMaxShown,
      'status': status,
    };
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'],
      name: map['name'],
      password: map['password'],
      iconIndex: map['iconIndex'],
      colorIndex: map['colorIndex'],
      darkMode: map['darkMode'],
      listMaxShown: map['listMaxShown'],
      status: map['status'],
    );
  }

  bool hasGame(int gameId) {
    if(games == null) return false;
    return (games!.any((game) => game.gameId == gameId));
  }

  bool hasGameFavorite(int gameId) {
    if(games == null) return false;
    final userGame = games!.firstWhereOrNull((game) => game.gameId == gameId);
    if(userGame == null) return false;
    return userGame.favorite;
  }

  UserGame? getUserGameByGameId(int gameId) {
    if(games == null) return null;
    return (games!.firstWhereOrNull((game) => game.gameId == gameId));
  }

  UserGame? getUserGameById(int id) {
    if(games == null) return null;
    return (games!.firstWhereOrNull((game) => game.id == id));
  }

  static Future<User?> checkUser(String name, String password) async {

    final dbHelper = DatabaseHelper();

    final user = await dbHelper.getUserByName(name);
    await Future.delayed(const Duration(seconds: 2));

    if(user == null) {
      return null;
    }

    if(user.status == "deleted") {
      return null;
    }
    
    if(user.password != password) {
      return null;
    }

    return user;
  }

}