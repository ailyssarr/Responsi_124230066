import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:responsi_124230066/models/article_list.dart';


class DetailScreen extends StatelessWidget {
  final ArticleList articles; // data yang diterima dari home screen
  DetailScreen({super.key, required this.articles});

  final favBox = Hive.box('favoriteBox'); // ambil box favorite

  @override
  Widget build(BuildContext context) {
    final isFav = favBox.containsKey(articles.title); // cek status favorite

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("Details"),

        // tombol kembali
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),

        // icon favorite di kanan
        actions: [
          IconButton(
            icon: Icon(
              isFav ? Icons.favorite : Icons.favorite_border,
              color: Colors.red,
            ),
            onPressed: () {
              // toggle favorite
              if (isFav) {
                favBox.delete(articles.title);
              } else {
                favBox.put(articles.title, articles.toJson());
              }
            },
          ),
        ],
      ),

     
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // GAMBAR AMIIBO
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                articles.imageUrl,
                height: 200,
              ),
            ),

            const SizedBox(height: 20),

            // NAMA AMIIBO BESAR
            Text(
              articles.name,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            // ============================
            // INFO TABLE (kiri - kanan)
            // ============================
            infoRow("Amiibo Series", articles.authors),
            infoRow("Character", articles.authors),
            infoRow("Game Series", articles.socials),
    

            const SizedBox(height: 20),

            // Judul release date
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Release Dates",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue, 
                ),
              ),
            ),

            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  
  Widget infoRow(String left, String right) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(left, style: const TextStyle(fontSize: 15)),
          Text(right, style: const TextStyle(fontSize: 15, color: Colors.black54)),
        ],
      ),
    );
  }
}
