class BlogList {
  final String count;
  final String next;
  final String previous;
  final String results;
  final String id;
  final String title;
  final String authors;
  final String name;
  final String socials;
  final String url;
  final String imageUrl;
  final String newsSite;
  final String summary;
  final String publishedAt;
  final String updatedAt;
  final String featured;
  final String launches;
  final String events;

  BlogList({
    required this.count,
    required this.next,
    required this.previous,
    required this.results,
    required this.id,
    required this.title,
    required this.authors,
    required this.name,
    required this.socials,
    required this.url,
    required this.imageUrl,
    required this.newsSite,
    required this.summary,
    required this.publishedAt,
    required this.updatedAt,
    required this.featured,
    required this.launches,
    required this.events,
  });

   factory BlogList.fromJson(Map<String, dynamic> json) => BlogList(
    count: json['count'] ?? '',
    next: json['next'] ?? '',
    previous: json['previous'] ?? '',
    results: json['results'] ?? '',
    id: json['id'] ?? '',
    title: json['tittle'] ?? '',
    authors: json['authors'] ?? '',
    name: json['name'] ?? '',
    socials: json['socials'] ?? '',
    url: json['url'] ?? '',
    imageUrl: json['imageUrl'] ?? '',
    newsSite: json['newsSite'] ?? '',
    summary: json['summary'] ?? '',
    publishedAt: json['publishedAt'] ?? '',
    updatedAt: json['updatedAt'] ?? '',
    featured: json['featured'] ?? '',
    launches: json['launches'] ?? '',
    events: json['events'] ?? '',
    );
}
