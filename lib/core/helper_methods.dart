import 'package:bharatnova/core/feed_type.dart';

String getQueryFromType(FeedType type) {
  switch (type) {
    case FeedType.post:
      return "us";
    case FeedType.nova:
      return "in";
    case FeedType.news:
      return "uk";
    case FeedType.article:
      return "us";
  }
}
