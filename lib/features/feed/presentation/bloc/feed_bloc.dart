import 'package:bharatnova/core/feed_type.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'feed_events.dart';
import 'feed_states.dart';
import 'feed_repository.dart';
import 'package:bharatnova/features/feed/presentation/model/post_model.dart';

class FeedBloc extends Bloc<FeedEvent, FeedState> {
  final FeedRepository repository;

  bool isFetching = false;
  bool hasReachedMax = false;

  int page = 1;
  FeedType currentType = FeedType.post;

  List<PostModel> posts = [];

  FeedBloc(this.repository) : super(FeedInitial()) {
    on<FetchPosts>(_fetch);
    on<LoadMorePosts>(_loadMore);
    on<RefreshPosts>(_refresh);
  }

 Future<void> _fetch(FetchPosts event, Emitter<FeedState> emit) async {
  try {
    emit(FeedLoading()); // ✅ always show loader

    currentType = event.type;
    page = 1;
    hasReachedMax = false;

    final response = await repository.fetchPosts(
      page: page,
      type: currentType,
    );

    posts = response.posts;

    page = response.nextPage ?? page;
    hasReachedMax = response.nextPage == null;

    emit(FeedLoaded(List.from(posts), hasReachedMax: hasReachedMax));
  } catch (e) {
    emit(FeedError(e.toString()));
  }
}
  
Future<void> _loadMore(LoadMorePosts event, Emitter<FeedState> emit) async {
  if (isFetching || hasReachedMax) return;

  isFetching = true;

  try {
    emit(FeedLoaded(List.from(posts), hasReachedMax: false));

    final response = await repository.fetchPosts(
      page: page,
      type: currentType,
    );

    if (response.posts.isEmpty) {
      hasReachedMax = true;
    } else {
      posts.addAll(response.posts);
      page = response.nextPage ?? page;
    }

    emit(FeedLoaded(List.from(posts), hasReachedMax: hasReachedMax));
  } catch (e) {
    emit(FeedError(e.toString()));
  } finally {
    isFetching = false;
  }
}
  
  Future<void> _refresh(RefreshPosts event, Emitter<FeedState> emit) async {
  try {
    page = 1;
    hasReachedMax = false;

    final response = await repository.fetchPosts(
      page: page,
      type: currentType,
    );

    posts = response.posts;

    if (response.nextPage != null) {
      page = response.nextPage!;
    } else {
      hasReachedMax = true;
    }

    emit(FeedLoaded(List.from(posts), hasReachedMax: hasReachedMax));

  } catch (e) {
    emit(FeedError(e.toString()));
  }
}
}