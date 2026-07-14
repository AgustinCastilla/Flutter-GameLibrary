
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:parcial_1/models/news_article.dart';
import 'package:parcial_1/presentation/utils/base_screen_state.dart';
import 'package:parcial_1/presentation/viewmodels/providers.dart';
import 'package:parcial_1/presentation/widgets/drawer_menu.dart';
import 'package:parcial_1/presentation/widgets/error_dialog.dart';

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
      ref.read(newsListViewModelProvider.notifier).fetchNews(false);
    });
  }

  @override
  Widget build(BuildContext context) {

    final state = ref.watch(newsListViewModelProvider);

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
          return (state.articles.isEmpty)
          ? const Center(
            child: Column(
              children: [
                SizedBox(height: 30),
                Text('No hay noticias para mostrar'),
                SizedBox(height: 10),
              ],
            ),
          )
          : _NewsList(
            articles: state.articles,
            onRefresh: _onRefresh,
            onArticleTap: (article) => _onArticleTap(context, article.url),
          );
        },
        loading: () => const Center(
          child: Column(
            children: [
              SizedBox(height: 30),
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
      drawer: DrawerMenu(),
    );
  }

  Future<void> _onRefresh() async {
    await ref.read(newsListViewModelProvider.notifier).refresh();
  }

  Future<void> _onArticleTap(BuildContext context, String url) async {
    bool success = await ref.read(newsListViewModelProvider.notifier).openArticle(url);
    if(!context.mounted) return;
    if(!success) {
      showErrorDialog(context, 'Error', 'No se pudo iniciar sesión.');
    }
  }

}

class _NewsList extends StatelessWidget {
  const _NewsList({
    required this.articles,
    required this.onRefresh,
    required this.onArticleTap,
  });

  final List<NewsArticle> articles;
  final Future<void> Function() onRefresh;
  final Function(NewsArticle) onArticleTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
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
                      trailing: const Icon(Icons.subdirectory_arrow_right),
                    ),
                  ),
                  onTap: () => onArticleTap(article),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

}