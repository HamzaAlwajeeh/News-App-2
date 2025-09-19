import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:news_app/models/article_model.dart';

class ArticleInfoImage extends StatelessWidget {
  const ArticleInfoImage({super.key, required this.artical});

  final ArticleModel artical;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.only(
        bottomLeft: Radius.circular(32),
        bottomRight: Radius.circular(32),
      ),
      child: CachedNetworkImage(
        imageUrl: artical.image ?? '',
        height: 300,
        width: double.infinity,
        fit: BoxFit.cover,
        placeholder:
            (context, url) => const SizedBox(
              height: 200,
              child: Center(child: CircularProgressIndicator()),
            ),
        errorWidget:
            (context, url, error) => Image.asset(
              "assets/images/News.jpg",
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
      ),
    );
  }
}
