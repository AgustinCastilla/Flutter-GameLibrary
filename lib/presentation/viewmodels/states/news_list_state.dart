
import 'package:equatable/equatable.dart';
import 'package:parcial_1/models/news_article.dart';
import 'package:parcial_1/presentation/utils/base_screen_state.dart';

class NewsListState extends Equatable {
  final BaseScreenState screenState;
  final String? error;
  final List<NewsArticle> articles;
  //final SortOrder sortOrder;

  const NewsListState({
    this.screenState = BaseScreenState.idle,
    this.error,
    this.articles = const [],
    //this.sortOrder = SortOrder.descending,
  });

  NewsListState copyWith({
    BaseScreenState? screenState,
    String? error,
    List<NewsArticle>? articles,
    bool? firstLoaded,
    //SortOrder? sortOrder,
  }) {
    return NewsListState(
      screenState: screenState ?? this.screenState,
      error: error ?? this.error,
      articles: articles ?? this.articles,
      //sortOrder: sortOrder ?? this.sortOrder,
    );
  }

  @override
  List<Object?> get props => [screenState, error, articles, /*sortOrder*/];
}

//enum SortOrder { ascending, descending }