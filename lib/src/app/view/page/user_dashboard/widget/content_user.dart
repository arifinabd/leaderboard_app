import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:leaderboard_app/src/app/bloc/user_ganda_list_query/user_ganda_list_query_bloc.dart';
import 'package:leaderboard_app/src/app/bloc/user_ganda_query/user_ganda_query_bloc.dart';
import 'package:leaderboard_app/src/app/bloc/user_query/user_query_bloc.dart';
import 'package:leaderboard_app/src/app/model/user.dart';
import 'package:leaderboard_app/src/app/model/user_ganda.dart' as TrendGanda;
import 'package:leaderboard_app/src/app/util/show_bottom_sheet.dart';
import 'package:leaderboard_app/src/app/view/page/user_dashboard/widget/podium.dart';
import 'package:leaderboard_app/src/app/view/page/user_dashboard/widget/tile_participant.dart';

class ContentUser extends StatefulWidget {
  const ContentUser._({required this.type, super.key});

  static Widget prepare({required String type, Key? key}) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<UserQueryBloc>(create: (_) => UserQueryBloc()),
        BlocProvider<UserGandaListQueryBloc>(create: (_) => UserGandaListQueryBloc()),
      ],
      child: ContentUser._(key: key, type: type),
    );
  }

  final String type;

  @override
  State<ContentUser> createState() => _ContentUserState();
}

