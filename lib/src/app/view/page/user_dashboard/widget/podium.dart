import 'package:flutter/material.dart';
import 'package:leaderboard_app/src/app/model/user.dart';

class PodiumWidget extends StatelessWidget {
  const PodiumWidget({
    required this.user,
    required this.rank,
    required this.height,
    super.key,
  });

  final User user;
  final int rank;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(radius: 28, backgroundImage: NetworkImage(user.image)),
        const SizedBox(height: 4),
        Text(user.name, style: const TextStyle(color: Colors.white)),
        Text(
          "${user.points} Pts",
          style: const TextStyle(color: Colors.white, fontSize: 12),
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
            "$rank",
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
