import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:parcial_1/core/api_services/games_api_service.dart';
import 'package:parcial_1/presentation/viewmodels/states/home_state.dart';
import '../../utils/base_screen_state.dart';

class HomeNotifier extends Notifier<HomeState> {

  //int get pagingItemCount => ref.watch(appConfigProvider).listPaging;
  //int get pagingCount => (state.games.length / pagingItemCount).ceil();

  @override
  HomeState build() {
    return const HomeState();
  }

  Future<void> fetchGames() async {
    state = state.copyWith(
      screenState: BaseScreenState.loading,
      error: null,
    );
    await refresh();
  }

  Future<void> refresh() async {
    try {
      final games = await GamesApiService.instance.getAllGames();
      
      state = state.copyWith(
        screenState: BaseScreenState.idle,
        games: games,
      );
    } catch (error) {
      state = state.copyWith(
        screenState: BaseScreenState.error,
        error: error.toString(),
      );
    }
  }

}