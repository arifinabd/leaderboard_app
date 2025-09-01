import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:leaderboard_app/src/app/bloc/city_query/city_query_bloc.dart';
import 'package:leaderboard_app/src/app/bloc/sport_query/sport_query_bloc.dart';
import 'package:leaderboard_app/src/app/bloc/type_query/type_query_bloc.dart';
import 'package:leaderboard_app/src/app/bloc/user_login_query/user_login_query_bloc.dart';
import 'package:leaderboard_app/src/app/bloc/user_query/user_query_bloc.dart';
import 'package:leaderboard_app/src/app/model/user.dart';
import 'package:leaderboard_app/src/app/util/show_buttom_sheet.dart';
import 'package:leaderboard_app/src/app/view/page/user_dashboard/widget/podium.dart';
import 'package:leaderboard_app/src/app/view/widget/animated_background.dart';
import 'package:leaderboard_app/src/app/view/widget/drop_down.dart';

class UserDashboardPage extends StatefulWidget {
  const UserDashboardPage._();

  static Widget prepare() {
    return MultiBlocProvider(
      providers: [
        BlocProvider<UserQueryBloc>(
          create: (_) => UserQueryBloc()..add(const UserQueryEvent.fetch()),
        ),
        BlocProvider<CityQueryBloc>(
          create: (_) => CityQueryBloc()..add(const CityQueryEvent.fetch()),
        ),
        BlocProvider<SportQueryBloc>(
          create: (_) => SportQueryBloc()..add(const SportQueryEvent.fetch()),
        ),
        BlocProvider<TypeQueryBloc>(
          create: (_) => TypeQueryBloc()..add(const TypeQueryEvent.fetch()),
        ),
        BlocProvider<UserLoginQueryBloc>(
          create: (_) =>
              UserLoginQueryBloc()..add(const UserLoginQueryEvent.fetch()),
        ),
      ],
      child: const UserDashboardPage._(),
    );
  }

  @override
  State<UserDashboardPage> createState() => _UserDashboardPageState();
}

class _UserDashboardPageState extends State<UserDashboardPage> {
  String selectedSport = "Tenis Meja";
  String selectedType = "Tunggal";
  String selectedCity = "Surabaya";
  final List<User> top3 = [];

  @override
  Widget build(BuildContext context) {
    // final top3 = userList.take(3).toList();
    return Scaffold(
      backgroundColor: const Color(0xFF7B61FF),
      appBar: AppBar(
        backgroundColor: const Color(0xFF7B61FF),
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back_ios_rounded, color: Colors.white),
        ),
        centerTitle: true,
        title: const Text(
          "Summer 2025",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: const [
          Icon(Icons.help_outline, color: Colors.white),
          SizedBox(width: 12),
        ],
      ),
      body: BlocBuilder<UserQueryBloc, UserQueryState>(
        builder: (context, state) {
          return BackgroundPage(
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                children: [
                  const SizedBox(height: 12),
                  // Dropdown filters
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      BlocBuilder<SportQueryBloc, SportQueryState>(
                        builder: (context, state) {
                          return DropDownWidget<String>(
                            items: state.maybeWhen(
                              orElse: List<String>.empty,
                              loaded: (sports) => sports,
                            ),
                            initialValue: selectedSport,
                            onChanged: (newValue) {
                              setState(() {
                                selectedSport = newValue!;
                              });
                            },
                          );
                        },
                      ),
                      const SizedBox(width: 12),
                      BlocBuilder<TypeQueryBloc, TypeQueryState>(
                        builder: (context, state) {
                          return DropDownWidget<String>(
                            items: state.maybeWhen(
                              orElse: List<String>.empty,
                              loaded: (type) => type,
                            ),
                            initialValue: selectedType,
                            onChanged: (newValue) {
                              setState(() {
                                selectedType = newValue!;
                              });
                            },
                          );
                        },
                      ),
                      const SizedBox(width: 12),
                      BlocBuilder<CityQueryBloc, CityQueryState>(
                        builder: (context, state) {
                          return DropDownWidget<String>(
                            items: state.maybeWhen(
                              orElse: List<String>.empty,
                              loaded: (city) => city,
                            ),
                            initialValue: selectedCity,
                            onChanged: (newValue) {
                              setState(() {
                                selectedCity = newValue!;
                              });
                            },
                          );
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // User card
                  BlocBuilder<UserLoginQueryBloc, UserLoginQueryState>(
                    builder: (context, state) {
                      return state.maybeWhen(
                        orElse: () => SizedBox.shrink(),
                        loading: () => const CircularProgressIndicator(),
                        loaded: (user) {
                          final data = user[0];
                          return Stack(
                            children: [
                              Container(
                                margin: const EdgeInsets.only(top: 60),
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF6A4DFF),
                                  // borderRadius: BorderRadius.circular(12),
                                  borderRadius: const BorderRadius.only(
                                    bottomLeft: Radius.circular(12),
                                    bottomRight: Radius.circular(12),
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    SizedBox(height: 10),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            "Kamu ada di peringkat #${data.rank}, bagikan yuk!",
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ),
                                        Icon(
                                          Icons.share,
                                          color: Colors.white,
                                          size: 14,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        CircleAvatar(
                                          radius: 22,
                                          backgroundImage: NetworkImage(
                                            data.image,
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                data.name,
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 16,
                                                ),
                                              ),
                                              Text(
                                                data.username,
                                                style: TextStyle(
                                                  color: Colors.grey,
                                                  fontSize: 13,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Container(
                                          margin: const EdgeInsets.only(top: 8),
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 4,
                                          ),
                                          decoration: BoxDecoration(
                                            color: const Color(0xFF7B61FF),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          child: Text(
                                            "${data.points} Pts",
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          );
                        },
                      );
                    },
                  ),

                  const SizedBox(height: 12),
                  state.maybeWhen(
                    orElse: () => const SizedBox.shrink(),
                    loading: () =>
                        const Center(child: CircularProgressIndicator()),
                    loaded: (users) => _buildPodium(users.take(3).toList()),
                  ),
                  const SizedBox(height: 20),
                  state.maybeWhen(
                    orElse: () => const SizedBox.shrink(),
                    loading: () =>
                        const Center(child: CircularProgressIndicator()),
                    loaded: (users) => Center(
                      child: ElevatedButton(
                        onPressed: () {
                          showParticipant(context: context, userList: users);
                        },
                        child: const Text("Show Participant"),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildPodium(List<User> top3) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        PodiumWidget(user: top3[1], rank: 2, height: 100),
        PodiumWidget(user: top3[0], rank: 1, height: 140),
        PodiumWidget(user: top3[2], rank: 3, height: 80),
      ],
    );
  }

  Future<String?> showParticipant({
    required List<User> userList,
    required BuildContext context,
  }) async {
    return await showSheet<String>(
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

                  itemCount: userList.length,
                  itemBuilder: (context, index) {
                    final player = userList[index];
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundImage: NetworkImage(player.image),
                      ),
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
                            color: player.trend == Trend.up
                                ? Colors.green
                                : Colors.red,
                          ),
                        ],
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
