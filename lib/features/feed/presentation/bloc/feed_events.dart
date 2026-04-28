import 'package:bharatnova/core/feed_type.dart';

abstract class FeedEvent {}

class FetchPosts extends FeedEvent {
  final FeedType type;

  FetchPosts(this.type);
}

class LoadMorePosts extends FeedEvent {}

class RefreshPosts extends FeedEvent {}
