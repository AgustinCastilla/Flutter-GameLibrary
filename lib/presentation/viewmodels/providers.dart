import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:parcial_1/presentation/viewmodels/states/news_list_state.dart';
import 'notifiers/news_list_notifier.dart';

final newsListViewModelProvider =
    NotifierProvider<NewsListNotifier, NewsListState>(NewsListNotifier.new);

/*final noteDetailsViewModelProvider =
    AutoDisposeNotifierProvider<NoteDetailsNotifier, NoteDetailsState>(
        NoteDetailsNotifier.new);*/