import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:parcial_1/presentation/viewmodels/notifiers/detail_notifier.dart';
import 'package:parcial_1/presentation/viewmodels/notifiers/home_notifier.dart';
import 'notifiers/news_list_notifier.dart';
import 'package:parcial_1/presentation/viewmodels/states/detail_state.dart';
import 'package:parcial_1/presentation/viewmodels/states/home_state.dart';
import 'package:parcial_1/presentation/viewmodels/states/news_list_state.dart';

final newsListViewModelProvider =
    NotifierProvider<NewsListNotifier, NewsListState>(NewsListNotifier.new);

final homeViewModelProvider =
    NotifierProvider<HomeNotifier, HomeState>(HomeNotifier.new);

final gameDetailsViewModelProvider =
    NotifierProvider<GameDetailsNotifier, GameDetailsState>(GameDetailsNotifier.new);