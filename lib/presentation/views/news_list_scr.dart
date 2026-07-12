
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:parcial_1/models/news_article.dart';
import 'package:parcial_1/presentation/utils/base_screen_state.dart';
import 'package:parcial_1/presentation/viewmodels/providers.dart';
import 'package:parcial_1/presentation/widgets/drawer_menu.dart';
import 'package:url_launcher/url_launcher.dart';

class NewsScr extends ConsumerStatefulWidget {
  const NewsScr({
    // ignore: unused_element_parameter
    super.key,
  });

  @override
  ConsumerState<NewsScr> createState() => _NewsViewState();
}

class _NewsViewState extends ConsumerState<NewsScr> {

  @override
  void initState() {
    super.initState();  
    
    // Fetch notes after the first frame is rendered
    WidgetsBinding.instance.addPostFrameCallback((_) {
      print(' ---------- TEST RECREATE');
      ref.read(newsListViewModelProvider.notifier).fetchNews(false);
    });
  }

  @override
  Widget build(BuildContext context) {

    /*final localUser = ref.watch(appUserProvider);
    final localConfig = ref.watch(appConfigProvider);
    final gamesPerPage = localConfig.listPaging;
      pagesCount = (gameCount / gamesPerPage).ceil();
    
    final colorScheme = Theme.of(context).colorScheme;
    Color accentColor = colorScheme.primaryContainer;*/

    final state = ref.watch(newsListViewModelProvider);
    //final stateNotifier = ref.watch(newsListViewModelProvider.notifier);
    //stateNotifier.firstLoaded = true;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Noticias'),
        actions: [
          Text('${state.articles.length} noticias'),
          const SizedBox(width: 30),
        ],
      ),
      body: state.screenState.when(
        idle: () {
          return _NewsList(
            articles: state.articles,
            onRefresh: _onRefresh,
            onArticleTap: (article) => _onArticleTap(context, article.url),
            //sortOrder: state.sortOrder,
            //onSortOrderToggle: _onSortTap,
          );
        },
        loading: () => const Center(
          child: Column(
            children: [
              SizedBox(height: 20),
              CircularProgressIndicator(),
              SizedBox(height: 10),
              Text('Cargando noticias...'),
              SizedBox(height: 10),
            ],
          ),
        ),
        error: () => Center(
          child: Text('Error: ${state.error ?? 'Unknown'}'),
        ),
      ),
      /*ListView.builder(
        //itemCount: games.length,
        itemCount: (news == null) ? 0 :  news!.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            child: Card(
              child: ListTile(
                leading: null,
                title: Text(news![index].title),
                subtitle: Text('${news?[index].author} - ${news?[index].source}'),
                trailing: const Icon(Icons.subdirectory_arrow_right)
                /*tileColor: (localUser.hasGame(game.id!))
                ? accentColor
                : null,*/
              ),
            ),
            onTap: () async {
              if(news == null) return;
              final Uri url = Uri.parse(news![index].url);
              if (!await launchUrl(
                  url,
                  mode: LaunchMode.externalApplication,
                )) {
                throw Exception('Could not launch $url');
              }
            },
          );
        }
      ),*/
      drawer: DrawerMenu(),
    );
  }

  Future<void> _onRefresh() async {
    await ref.read(newsListViewModelProvider.notifier).refresh();
  }

  Future<void> _onArticleTap(BuildContext context, String url) async {

    final Uri url0 = Uri.parse(url);
    if (!await launchUrl(
      url0,
      mode: LaunchMode.externalApplication,
    )) {
      throw Exception('Could not launch $url');
    }
    /*context.pushNamed(
      NoteDetailsScreen.name,
      pathParameters: AppRouter.noteDetailsParameters(noteId),
    );*/

  /*void _onSortTap() {
    ref.read(newsListViewModelProvider.notifier).toggleSortOrder();
  }*/

  }
}


class _NewsList extends StatelessWidget {
  _NewsList({
    required this.articles,
    required this.onRefresh,
    required this.onArticleTap,
    //required this.sortOrder,
    //required this.onSortOrderToggle,
  });

  final List<NewsArticle> articles;
  final Future<void> Function() onRefresh;
  final Function(NewsArticle) onArticleTap;
  //final SortOrder sortOrder;
  //final VoidCallback onSortOrderToggle;

  final List<Color> _tileColors = [
    Colors.yellow[100]!,
    Colors.orange[100]!,
    Colors.red[100]!,
    Colors.green[100]!,
    Colors.blue[100]!,
    Colors.purple[100]!,
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        /*Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
          child: Align(
            alignment: Alignment.centerRight,
            child: ActionChip(
              avatar: Icon(
                Icons.abc,
                size: 18,
              ),
              label: const Text('Sort'),
              //onPressed: onSortOrderToggle,
              //tooltip: sortTooltip,
            ),
          ),
        ),*/
        Expanded(
          child: RefreshIndicator(
            onRefresh: onRefresh,
            child: ListView.builder(
              itemCount: articles.length,
              itemBuilder: (context, index) {
                final article = articles[index];
                return GestureDetector(
                  child: Card(
                    child: ListTile(
                      leading: null,
                      title: Text(article.title),
                      subtitle: Text('${article.author} - ${article.source}'),
                      trailing: const Icon(Icons.subdirectory_arrow_right)
                      /*tileColor: (localUser.hasGame(game.id!))
                      ? accentColor
                      : null,*/
                    ),
                  ),
                  onTap: () => onArticleTap(article),
                  /*onTap: () async {
                    if(news == null) return;
                    final Uri url = Uri.parse(news![index].url);
                    if (!await launchUrl(
                        url,
                        mode: LaunchMode.externalApplication,
                      )) {
                      throw Exception('Could not launch $url');
                    }
                  },*/
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  /*IconData get sortIcon => sortOrder == SortOrder.ascending
      ? Icons.arrow_upward
      : Icons.arrow_downward;

  String get sortTooltip => sortOrder == SortOrder.ascending
      ? 'Oldest first'
      : 'Newest first';*/

}