import 'package:flutter/material.dart';
import 'package:responsi_124230066/models/article_list.dart';


class ArticleCard extends StatelessWidget {
  final ArticleList data;
  final VoidCallback onTap;

  const ArticleCard({
    super.key,
    required this.data,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          image: DecorationImage(
            image: NetworkImage(data.imageUrl),
            fit: BoxFit.cover,
          ),
        ),
        alignment: Alignment.bottomCenter,
        child: Container(
          width: double.infinity,
          color: Colors.black.withOpacity(0.5),
          padding: const EdgeInsets.all(8),
          child: Text(
            data.title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
