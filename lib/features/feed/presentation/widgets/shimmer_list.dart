import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerList extends StatelessWidget {
  final int count;
  const ShimmerList({super.key, this.count = 5});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true, 
      physics: const NeverScrollableScrollPhysics(), 
      itemCount: count,
      separatorBuilder: (_, __) =>
          const Divider(height: 1, color: Color(0xFFEEEEEE)),
      itemBuilder: (_, __) => const ShimmerCard(),
    );
  }
}

class ShimmerCard extends StatelessWidget {
  const ShimmerCard();

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade200,
      highlightColor: Colors.grey.shade100,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const CircleAvatar(radius: 20, backgroundColor: Colors.white),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _box(120, 13),
                    const SizedBox(height: 5),
                    _box(80, 11),
                  ],
                ),
                const Spacer(),
                _box(30, 11),
              ],
            ),
            const SizedBox(height: 10),
            _box(double.infinity, 13),
            const SizedBox(height: 6),
            _box(double.infinity, 13),
            const SizedBox(height: 6),
            _box(200, 13),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              height: 200,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _box(50, 14),
                const SizedBox(width: 20),
                _box(50, 14),
                const Spacer(),
                _box(40, 14),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _box(double width, double height) => Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(4),
        ),
      );
}

// News shimmer 

class NewsShimmerList extends StatelessWidget {
  final int count;
  const NewsShimmerList({super.key, this.count = 5});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      itemCount: count,
      separatorBuilder: (_, __) =>
          const Divider(height: 1, color: Color(0xFFEEEEEE)),
      itemBuilder: (_, __) => const _NewsShimmerCard(),
    );
  }
}

class _NewsShimmerCard extends StatelessWidget {
  const _NewsShimmerCard();

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade200,
      highlightColor: Colors.grey.shade100,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _box(double.infinity, 13),
                  const SizedBox(height: 6),
                  _box(double.infinity, 13),
                  const SizedBox(height: 6),
                  _box(160, 13),
                  const SizedBox(height: 10),
                  _box(100, 11),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Container(
              width: 90,
              height: 80,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(6),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _box(double width, double height) => Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(4),
        ),
      );
}