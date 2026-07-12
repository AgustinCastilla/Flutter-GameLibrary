import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:parcial_1/core/api_services/news_api_service.dart';
import 'package:parcial_1/models/news_article.dart';
import 'package:parcial_1/presentation/viewmodels/states/news_list_state.dart';
import '../../utils/base_screen_state.dart';

class NewsListNotifier extends Notifier<NewsListState> {

  bool firstLoaded = false;

  @override
  NewsListState build() {
    return const NewsListState();
  }

  Future<void> fetchNews(bool force) async {
    if((!firstLoaded) || (firstLoaded && force)) {
      state = state.copyWith(
        screenState: BaseScreenState.loading,
        error: null,
      );
      await refresh();
    }
  }

  Future<void> refresh() async {
    try {
      //final notes = await notesRepository.getAllNotes();
      final articles = await NewsApiService.instance.getNews(language: "en");
      /*final articles = [NewsArticle(title: 'Google', url: 'https://google.com.ar')];
      await Future.delayed(const Duration(minutes: 1), () {
        print(' ---------- TEST DELAYED');
      });*/
      //final sortedNews = sortNews(news, state.sortOrder);
      
      state = state.copyWith(
        screenState: BaseScreenState.idle,
        //news: sortedNews,
        articles: articles,
      );
      firstLoaded = true;
    } catch (error) {
      state = state.copyWith(
        screenState: BaseScreenState.error,
        error: error.toString(),
      );
    }
  }

  /*void toggleSortOrder() {
    final newSortOrder = state.sortOrder == SortOrder.ascending
        ? SortOrder.descending
        : SortOrder.ascending;

    final sortedNews = sortNotes(state.news, newSortOrder);

    state = state.copyWith(
      sortOrder: newSortOrder,
      news: sortedNews,
    );
  }*/

  /*@visibleForTesting
  List<NewsArticle> sortNotes(List<NewsArticle> notes, SortOrder sortOrder) {
    final sortedNotes = List<NewsArticle>.from(notes);
    sortedNotes.sort((a, b) {
      final dateA = a.publishedAt;
      final dateB = b.publishedAt;
      return sortOrder == SortOrder.ascending
          ? dateA.compareTo(dateB)
          : dateB.compareTo(dateA);
    });
    return sortedNotes;
  }*/
}