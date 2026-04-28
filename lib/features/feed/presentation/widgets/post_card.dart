

import 'package:bharatnova/features/feed/presentation/widgets/shimmer_list.dart';
import 'package:bharatnova/features/feed/presentation/model/post_model.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class PostCard extends StatelessWidget {
  final PostModel post;
  const PostCard({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    final hasImage = post.images.isNotEmpty;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFEEEEEE), width: 1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if ((post.score ?? 0) % 5 == 0)
            Padding(
              padding: const EdgeInsets.only(left: 16, bottom: 8),
              child: Row(
                children: [
                  const Icon(Icons.repeat, size: 14, color: Colors.black38),
                  const SizedBox(width: 8),
                  Text(
                    "You Reposted",
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.black38,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

          Row(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    CircleAvatar(
      radius: 20,
      backgroundColor: Colors.grey.shade300,
      child: const Icon(Icons.person, color: Colors.white),
    ),
    const SizedBox(width: 12),

    Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  post.author ?? "Unknown",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),

              const SizedBox(width: 4),

              const Icon(Icons.verified, size: 16, color: Color(0xFF000080)),

              const SizedBox(width: 6),

              Text(
                _formatTime(post.createdUtc),
                style: const TextStyle(color: Colors.black38, fontSize: 13),
              ),

              const SizedBox(width: 8),

              const Icon(Icons.more_vert, size: 20),
            ],
          ),

          Text(
            "@${(post.author ?? 'user').toLowerCase().replaceAll(' ', '_')}",
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: Colors.black38, fontSize: 13),
          ),

          Row(
            children: [
              const Icon(Icons.location_on, size: 12, color: Colors.black38),
              const SizedBox(width: 2),
              Text(
                post.location ?? "India",
                style: const TextStyle(color: Colors.black38, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    ),
  ],
),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: _description(post.selftext ?? post.title ?? ""),
          ),

     
          if (hasImage)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Stack(
                  children: [
                    CachedNetworkImage(
                      imageUrl: post.images.first,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => ShimmerCard(),
                      errorWidget: (context, url, error) => Container(
                        height: 200,
                        color: Colors.grey.shade100,
                        child: const Icon(Icons.broken_image),
                      ),
                    ),

                    Positioned(
                      top: 10,
                      right: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.6),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          "1/${post.images.length}",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _action(Icons.favorite_border, _format(post.ups)),
                _action(Icons.chat_bubble_outline, _format(post.numComments)),
                _action(Icons.repeat, _format(post.score)),
                _action(
                  Icons.remove_red_eye_outlined,
                  _format((post.score ?? 0) * 10),
                ),
                _action(
                  Icons.bookmark_border,
                  "",
                ), 
                const Row(
                  children: [
                    Icon(Icons.share_outlined, size: 18, color: Colors.black38),
                    SizedBox(width: 4),
                    Text(
                      "Share",
                      style: TextStyle(fontSize: 13, color: Colors.black38),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _description(String text) {

    bool isLong = text.length > 150;
    return RichText(
      text: TextSpan(
        style: const TextStyle(
          fontSize: 14.5,
          color: Color(0xFF333333),
          height: 1.4,
          letterSpacing: 0.2,
        ),
        children: [
TextSpan(
  text: text.length > 150 ? text.substring(0, 150) : text,
),
          if (isLong)
            const TextSpan(
              text: "...Read More",
              style: TextStyle(
                color: Color(0xFF000080), 
                fontWeight: FontWeight.bold,
                decoration: TextDecoration.none,
              ),
            ),
        ],
      ),
    );
  }

  Widget _action(IconData icon, String value) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.black38),
        const SizedBox(width: 4),
        if (value.isNotEmpty)
          Text(
            value,
            style: const TextStyle(color: Colors.black38, fontSize: 13),
          ),
      ],
    );
  }

  String _format(int? val) {
    if (val == null || val == 0) return "";
    return val.toString();
  }

  String _formatTime(int? utc) {
    if (utc == null) return "";
    return "1d"; 
  }
}
