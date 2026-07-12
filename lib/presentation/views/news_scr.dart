

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:parcial_1/core/api_services/news_api_service.dart';
import 'package:parcial_1/models/news_article.dart';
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

  List<NewsArticle>? news;

  @override
  void initState() {
    super.initState();
    getNews();
  }
  
  Future<void> getNews() async {
    List<NewsArticle> newsUpdate = await NewsApiService.instance.getNews(
      //query: "gaming",
      language: "en",
    );
    setState(() {
      news = newsUpdate;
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

    return Scaffold(
      appBar: AppBar(
        title: Text('Noticias'),
        actions: [
          Text((news == null) ? 'Nada nuevo' : ('${news!.length.toString()} noticias')),
          const SizedBox(width: 30),
        ],
      ),
      body: ListView.builder(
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
      ),
      drawer: DrawerMenu(),
    );
  }

}