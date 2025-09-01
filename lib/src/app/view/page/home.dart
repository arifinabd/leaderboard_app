import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:leaderboard_app/src/app/bloc/city_query/city_query_bloc.dart';
import 'package:leaderboard_app/src/app/bloc/sport_query/sport_query_bloc.dart';
import 'package:leaderboard_app/src/app/util/dummy_data.dart';
import 'package:leaderboard_app/src/app/view/page/user_dashboard/user_dashboard.dart';
import 'package:leaderboard_app/src/app/view/widget/drop_down.dart';

class HomePage extends StatefulWidget {
  const HomePage._({super.key});

  static Widget prepare() {
    return MultiBlocProvider(
      providers: [
        BlocProvider<CityQueryBloc>(
          create: (_) => CityQueryBloc()..add(const CityQueryEvent.fetch()),
        ),
        BlocProvider<SportQueryBloc>(
          create: (_) => SportQueryBloc()..add(const SportQueryEvent.fetch()),
        ),
      ],
      child: const HomePage._(),
    );
  }

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String selectedSport = "Mini Soccer";
  String selectedCity = "Surabaya";

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 16),
        Row(
          children: [
            BlocBuilder<SportQueryBloc, SportQueryState>(
              builder: (context, state) {
                return DropDownWidget<String>(
                  items: state.maybeWhen(
                    orElse: List<String>.empty,
                    loaded: (sport) => sport,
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
        const SizedBox(height: 80),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white24,
          ),
          child: const Icon(
            Icons.insert_drive_file,
            size: 80,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 24),
        const Text(
          "Leaderboard belum tersedia",
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          "Jadilah yang pertama untuk memulai\npertandingan dan raih posisi terbaikmu!",
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white70, fontSize: 14),
        ),
        const SizedBox(height: 24),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: const Color(0xFF7B61FF),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) {
                  return UserDashboardPage.prepare();
                  // return LeaderboardSinglePodiumPage();
                  // return const SlidingUpPanelExample();
                },
              ),
            );
          },
          child: const Text(
            "Mulai Tanding",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}
