import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:parcial_1/core/api_services/games_api_service.dart';
import 'package:parcial_1/presentation/viewmodels/states/detail_state.dart';
import '../../utils/base_screen_state.dart';

class GameDetailsNotifier extends Notifier<GameDetailsState> {

  @override
  GameDetailsState build() {
    return const GameDetailsState();
  }

  Future<void> fetchGame(int gameId) async {
    state = state.copyWith(
      screenState: BaseScreenState.loading,
      error: null,
    );

    try {
      final game = await GamesApiService.instance.getGameById(gameId);
      state = state.copyWith(
        screenState: BaseScreenState.idle,
        game: game,
      );
    } catch (error) {
      state = state.copyWith(
        screenState: BaseScreenState.error,
        error: error.toString(),
      );
    }
  }

}