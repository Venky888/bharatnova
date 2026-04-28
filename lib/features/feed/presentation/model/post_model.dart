class PostModel {
  final String? id;
  final String? title;
  final String? author;
  final String? selftext;
  final String? url;

  final List<String> images; 
  final String? location;

  final int? createdUtc;
  final int? ups;
  final int? numComments;
  final int? score;
  final String? error;

  const PostModel({
    this.id,
    this.title,
    this.author,
    this.selftext,
    this.url,
    this.images = const [],
    this.location,
    this.createdUtc,
    this.ups,
    this.numComments,
    this.score,
    this.error,
  });

  factory PostModel.fromNewsApi(Map<String, dynamic> json) {
    final image = json['urlToImage'];

    
    List<String> imageList = [];
    if (image != null &&
        image is String &&
        image.isNotEmpty &&
        image.startsWith("http")) {
      imageList = [image]; 
    }

    /// ✅ SAFE DATE PARSE
    int? created;
    try {
      created = DateTime.parse(json['publishedAt'])
              .millisecondsSinceEpoch ~/
          1000;
    } catch (_) {
      created = null;
    }

    return PostModel(
      id: json['url'] ?? "",
      title: json['title'] ?? "",
      author: json['author'] ?? "News",
      selftext: json['description'] ?? "",
      url: json['url'],

      images: imageList,

      location: "Mumbai, India", 

      createdUtc: created,


      ups: (json['popularity'] ?? 200),
      numComments: 50,
      score: 80,
    );
  }
}