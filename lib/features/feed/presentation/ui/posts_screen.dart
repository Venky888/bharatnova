import 'package:bharatnova/core/feed_type.dart';
import 'package:bharatnova/features/feed/presentation/bloc/feed_bloc.dart';
import 'package:bharatnova/features/feed/presentation/bloc/feed_events.dart';
import 'package:bharatnova/features/feed/presentation/bloc/feed_states.dart';
import 'package:bharatnova/features/feed/presentation/widgets/post_card.dart';
import 'package:bharatnova/features/feed/presentation/widgets/shimmer_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PostsScreen extends StatefulWidget {
  const PostsScreen({super.key});

  @override
  State<PostsScreen> createState() => _PostsScreenState();
}

class _PostsScreenState extends State<PostsScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    _scrollController.addListener(_onScroll);

    WidgetsBinding.instance.addPostFrameCallback((_) {
    context.read<FeedBloc>().add(FetchPosts( FeedType.post));
  });
  }

  void _onScroll() {
  if (!_scrollController.hasClients) return;

  final bloc = context.read<FeedBloc>();

  if (bloc.isFetching || bloc.hasReachedMax) return;

  final maxScroll = _scrollController.position.maxScrollExtent;
  final currentScroll = _scrollController.offset;

  if (currentScroll >= maxScroll - 200) { 
    bloc.add(LoadMorePosts());
  }
}

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FeedBloc, FeedState>(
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
              context.read<FeedBloc>().add(RefreshPosts());

              await context.read<FeedBloc>().stream.firstWhere(
                    (state) => state is FeedLoaded,
                  );
            },
            child: ListView.builder(
              controller: _scrollController,
              itemCount: state.posts.length + 1,
              itemBuilder: (context, index) {
                if (index == state.posts.length) {
                  return state.hasReachedMax
                      ? const SizedBox()
                      : const Padding(
                          padding: EdgeInsets.all(16),
                          child: Center(
                            child: CircularProgressIndicator(),
                          ),
                        );
                }

                final post = state.posts[index];

                if (post.error != null) {
                  return Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(post.error!),
                  );
                }

                return PostCard(post: post);
              },
            ),
          );
        }

        return const SizedBox();
      },
    );
  }
}