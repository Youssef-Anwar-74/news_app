import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:news_app/home/widget/main_loading_widget.dart';
import 'package:news_app/model/news_reponse.dart';
import 'package:url_launcher/url_launcher.dart';

class NewsItem extends StatelessWidget {
  final News news;
  const NewsItem({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return InkWell(
      onTap: () {
        _showNewsBottomSheet(context);
      },
      child: Container(
        margin: EdgeInsets.symmetric(
            horizontal: width * 0.02, vertical: height * 0.01),
        padding: EdgeInsets.symmetric(
            horizontal: width * 0.02, vertical: height * 0.01),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border:
                Border.all(color: Theme.of(context).splashColor, width: 2)),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: CachedNetworkImage(
                imageUrl: news.urlToImage ?? "",
                placeholder: (context, url) => const MainLoadingWidget(),
                errorWidget: (context, url, error) => const Icon(Icons.error),
              ),
            ),
            SizedBox(height: height * 0.02),
            Text(
              news.title ?? "",
              style: Theme.of(context).textTheme.labelLarge,
            ),
            SizedBox(height: height * 0.02),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'By : ${news.author ?? ""}',
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                ),
                Text(
                  news.publishedAt ?? "",
                  style: Theme.of(context).textTheme.labelSmall,
                )
              ],
            )
          ],
        ),
      ),
    );
  }

  void _showNewsBottomSheet(BuildContext context) {
    var height = MediaQuery.of(context).size.height;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        bool isLight = Theme.of(context).brightness == Brightness.light;
        return Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isLight ? Colors.white : const Color(0xFF171717),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: CachedNetworkImage(
                  imageUrl: news.urlToImage ?? "",
                  placeholder: (context, url) => const MainLoadingWidget(),
                  errorWidget: (context, url, error) => const Icon(Icons.error),
                  height: height * 0.25,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                news.author ?? "",
                style: const TextStyle(color: Colors.grey, fontSize: 14),
              ),
              const SizedBox(height: 8),
              Text(
                news.title ?? "",
                style: TextStyle(
                    color: isLight ? Colors.black : Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Text(
                news.description ?? "",
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                    color: isLight ? Colors.black87 : Colors.white70,
                    fontSize: 16),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  _launchUrl(news.url ?? "");
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: isLight ? Colors.black : Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: Text(
                  "View Full Article",
                  style: TextStyle(
                      color: isLight ? Colors.white : Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _launchUrl(String url) async {
    final Uri _url = Uri.parse(url);
    if (!await launchUrl(_url)) {
      throw Exception('Could not launch $_url');
    }
  }
}
