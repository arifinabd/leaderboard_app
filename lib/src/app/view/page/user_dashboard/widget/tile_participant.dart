import 'package:flutter/material.dart';
import 'package:leaderboard_app/src/app/model/user.dart';

class ParticipantTile extends StatelessWidget {
  const ParticipantTile({
    required this.image,
    required this.name,
    required this.username,
    required this.points,
    required this.iconTrend,
    super.key,
  });

  final Widget image;
  final String name;
  final String username;
  final int points;
  final Widget iconTrend;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: image,
      title: Text(name),
      subtitle: Text(username),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "$points Pts",
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(width: 6),
          iconTrend
        ],
      ),
    );
  }
}
