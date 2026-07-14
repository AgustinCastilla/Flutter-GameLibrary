
import 'package:equatable/equatable.dart';
import 'package:parcial_1/models/game.dart';
import 'package:parcial_1/presentation/utils/base_screen_state.dart';

class HomeState extends Equatable {
  final BaseScreenState screenState;
  final String? error;
  final List<Game> games;

  const HomeState({
    this.screenState = BaseScreenState.idle,
    this.error,
    this.games = const [],
    //this.sortOrder = SortOrder.descending,
  });

  HomeState copyWith({
    BaseScreenState? screenState,
    String? error,
    List<Game>? games,
    bool? firstLoaded,
    //SortOrder? sortOrder,
  }) {
    return HomeState(
      screenState: screenState ?? this.screenState,
      error: error ?? this.error,
      games: games ?? this.games,
      //sortOrder: sortOrder ?? this.sortOrder,
    );
  }

  @override
  List<Object?> get props => [screenState, error, games, /*sortOrder*/];
}

//enum SortOrder { ascending, descending }