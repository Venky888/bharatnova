import 'package:bharatnova/features/feed/presentation/model/post_model.dart';

abstract class FeedState {}

class FeedInitial extends FeedState {}

class FeedLoading extends FeedState {}

class FeedLoaded extends FeedState {
  final List<PostModel> posts;
  final bool hasReachedMax;

  FeedLoaded(this.posts, {this.hasReachedMax = false});
}

class FeedError extends FeedState {
  final String message;

  FeedError(this.message);
}