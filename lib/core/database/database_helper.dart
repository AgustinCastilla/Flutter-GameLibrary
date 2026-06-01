
import 'package:parcial_1/models/game.dart';
import 'package:parcial_1/models/user_game.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import 'package:parcial_1/models/user.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;

  DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null)  return _database!;

    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {

    final dbPath = await getDatabasesPath();

    final path = join(dbPath, 'users.db');

    return await openDatabase(
      path,
      version: 1,

      onCreate: (db, version) async {

        //print("INIT DATABASE");

        await db.execute('''
          CREATE TABLE users(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            password TEXT NOT NULL,
            iconIndex INT,
            colorIndex INT,
            darkMode INT,
            listMaxShown INT,
            status TEXT NOT NULL
          )
        ''');

        await db.execute('''
          CREATE TABLE games(
            id INTEGER PRIMARY KEY,
            name TEXT NOT NULL,
            description TEXT NOT NULL,
            developer TEXT NOT NULL,
            publisher TEXT NOT NULL,
            iconUrl TEXT,
            bannerUrl TEXT,

            windowsSupport INTEGER NOT NULL,
            linuxSupport INTEGER NOT NULL,
            macOSSupport INTEGER NOT NULL,

            release TEXT NOT NULL,
            metaCritic INTEGER NOT NULL,
            genre TEXT NOT NULL,

            englishSupport INTEGER NOT NULL,
            frenchSupport INTEGER NOT NULL,
            italianSupport INTEGER NOT NULL,
            germanSupport INTEGER NOT NULL,
            spanishSupport INTEGER NOT NULL,
            
            status TEXT NOT NULL
          )
        ''');

        await db.execute('''
          CREATE TABLE userGames(
            id INTEGER PRIMARY KEY,
            userId INTEGER NOT NULL,
            gameId INTEGER NOT NULL,
            completed INTEGER NOT NULL,
            achievements INTEGER NOT NULL,
            favorite INTEGER NOT NULL,
            liked INTEGER NOT NULL,
            disliked INTEGER NOT NULL
          )
        ''');

        for (final user in defaultUsers) {
          int userid = await db.insert('users', user.toMap());
          user.id = userid;
        }

        final List<Game> loadedGames = await Game.loadGames();
        for(final game in loadedGames) {
          int gameid = await db.insert('games', game.toMap());
          game.id = gameid;
        }

        for (final userGame in defaultUserGames) {
          await db.insert('userGames', userGame.toMap());
        }

      },
    );
  }

  //** Users Methods  **/
  Future<int> insertUser(User user) async {

    final db = await database;

    return await db.insert(
      'users',
      user.toMap(),
    );
  }

  /*Future<List<User>> getUsers() async {

    final db = await database;

    final List<Map<String, dynamic>> maps =
        await db.query('users');

    return List.generate( maps.length,(i) => User.fromMap(maps[i]),);
  }*/

  Future<int> updateUser(User user) async {
    final db = await database;
    return await db.update(
      'users',
      user.toMap(),
      where: 'id = ?',
      whereArgs: [user.id],
    );
  }

  Future<int> updateUserPassword(int id, String password) async {
    final db = await database;

    return await db.update(
      'users',
      {'password': password},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> deleteUser(User user) async {
    final db = await database;

    if(user.games != null && user.id != null) {
      for(var indexGame = 0; indexGame < user.games!.length; indexGame ++) {
        deleteUserGame(user.id!, user.games![indexGame].gameId);
      }
    }

    return await db.update(
      'users',
      {'status': 'deleted'},
      where: 'id = ?',
      whereArgs: [user.id],
    );
  }

  Future<User?> getUserById(int id) async {
    final db = await database;

    final userResult = await db.query(
      'users',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );

    if (userResult.isEmpty) return null;

    User user = User.fromMap(userResult.first);
    if(user.id == null) return null;
    user.games = await getUserGamesByUserId(user.id!);

    return user;
  }

  Future<User?> getUserByName(String name) async {
    final db = await database;

    final userResult = await db.query(
      'users',
      where: 'name = ?',
      whereArgs: [name],
      limit: 1,
    );

    if (userResult.isEmpty) return null;

    User user = User.fromMap(userResult.first);
    if(user.id == null) return null;
    user.games = await getUserGamesByUserId(user.id!);

    return user;
  }

  Future<int?> userExistsByName(String name) async {
    final db = await database;

    final result = await db.query(
      'users',
      where: 'name = ?',
      whereArgs: [name],
      limit: 1,
    );

    if (result.isEmpty) return null;

    return result.first['id'] as int;
  }

  //** Games Methods  **/
  Future<List<Game>> getAllGames() async {
    final db = await database;

    final maps = await db.query('games');

    return maps.map((map) => Game.fromMap(map)).toList();
  }

  Future<int> insertGame(Game game) async {
    final db = await database;
    return await db.insert(
      'games',
      game.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<int> updateGame(Game game) async {
    final db = await database;
    return await db.update(
      'games',
      game.toMap(),
      where: 'id = ?',
      whereArgs: [game.id],
    );
  }

  Future<int> deleteGame(int id) async {
    final db = await database;

    return await db.update(
      'games',
      {
        'status': 'deleted',
      },
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<Game?> getGameById(int id) async {
    final db = await database;

    final result = await db.query(
      'games',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );

    if (result.isEmpty) return null;

    return Game.fromMap(result.first);
  }

  Future<int> _countGames() async {

    final db = await database;

    final result = await db.rawQuery(
      'SELECT COUNT(*) as count FROM games WHERE status = ?',
      ['active'],
    );

    return Sqflite.firstIntValue(result) ?? 0;
  }

  Future<int> getGamesCount() => _countGames();
  //Future<int> getFootballTeamsCount() => _countTeams(type: 'football');
  //Future<int> getNationalTeamsCount() => _countTeams(type: 'national');

  /*Future<Game?> teamExists(String name, String developer) async {
    final db = await database;

    final result = await db.query(
      'games',
      where: 'LOWER(name) = ? AND LOWER(developer) = ?',
      whereArgs: [
        name.toLowerCase(),
        developer.toLowerCase(),
      ],
      limit: 1,
    );

    if (result.isEmpty) return null;

    return Game.fromMap(result.first);
  }*/

  //** User Games Methods  **/
  Future<int> insertUserGame(UserGame userGame) async {
    final db = await database;

    return await db.insert(
      'userGames',
      {
        'userId': userGame.userId,
        'gameId': userGame.gameId,
        'completed': userGame.completed ? 1 : 0,
        'achievements': userGame.achievements ? 1 : 0,
        'favorite': userGame.favorite ? 1 : 0,
        'liked': userGame.liked ? 1 : 0,
        'disliked': userGame.disliked ? 1 : 0,
      },
    );
  }

  Future<int> updateUserGames(UserGame userGame) async {
    final db = await database;
    
    return await db.update(
      'userGames',
      userGame.toMap(),
      where: 'id = ?',
      whereArgs: [userGame.id],
    );
  }

  Future<int> deleteUserGame(int userId, int userGameId) async {
    final db = await database;

    return await db.delete(
      'userGames',
      where: 'userId = ? AND id = ?',
      whereArgs: [userId, userGameId],
    );
  }

  Future<List<UserGame>> getUserGamesByUserId(int userId) async {
    final db = await database;

    final result = await db.query(
      'userGames',
      where: 'userId = ?',
      whereArgs: [userId],
    );

    List<UserGame> games = [];

    for(var indexGame = 0; indexGame < result.length; indexGame ++) {
      games.add(UserGame.fromMap(result[indexGame]));
    }

    return games;
  }

}