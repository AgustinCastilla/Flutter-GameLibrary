import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:parcial_1/models/local_user.dart';
import 'package:parcial_1/models/user_game.dart';
//import 'package:parcial_1/core/database/database_helper.dart';

final appUserProvider =
    NotifierProvider<AppUserNotifier, LocalUser>(
  AppUserNotifier.new,
);

class AppUserNotifier extends Notifier<LocalUser> {

  //final dbHelper = DatabaseHelper();

  @override
  LocalUser build() {
    return LocalUser(
      user: null,
      age: 18,
      games: null,
    );
  }

  void localLogin(User user) async {

    final db = FirebaseFirestore.instance;
    final baseRef = db.collection("userData").doc(user.uid);

    final userRef = baseRef.withConverter(
      fromFirestore: LocalUser.fromFirestore,
      toFirestore: (LocalUser user, _) => user.toFirestore(),
    );
    final docSnap = await userRef.get();
    final localUser = docSnap.data();
    if (localUser != null) {
      final gamesRef = baseRef.collection("games").withConverter<UserGame>(
        fromFirestore: UserGame.fromFirestore,
        toFirestore: (game, _) => game.toFirestore(),
      );
      final gamesSnapshot = await gamesRef.get();
      final games = gamesSnapshot.docs
        .map((doc) => doc.data())
        .toList();

      state = localUser;
      state = localUser.copyWith(
        user: user,
        games: games,
      );
    } else {
      final docRef = db.collection("userData").withConverter(
        fromFirestore: LocalUser.fromFirestore,
        toFirestore: (LocalUser localUser, options) => localUser.toFirestore(),
      ).doc(user.uid);

      LocalUser newUser = defaultLocalUser;
      if(isLogedWithGoogle()) {
        newUser.googleDefaultPhoto = user.photoURL;
      }

      await docRef.set(newUser);

      print(' ----- TEST 10: "${user.photoURL}"');

      state = newUser;
      state = state.copyWith(
        user: user,
      );
      print(' ----- TEST 11: "${state.googleDefaultPhoto}"');
    }
  
  }

  void logout() {
    state = state.copyWith(
      user: null,
      age: 18,
      games: List.empty(),
    );
  }

  bool isLogedWithGoogle() {
    if(state.user == null) return false;
    return (state.user!.providerData.any((info) => info.providerId == 'google.com'));
  }

  bool updatePassword(String password) {
    if(state.user == null) return false;
    if(password.isEmpty) return false;
    state.user!.updatePassword(password);
    return true;
  }

  Future<bool> delete() async {
    if(state.user == null) return false;

    final db = FirebaseFirestore.instance;
    final userRef = db
      .collection("userData")
      .withConverter(
        fromFirestore: LocalUser.fromFirestore,
        toFirestore: (LocalUser localUser, options) => localUser.toFirestore(),
      )
      .doc(state.user!.uid);
    await userRef.delete();
    await state.user!.delete();

    return true;
  }

  String getDisplayName() {
    if(state.user == null) {
      return '(Sin nombre)';
    } else if(state.user!.displayName == null) {
      return '(Sin nombre)';
    } else {
      return state.user!.displayName!;
    }
  }

  Future<bool> changeDisplayName(String name) async {
    if(state.user == null) return false;
    if(name.isEmpty) return false;
    await state.user!.updateDisplayName(name);
    await state.user!.reload();
    state.user = FirebaseAuth.instance.currentUser;
    return true;
  }

  bool changeAge(int age) {

    if(state.user == null) return false;
    state.age = age;

    final db = FirebaseFirestore.instance;
    final userRef = db
      .collection("userData")
      .withConverter(
        fromFirestore: LocalUser.fromFirestore,
        toFirestore: (LocalUser localUser, options) => localUser.toFirestore(),
      )
      .doc(state.user!.uid);
    userRef.set(state);

    return true;
  }

