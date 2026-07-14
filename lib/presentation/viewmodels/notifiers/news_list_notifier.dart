import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:parcial_1/core/api_services/news_api_service.dart';
import 'package:parcial_1/presentation/viewmodels/states/news_list_state.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../utils/base_screen_state.dart';

class NewsListNotifier extends Notifier<NewsListState> {

  bool _firstLoaded = false;

  @override
  NewsListState build() {
    return const NewsListState();
  }

  Future<void> fetchNews(bool force) async {
    if((!_firstLoaded) || (_firstLoaded && force)) {
      state = state.copyWith(
        screenState: BaseScreenState.loading,
        error: null,
      );
      await refresh();
    }
  }

  Future<void> refresh() async {
    try {
      final articles = await NewsApiService.instance.getNews(language: "en");
      
      state = state.copyWith(
        screenState: BaseScreenState.idle,
        articles: articles,
      );
      _firstLoaded = true;
    } catch (error) {
      state = state.copyWith(
        screenState: BaseScreenState.error,
        error: error.toString(),
      );
    }
  }

  Future<bool> openArticle(String url) async {
    final Uri uri = Uri.parse(url);
    bool sucess = await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    );
    return sucess;
  }

}