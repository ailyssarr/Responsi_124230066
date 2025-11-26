import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:responsi_124230066/models/article_list.dart';
import 'package:responsi_124230066/models/blog_list.dart';
import 'package:responsi_124230066/models/report_list.dart';


class ApiService {
  static const baseUrl = "https://api.spaceflightnewsapi.net/v4/";

  Future<List<ArticleList>> fetchArticleList() async {
    final url = Uri.parse(baseUrl);

    final res = await http.get(url);

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);

      // \
      final list = data["articles"] as List;

      // mapping ke model
      return list.map((e) => ArticleList.fromJson(e)).toList();
    } else {
      throw Exception("Gagal mengambil data article");
    }
  }

   Future<List<BlogList>> fetchBlogList() async {
    final url = Uri.parse(baseUrl);

    final res = await http.get(url);

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);

      // ambil listnya → JSON key = "amiibo"
      final list = data["blogs"] as List;

      // mapping ke model
      return list.map((e) => BlogList.fromJson(e)).toList();
    } else {
      throw Exception("Gagal mengambil data Blog");
    }
  }

   Future<List<ReportList>> fetchReportList() async {
    final url = Uri.parse(baseUrl);

    final res = await http.get(url);

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);

      // ambil listnya → JSON key = "amiibo"
      final list = data["reports"] as List;

      // mapping ke model
      return list.map((e) => ReportList.fromJson(e)).toList();
    } else {
      throw Exception("Gagal mengambil data report");
    }
  }
}
