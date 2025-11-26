import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:responsi_124230066/models/article_list.dart';
import 'package:responsi_124230066/pages/detail_page.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favBox = Hive.box('favoriteBox'); // <- nama harus sama ya

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        title: const Text("Favorites", style: TextStyle(fontSize: 20)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),

      body: ValueListenableBuilder(
        valueListenable: favBox.listenable(),

        builder: (context, box, _) {
          if (box.isEmpty) {
            return const Center(
              child: Text("No favorites yet",
                  style: TextStyle(fontSize: 16, color: Colors.black45)),
            );
          }

          final keys = box.keys.toList(); // semua key Hive

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: keys.length,

            itemBuilder: (context, index) {
              final key = keys[index];

    
              final data = Map<String, dynamic>.from(box.get(key));
              final amiibo = ArticleList.fromJson(data);

              return Dismissible(
                key: UniqueKey(),
                direction: DismissDirection.endToStart, // geser kiri saja

                // background merah delete
                background: Container(
                  color: Colors.red,
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 20),
                  child: const Icon(Icons.delete, color: Colors.white, size: 30),
                ),

                onDismissed: (_) {
                  box.delete(key); // hapus dari Hive

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("${amiibo.name} removed from favorites"),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                },

                child: GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DetailPage(articles: articles),
                    ),
                  ),

                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 6,
                          offset: Offset(0, 3),
                        )
                      ],
                    ),

                    child: ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          amiibo.image,
                          width: 50, height: 50, fit: BoxFit.cover,
                        ),
                      ),
                      title: Text(amiibo.name,
                          style: TextStyle(fontWeight: FontWeight.w600)),
                      subtitle: Text(amiibo.head),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
