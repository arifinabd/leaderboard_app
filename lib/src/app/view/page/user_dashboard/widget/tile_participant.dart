import 'package:flutter/material.dart';
import 'package:leaderboard_app/src/app/model/user.dart';

class ParticipantTile extends StatelessWidget {
  const ParticipantTile({required this.player, super.key});

  final User player;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(backgroundImage: NetworkImage(player.image)),
      title: Text(player.name),
      subtitle: Text(player.name),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "${player.points} Pts",
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(width: 6),
          Icon(
            player.trend == Trend.up
                ? Icons.arrow_drop_up
                : Icons.arrow_drop_down,
            color: player.trend == Trend.up ? Colors.green : Colors.red,
          ),
        ],
      ),
    );
  }
}
