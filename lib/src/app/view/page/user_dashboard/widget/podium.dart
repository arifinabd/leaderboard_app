import 'package:flutter/material.dart';
import 'package:leaderboard_app/src/app/model/user.dart';

class PodiumWidget extends StatelessWidget {
  const PodiumWidget({
    required this.image,
    required this.userName,
    required this.userPoints,
    required this.userRank,
    required this.rank,
    required this.height,
    super.key,
  });

  final Widget image;
  final String userName;
  final int userPoints;
  final int userRank;
  final int rank;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        image,
        const SizedBox(height: 4),
        Text(
          userName,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        Container(
          margin: const EdgeInsets.only(top: 8),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            "$userPoints Pts",
            style: const TextStyle(
              color: Color(0xFF7B61FF),
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 6),
        Container(
          width: 100,
          height: height,
          decoration: BoxDecoration(
            color: const Color(0xFF5B44CC),
            borderRadius: BorderRadius.circular(8),
          ),
          alignment: Alignment.topCenter,
          child: Text(
            userRank.toString(),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 50,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
