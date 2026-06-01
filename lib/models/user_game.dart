
List<UserGame> defaultUserGames = [
  UserGame(
    id: 0,
    userId: 0,
    gameId: 2,
    completed: false,
    achievements: false,
    favorite: false,
    liked: false,
    disliked: false
  ),
  UserGame(
    id: 1,
    userId: 0,
    gameId: 3,
    completed: true,
    achievements: false,
    favorite: true,
    liked: false,
    disliked: true
  ),
  UserGame(
    id: 2,
    userId: 0,
    gameId: 5,
    completed: false,
    achievements: true,
    favorite: true,
    liked: true,
    disliked: false
  ),
  UserGame(
    id: 3,
    userId: 0,
    gameId: 7,
    completed: true,
    achievements: true,
    favorite: false,
    liked: true,
    disliked: false
  ),
];

class UserGame {

  int id;
  int userId;
  int gameId;
  bool completed;
  bool achievements;
  bool favorite;
  bool liked;
  bool disliked;

  UserGame({
    required this.id,
    required this.userId,
    required this.gameId,
    required this.completed,
    required this.achievements,
    required this.favorite,
    required this.liked,
    required this.disliked,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'gameId': gameId,
      'completed': completed ? 1 : 0,
      'achievements': achievements ? 1 : 0,
      'favorite': favorite ? 1 : 0,
      'liked': liked ? 1 : 0,
      'disliked': disliked ? 1 : 0,
    };
  }

  factory UserGame.fromMap(Map<String, dynamic> map) {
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
  }

}