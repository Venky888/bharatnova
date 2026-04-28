import 'package:bharatnova/core/helper_methods.dart';
import 'package:bharatnova/core/feed_type.dart';
import 'package:bharatnova/features/feed/presentation/model/post_model.dart';
import 'package:dio/dio.dart';

class FeedResponse {
  final List<PostModel> posts;
  final int? nextPage;

  FeedResponse({
    required this.posts,
    required this.nextPage,
  });
}

class FeedRepository {
  final Dio dio;

  FeedRepository(this.dio);

 Future<FeedResponse> fetchPosts({
  required int page,
  required FeedType type,
}) async {
  try {
    final query = getQueryFromType(type);

    final response = await dio.get(
      "https://newsapi.org/v2/top-headlines",
      queryParameters: {
        "q": query, 
        "apiKey": "155dc9fbbd62410f918196a0c7fb3431",
        "pageSize": 10,
        "page": page,
      },
    );
   // print("API CALLED.................");

    if (response.statusCode != 200 ||
        response.data['status'] != 'ok') {
      return FeedResponse(posts: [], nextPage: null);
    }

    final List articles = response.data['articles'] ?? [];

    final posts = articles
        .map<PostModel>((e) => PostModel.fromNewsApi(e))
        .toList();

    final nextPage = posts.isEmpty ? null : page + 1;

    return FeedResponse(posts: posts, nextPage: nextPage);
  } catch (e) {
    return FeedResponse(posts: [], nextPage: null);
  }
}}