  Future<void> updatePhoto(File file) async {

    if(state.user == null) return;

    // Create a reference to Cloud location
    final cloudPath = 'profile-pictures/${state.user!.uid}.jpg';
    print(' ----- TEST 4: "$cloudPath"');

    final storage = FirebaseStorage.instance;

    print(' ----- TEST 4: "${storage.bucket}"');

    // Create the file metadata
    final metadata = SettableMetadata(contentType: "image/jpeg");

    // Create a reference to the Firebase Storage bucket
    final storageRef = FirebaseStorage.instance.ref();

    // Upload file and metadata to the path
    /*final uploadTask = storageRef
        .child(cloudPath)
        .putFile(file, metadata);

    uploadTask.snapshotEvents.listen(
      (snapshot) {
        print(
          "Estado: ${snapshot.state} "
          "${snapshot.bytesTransferred}/${snapshot.totalBytes}",
        );
      },
      onError: (e) {
        print("Error snapshot: $e");
      },
    );

    final result = await uploadTask;
    print("Finalizó");*/

    // Chequear si existe y borrar

    try {
      final uploadTask = storageRef
        .child(cloudPath)
        .putFile(file, metadata);

      final snapshot = await uploadTask;

      print("Upload OK");
      print(snapshot.ref.fullPath);

      final url = await snapshot.ref.getDownloadURL();
      print(url);
      await state.user!.updatePhotoURL(url);
      final refreshedUser = FirebaseAuth.instance.currentUser!;
      state = state.copyWith(user: refreshedUser);
    } on FirebaseException catch (e) {
      print("Código: ${e.code}");
      print("Mensaje: ${e.message}");
    } catch (e) {
      print(e);
    }
  }

  void _deletePhoto() {
    if(state.user == null) return;
    final cloudPath = 'profile-pictures/${state.user!.uid}.jpg';
    final storageRef = FirebaseStorage.instance.ref();
    final photoRef = storageRef.child(cloudPath);
    // Chequear si existe
    photoRef.delete();
  }

  Future<void> restoreGooglePhoto() async {
    if(state.user == null) return;
    if(!isLogedWithGoogle()) return;

    _deletePhoto();
    
    await state.user!.updatePhotoURL(state.googleDefaultPhoto);
    final refreshedUser = FirebaseAuth.instance.currentUser!;
    state = state.copyWith(user: refreshedUser);
  }

  bool userHaveCustomPhoto() {
    if(state.user == null) return false;
    if(isLogedWithGoogle()) {
      return (state.user!.photoURL != state.googleDefaultPhoto);
    }
    else {
      return (state.user!.photoURL != null);
    }
  }

  void addGame(UserGame userGame) async {

  final db = FirebaseFirestore.instance;

  if(state.user == null) return;

  final gamesRef = db
    .collection("userData")
    .doc(state.user!.uid)
    .collection("games")
    .withConverter(
      fromFirestore: UserGame.fromFirestore,
      toFirestore: (UserGame userGame, options) => userGame.toFirestore(),
    )
    .doc(userGame.gameId.toString());
    await gamesRef.set(userGame);

    state = state.copyWith(
      games: [...?state.games, userGame],
    );
  }

  void removeGame(int gameId) async {

    final db  = FirebaseFirestore.instance;

    if(state.user == null) return;

    await db
      .collection("userData")
      .doc(state.user!.uid)
      .collection('games')
      .doc(gameId.toString())
      .delete();

    state = state.copyWith(
      games: state.games
          ?.where((game) => game.gameId != gameId)
          .toList(),
    );
  }

  void updateGame(UserGame userGame) async {

    final db = FirebaseFirestore.instance;

    if(state.user == null) return;

    final gamesRef = db
      .collection("userData")
      .doc(state.user!.uid)
      .collection("games")
      .withConverter(
        fromFirestore: UserGame.fromFirestore,
        toFirestore: (UserGame userGame, options) => userGame.toFirestore(),
      )
      .doc(userGame.gameId.toString());
    await gamesRef.set(userGame);

    final games = [...?state.games];
    final index = games.indexWhere(
      (game) => game.gameId == userGame.gameId,
    );

    if (index != -1) {
      games[index] = userGame;
      state = state.copyWith(
        games: games,
      );
    }
    else {
      state = state.copyWith(
        games: [...?state.games, userGame],
      );
    }
  }

}