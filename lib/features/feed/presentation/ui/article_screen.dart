import 'package:bharatnova/features/feed/presentation/bloc/feed_bloc.dart';
import 'package:bharatnova/features/feed/presentation/bloc/feed_events.dart';
import 'package:bharatnova/features/feed/presentation/bloc/feed_repository.dart';
import 'package:bharatnova/features/feed/presentation/bloc/feed_states.dart';
import 'package:bharatnova/features/feed/presentation/widgets/post_card.dart';
import 'package:bharatnova/features/feed/presentation/widgets/shimmer_list.dart';
import 'package:bharatnova/core/feed_type.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ArticleScreen extends StatefulWidget {
  const ArticleScreen({super.key});

  @override
  State<ArticleScreen> createState() => _ArticleScreenState();
}

class _ArticleScreenState extends State<ArticleScreen> {
  final ScrollController _scrollController = ScrollController();
  late final FeedBloc _feedBloc;

  @override
  void initState() {
    super.initState();

    _feedBloc = FeedBloc(FeedRepository(Dio()));

    _feedBloc.add(FetchPosts(FeedType.article));

    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;

    if (_feedBloc.isFetching || _feedBloc.hasReachedMax) return;

    final position = _scrollController.position;

    if (position.pixels >= position.maxScrollExtent - 200) {
      _feedBloc.add(LoadMorePosts());
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _feedBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _feedBloc,
      child: BlocBuilder<FeedBloc, FeedState>(
        builder: (context, state) {

          if (state is FeedLoading) {
            return const SingleChildScrollView(child: ShimmerList());
          }

          if (state is FeedError) {
            return Center(child: Text(state.message));
          }

          if (state is FeedLoaded) {
            return RefreshIndicator(
              onRefresh: () async {
             
                _feedBloc.add(RefreshPosts());
              },
              child: ListView.builder(
                controller: _scrollController,

                itemCount: state.posts.length +
                    (state.hasReachedMax ? 0 : 1),

                itemBuilder: (context, index) {
                  if (index == state.posts.length) {
                    return const Padding(
                      padding: EdgeInsets.all(16),
                      child: Center(
                        child: CircularProgressIndicator(),
                      ),
                    );
                  }

                  return PostCard(post: state.posts[index]);
                },
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}