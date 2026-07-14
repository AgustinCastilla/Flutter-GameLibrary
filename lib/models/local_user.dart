
//import 'package:parcial_1/core/database/database_helper.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:parcial_1/models/user_game.dart';
import 'package:collection/collection.dart';

final LocalUser defaultLocalUser = LocalUser(
  age: 18,
);

class LocalUser {

  User? user;
  int age;
  String? googleDefaultPhoto;
  List<UserGame>? games;
  bool? uploading;
  double? progress;
  TaskState? uploadState;
  int? bytesTransferred;
  int? totalBytes;

  LocalUser({
    this.user,
    required this.age,
    this.googleDefaultPhoto,
    this.games,
    this.uploading,
    this.progress,
    this.uploadState,
    this.bytesTransferred,
    this.totalBytes,
  });

  LocalUser copyWith({
    User? user,
    int? age,
    String? googleDefaultPhoto,
    List<UserGame>? games,
    bool? uploading,
    double? progress,
    TaskState? uploadState,
    int? bytesTransferred,
    int? totalBytes,
  }) {
    return LocalUser(
      user: user ?? this.user,
      age: age ?? this.age,
      googleDefaultPhoto: googleDefaultPhoto ?? this.googleDefaultPhoto,
      games: games ?? this.games,
      uploading: uploading ?? this.uploading,
      progress: progress ?? this.progress,
      uploadState: uploadState ?? this.uploadState,
      bytesTransferred: bytesTransferred ?? this.bytesTransferred,
      totalBytes: totalBytes ?? this.totalBytes,
    );
  }

  factory LocalUser.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
    SnapshotOptions? options,
  ) {
    final data = snapshot.data();
    return LocalUser(
      age: (data?['age'] == null) ? 10 : data!['age'],
      googleDefaultPhoto: data?['googleDefaultPhoto'],
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      "age": age,
      "googleDefaultPhoto": googleDefaultPhoto,
    };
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

  /*int? getUserGameIndexByGameId(int gameId) {
    if(games == null) return null;
    return (games!.indexWhere((game) => game.gameId == gameId));
  }*/

  /*UserGame? getUserGameById(int id) {
    if(games == null) return null;
    return (games!.firstWhereOrNull((game) => game.id == id));
  }*/

  /*UserGame? getUserGameByIndex(int id) {
    if(games == null) return null;
    return games![id];
  }*/

}