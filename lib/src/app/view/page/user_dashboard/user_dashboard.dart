import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:leaderboard_app/src/app/bloc/city_query/city_query_bloc.dart';
import 'package:leaderboard_app/src/app/bloc/sport_query/sport_query_bloc.dart';
import 'package:leaderboard_app/src/app/bloc/type_query/type_query_bloc.dart';
import 'package:leaderboard_app/src/app/bloc/user_ganda_query/user_ganda_query_bloc.dart';
import 'package:leaderboard_app/src/app/bloc/user_login_query/user_login_query_bloc.dart';
import 'package:leaderboard_app/src/app/bloc/user_query/user_query_bloc.dart';
import 'package:leaderboard_app/src/app/model/user.dart';
import 'package:leaderboard_app/src/app/util/show_bottom_sheet.dart';
import 'package:leaderboard_app/src/app/view/page/user_dashboard/widget/card_user_login.dart';
import 'package:leaderboard_app/src/app/view/page/user_dashboard/widget/content_user.dart';
import 'package:leaderboard_app/src/app/view/page/user_dashboard/widget/filter_summer.dart';
import 'package:leaderboard_app/src/app/view/page/user_dashboard/widget/show_info.dart';
import 'package:leaderboard_app/src/app/view/widget/animated_background.dart';
import 'package:leaderboard_app/src/app/view/widget/drop_down.dart';

class UserDashboardPage extends StatefulWidget {
  const UserDashboardPage._();

  static Widget prepare() {
    return MultiBlocProvider(
      providers: [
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
        title: InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: () => showFilterSumer(context: context),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFF7B61FF),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Summer 2025",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.arrow_drop_down_circle, color: Colors.white),
              ],
            ),
          ),
        ),
        actions: [
          InkWell(
            child: Icon(Icons.help_outline, color: Colors.white),
            onTap: () => showInfo(context: context),
          ),
          SizedBox(width: 12),
        ],
      ),
      body: BackgroundPage(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            children: [
              const SizedBox(height: 12),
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
              CardUserLogin.prepare(type: selectedType, key: Key(selectedType)),
              const SizedBox(height: 12),
              ContentUser.prepare(type: selectedType, key: Key(selectedType)),
            ],
          ),
        ),
      ),
    );
  }

  Future<String?> showFilterSumer({required BuildContext context}) async {
    return await showSheet<String>(
      vsync: this,
      context: context,
      child: FilterSummer(),
    );
  }

  Future<String?> showInfo({required BuildContext context}) async {
    return await showSheet<String>(
      vsync: this,
      context: context,
      child: ShowInfo(),
    );
  }
}
