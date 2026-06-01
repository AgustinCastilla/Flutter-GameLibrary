import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:parcial_1/models/user.dart';
import 'package:parcial_1/models/user_game.dart';
import 'package:parcial_1/core/database/database_helper.dart';

final appUserProvider =
    NotifierProvider<AppUserNotifier, User>(
  AppUserNotifier.new,
);

class AppUserNotifier extends Notifier<User> {

  final dbHelper = DatabaseHelper();

  @override
  User build() {
    return User(
      //id: 0,
      name: 'defaultusername',
      password: 'contrasenia',
      listMaxShown: 10,
      status: 'logout',
    );
  }

  void setUser(User user) {
    state = user;
  }

  /*void update(
    int? id,
    String name,
    String password,
    String status,
  ) {
    state = state.copyWith(
      id: id ?? state.id,
      name: name,
      password: password,
      status: status,
    );
  }*/

  void update({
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
    state = state.copyWith(
      id: id ?? state.id,
      name: name ?? state.name,
      password: password ?? state.password,
      games: games ?? state.games,
      iconIndex: iconIndex ?? state.iconIndex,
      colorIndex: colorIndex ?? state.colorIndex,
      darkMode: darkMode ?? state.darkMode,
      listMaxShown: listMaxShown ?? state.listMaxShown,
      status: status ?? state.status,
    );
  }

  void changeName(String name) {
    state = state.copyWith(name: name);
  }

  void changePaging(int value) {
    state = state.copyWith(listMaxShown: value);
    dbHelper.updateUser(state);
  }

  void changeColor(int value) {
    state = state.copyWith(colorIndex: value);
    dbHelper.updateUser(state);
  }

  Future<int> changePassword(String password) async {
    if(state.id == null) return 0;
    state = state.copyWith(password: password);
    return await dbHelper.updateUserPassword(state.id!, state.password);
  }

  Future<int> statusDelete() async {
    if(state.id == null) return 0;
    state = state.copyWith(status: 'deleted');
    return await dbHelper.deleteUser(state);
  }

  Future<int> addGame(UserGame userGame) async {
    state = state.copyWith(
      games: [...?state.games, userGame],
    );
    int key = await dbHelper.insertUserGame(userGame);
    userGame.id = key;
    return key;
  }

  Future<int> removeGame(int userGameId) async {
    state = state.copyWith(
      games: state.games
          ?.where((game) => game.id != userGameId)
          .toList(),
    );
    if(state.id == null) return 0;
    int returnValue = await dbHelper.deleteUserGame(state.id!, userGameId);
    return returnValue;
  }

  Future<int> updateGame(UserGame userGame) async {

    final games = [...?state.games];
    final index = games.indexWhere(
      (game) => game.id == userGame.id,
    );

    if (index != -1) {
      games[index] = userGame;
      state = state.copyWith(
        games: games,
      );
    }

    return await dbHelper.updateUserGames(userGame);
  }

}