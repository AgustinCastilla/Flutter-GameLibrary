
import 'package:cloud_firestore/cloud_firestore.dart';

class UserGame {

  //String? id;
  String? userId;
  int gameId;
  bool completed;
  bool achievements;
  bool favorite;
  bool liked;
  bool disliked;

  UserGame({
    //this.id,
    this.userId,
    required this.gameId,
    required this.completed,
    required this.achievements,
    required this.favorite,
    required this.liked,
    required this.disliked,
  });

  factory UserGame.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
    SnapshotOptions? options,
  ) {
    final data = snapshot.data()!;

    return UserGame(
      gameId: int.parse(snapshot.id),
      completed: data['completed'] ?? false,
      achievements: data['achievements'] ?? false,
      favorite: data['favorite'] ?? false,
      liked: data['liked'] ?? false,
      disliked: data['disliked'] ?? false,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      "completed": completed,
      "achievements": achievements,
      "favorite": favorite,
      "liked": liked,
      "disliked": disliked,
    };
  }

  /*factory UserGame.fromMap(Map<String, dynamic> map) {
    return UserGame(
      id: map['id'],
      userId: map['userId'],
      gameId: map['gameId'],
      completed: map['completed'] == 1,
      achievements: map['achievements'] == 1,
      favorite: map['favorite'] == 1,
      liked: map['liked'] == 1,
      disliked: map['disliked'] == 1,
    );
  }*/

}