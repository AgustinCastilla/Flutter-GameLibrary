
import 'package:parcial_1/models/game.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class GamesApiService {

  GamesApiService._internal();
  static final GamesApiService instance = GamesApiService._internal();
  //factory GamesApiService() => instance;

  static Database? _database;

  Future<Database> get database async {
    if (_database != null)  return _database!;

    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {

    final dbPath = await getDatabasesPath();

    final path = join(dbPath, 'games.db');

    return await openDatabase(
      path,
      version: 1,

      onCreate: (db, version) async {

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

        final List<Game> loadedGames = await Game.loadGames();
        for(final game in loadedGames) {
          int gameid = await db.insert('games', game.toMap());
          game.id = gameid;
        }

      },
    );
  }

  //** Games Methods  **/
  Future<List<Game>> getAllGames() async {
    final db = await database;

    final maps = await db.query('games');

    return maps.map((map) => Game.fromMap(map)).toList();
  }

  /*Future<int> insertGame(Game game) async {
    final db = await database;
    return await db.insert(
      'games',
      game.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }*/

  /*Future<int> updateGame(Game game) async {
    final db = await database;
    return await db.update(
      'games',
      game.toMap(),
      where: 'id = ?',
      whereArgs: [game.id],
    );
  }*/

  /*Future<int> deleteGame(int id) async {
    final db = await database;

    return await db.update(
      'games',
      {
        'status': 'deleted',
      },
      where: 'id = ?',
      whereArgs: [id],
    );
  }*/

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

}