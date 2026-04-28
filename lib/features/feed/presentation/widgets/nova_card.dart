import 'package:flutter/material.dart';
import 'package:bharatnova/features/feed/presentation/model/post_model.dart';

class NovaCard extends StatelessWidget {
  final PostModel post;
  const NovaCard({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(post.title ?? ""),
      subtitle: Text(
        post.selftext ?? "",
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      leading: const Icon(Icons.auto_awesome),
    );
  }
}