import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:leaderboard_app/src/app/bloc/city_query/city_query_bloc.dart';
import 'package:leaderboard_app/src/app/bloc/sport_query/sport_query_bloc.dart';
import 'package:leaderboard_app/src/app/bloc/type_query/type_query_bloc.dart';
import 'package:leaderboard_app/src/app/bloc/user_login_query/user_login_query_bloc.dart';
import 'package:leaderboard_app/src/app/bloc/user_query/user_query_bloc.dart';
import 'package:leaderboard_app/src/app/model/user.dart';
import 'package:leaderboard_app/src/app/util/show_bottom_sheet.dart';
import 'package:leaderboard_app/src/app/view/page/user_dashboard/widget/card_user_login.dart';
import 'package:leaderboard_app/src/app/view/page/user_dashboard/widget/podium.dart';
import 'package:leaderboard_app/src/app/view/page/user_dashboard/widget/tile_participant.dart';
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
      ],
      child: const UserDashboardPage._(),
    );
  }

  @override
  State<UserDashboardPage> createState() => _UserDashboardPageState();
}

class _UserDashboardPageState extends State<UserDashboardPage>
    with TickerProviderStateMixin {
  String selectedSport = "Tenis Meja";
  String selectedType = "Tunggal";
  String selectedCity = "Surabaya";
  final List<User> top3 = [];

  @override
  Widget build(BuildContext context) {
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
                  CardUserLogin.prepare(
                    type: selectedType,
                    key: Key(selectedType),
                  ),
                  const SizedBox(height: 12),
                  Column(
                    children: [
                      state.maybeWhen(
                        orElse: () => const SizedBox.shrink(),
                        loading: () =>
                            const Center(child: CircularProgressIndicator()),
                        loaded: (users) => _buildPodium(users.take(3).toList()),
                      ),
                      const SizedBox(height: 100),
                      state.maybeWhen(
                        orElse: () => const SizedBox.shrink(),
                        loading: () =>
                            const Center(child: CircularProgressIndicator()),
                        loaded: (users) => Center(
                          child: ElevatedButton(
                            onPressed: () {
                              showParticipant(
                                context: context,
                                userSingleList: users,
                              );
                            },
                            child: const Text("Show Participant"),
                          ),
                        ),
                      ),
                    ],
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
                    return ParticipantTile(player: player);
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
