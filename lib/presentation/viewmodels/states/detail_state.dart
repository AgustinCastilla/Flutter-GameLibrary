
import 'package:equatable/equatable.dart';
import 'package:parcial_1/models/game.dart';
import 'package:parcial_1/presentation/utils/base_screen_state.dart';

class GameDetailsState extends Equatable {
  final BaseScreenState screenState;
  final String? error;
  final Game? game;

  const GameDetailsState({
    this.screenState = BaseScreenState.idle,
    this.error,
    this.game,
  });

  GameDetailsState copyWith({
    BaseScreenState? screenState,
    String? error,
    Game? game,
  }) {
    return GameDetailsState(
      screenState: screenState ?? this.screenState,
      error: error ?? this.error,
      game: game ?? this.game,
    );
  }

  @override
  List<Object?> get props => [screenState, error, game];
}