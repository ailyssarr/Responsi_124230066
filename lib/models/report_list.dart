class ReportList {
  final String id;
  final String title;
  final String authors;
  final String url;
  final String imageUrl;
  final String newsSite;
  final String summary;
  final String updatedAt;

  ReportList({
    required this.id,
    required this.title,
    required this.authors,
    required this.url,
    required this.imageUrl,
    required this.newsSite,
    required this.summary,
    required this.updatedAt,
  });

  factory ReportList.fromJson(Map<String, dynamic> json) => ReportList(
    id: json['id'] ?? '',
    title: json['title'] ?? '',
    authors: json['authors'] ?? '',
    url: json['url'] ?? '',
    imageUrl: json['imageUrl'] ?? '',
    newsSite: json['newsSite'] ?? '',
    summary: json['summary'] ?? '',
    updatedAt: json['updateAt'] ?? '',
  );
}
