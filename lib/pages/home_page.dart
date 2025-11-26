import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:responsi_124230066/models/article_list.dart';
import 'package:responsi_124230066/services/api_services.dart';
import 'package:responsi_124230066/widgets/card_widget.dart';


class CategoriesPage extends StatelessWidget {
  const CategoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("homepage"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              final box = Hive.box('loginBox');
              await box.clear(); // hapus data login

              // balik ke login
              Navigator.pushReplacementNamed(context, '/login');
            },
          ),
        ],
      ),
      body: FutureBuilder<List<ArticleList>>(
        future: ApiService().fetchArticleList(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text("Gagal load Article"));
          }

          final data = snapshot.data!;

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
            ),
            itemCount: data.length,
            itemBuilder: (context, index) {
              final cat = data[index];

              return ArticleCard(
                data: cat,
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    '/detail_page',
                    arguments: cat.title,
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