class _ContentUserState extends State<ContentUser>
    with TickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
    if (widget.type == "Ganda") {
      context.read<UserGandaListQueryBloc>().add(const UserGandaListQueryEvent.fetch());
    } else {
      context.read<UserQueryBloc>().add(const UserQueryEvent.fetch());
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.type == "Ganda") {
      return BlocBuilder<UserGandaListQueryBloc, UserGandaListQueryState>(
        builder: (context, state) {
          return Column(
            children: [
              state.maybeWhen(
                orElse: () => const SizedBox.shrink(),
                loading: () => const Center(child: CircularProgressIndicator()),
                loaded: (users) {
                  if (users.length < 3) {
                    return const SizedBox(height: 140);
                  }
                  return _buildPodiumGanda(users.take(3).toList());
                },
              ),
              const SizedBox(height: 100),
              state.maybeWhen(
                orElse: () => const SizedBox.shrink(),
                loading: () => const Center(child: CircularProgressIndicator()),
                loaded: (users) => Center(
                  child: ElevatedButton(
                    onPressed: () {
                      showParticipantGanda(
                        context: context,
                        userSingleList: users,
                      );
                    },
                    child: const Text("Show Participant"),
                  ),
                ),
              ),
            ],
          );
        },
      );
    } else {
      return BlocBuilder<UserQueryBloc, UserQueryState>(
        builder: (context, state) {
          return Column(
            children: [
              state.maybeWhen(
                orElse: () => const SizedBox.shrink(),
                loading: () => const Center(child: CircularProgressIndicator()),
                loaded: (users) {
                  if (users.length < 3) {
                    return const SizedBox(height: 140);
                  }
                  return _buildPodium(users.take(3).toList());
                },
              ),
              const SizedBox(height: 100),
              state.maybeWhen(
                orElse: () => const SizedBox.shrink(),
                loading: () => const Center(child: CircularProgressIndicator()),
                loaded: (users) => Center(
                  child: ElevatedButton(
                    onPressed: () {
                      showParticipant(context: context, userSingleList: users);
                    },
                    child: const Text("Show Participant"),
                  ),
                ),
              ),
            ],
          );
        },
      );
    }
  }

  Widget _buildPodium(List<User> top3) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        PodiumWidget(
          image: CircleAvatar(
            radius: 28,
            backgroundImage: NetworkImage(top3[1].image),
          ),
          userName: top3[1].name,
          userPoints: top3[1].points,
          userRank: top3[1].rank,
          height: 120,
          rank: 2,
        ),
        PodiumWidget(
          image: CircleAvatar(
            radius: 28,
            backgroundImage: NetworkImage(top3[0].image),
          ),
          userName: top3[0].name,
          userPoints: top3[0].points,
          userRank: top3[0].rank,
          rank: 1,
          height: 140,
        ),
        PodiumWidget(
          image: CircleAvatar(
            radius: 28,
            backgroundImage: NetworkImage(top3[2].image),
          ),
          userName: top3[2].name,
          userPoints: top3[2].points,
          userRank: top3[2].rank,
          rank: 3,
          height: 80,
        ),
      ],
    );
  }

  Widget _buildPodiumGanda(List<TrendGanda.UserGanda> top3) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        PodiumWidget(
          image: Wrap(
            children: List.generate(2, (index) {
              final imageUrl = index == 0 ? top3[1].imageOne : top3[1].imageTwo;
              return Transform.translate(
                offset: Offset(-20.0 * index, 0),
                child: CircleAvatar(
                  radius: 22,
                  backgroundImage: NetworkImage(imageUrl),
                ),
              );
            }),
          ),
          userName: '${top3[1].nameOne} / ${top3[1].nameTwo}',
          userPoints: top3[1].points,
          userRank: top3[1].rank,
          height: 120,
          rank: 2,
        ),
        PodiumWidget(
          image: Wrap(
            children: List.generate(2, (index) {
              final imageUrl = index == 0 ? top3[0].imageOne : top3[0].imageTwo;
              return Transform.translate(
                offset: Offset(-20.0 * index, 0),
                child: CircleAvatar(
                  radius: 22,
                  backgroundImage: NetworkImage(imageUrl),
                ),
              );
            }),
          ),
          userName: '${top3[0].nameOne} / ${top3[0].nameTwo}',
          userPoints: top3[0].points,
          userRank: top3[0].rank,
          rank: 1,
          height: 140,
        ),
        PodiumWidget(
          image: Wrap(
            children: List.generate(2, (index) {
              final imageUrl = index == 0 ? top3[2].imageOne : top3[2].imageTwo;
              return Transform.translate(
                offset: Offset(-20.0 * index, 0),
                child: CircleAvatar(
                  radius: 22,
                  backgroundImage: NetworkImage(imageUrl),
                ),
              );
            }),
          ),
          userName: '${top3[2].nameOne} / ${top3[2].nameTwo}',
          userPoints: top3[2].points,
          userRank: top3[2].rank,
          rank: 3,
          height: 80,
        ),
      ],
    );
  }

  Future<String?> showParticipant({
    required List<User> userSingleList,
    required BuildContext context,
  }) async {
    return await showSheet<String>(
      vsync: this,
      context: context,
      child: Container(
        height: MediaQuery.of(context).size.height * 0.5,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(50),
            topRight: Radius.circular(50),
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),

                  itemCount: userSingleList.length,
                  itemBuilder: (context, index) {
                    final player = userSingleList[index];
                    return ParticipantTile(
                      image: CircleAvatar(
                        backgroundImage: NetworkImage(player.image),
                      ),
                      name: player.name,
                      username: player.username,
                      points: player.points,
                      iconTrend: Icon(
                        player.trend == Trend.up
                            ? Icons.arrow_drop_up
                            : Icons.arrow_drop_down,
                        color: player.trend == Trend.up
                            ? Colors.green
                            : Colors.red,
                      ),
                    );
                  },
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 7),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<String?> showParticipantGanda({
    required List<TrendGanda.UserGanda> userSingleList,
    required BuildContext context,
  }) async {
    return await showSheet<String>(
      vsync: this,
      context: context,
      child: Container(
        height: MediaQuery.of(context).size.height * 0.5,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(50),
            topRight: Radius.circular(50),
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),

                  itemCount: userSingleList.length,
                  itemBuilder: (context, index) {
                    final player = userSingleList[index];
                    return ParticipantTile(
                      image: Wrap(
                        children: List.generate(2, (index) {
                          final imageUrl = index == 0
                              ? player.imageOne
                              : player.imageTwo;
                          return Transform.translate(
                            offset: Offset(-20.0 * index, 0),
                            child: CircleAvatar(
                              radius: 22,
                              backgroundImage: NetworkImage(imageUrl),
                            ),
                          );
                        }),
                      ),
                      name: '${player.nameOne} / ${player.nameTwo}',
                      username: '${player.usernameOne} / ${player.usernameTwo}',
                      points: player.points,
                      iconTrend: Icon(
                        player.trend == TrendGanda.Trend.up
                            ? Icons.arrow_drop_up
                            : Icons.arrow_drop_down,
                        color: player.trend == TrendGanda.Trend.up
                            ? Colors.green
                            : Colors.red,
                      ),
                    );
                  },
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 7),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
