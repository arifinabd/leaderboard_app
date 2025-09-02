import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:leaderboard_app/src/app/bloc/user_login_query/user_login_query_bloc.dart';

class CardUserLogin extends StatelessWidget {
  const CardUserLogin({super.key});

  static Widget prepare() {
    return MultiBlocProvider(
      providers: [
        BlocProvider<UserLoginQueryBloc>(
          create: (_) =>
              UserLoginQueryBloc()..add(const UserLoginQueryEvent.fetch()),
        ),
      ],
      child: const CardUserLogin(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserLoginQueryBloc, UserLoginQueryState>(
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
                          Icon(Icons.share, color: Colors.white, size: 14),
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
                            backgroundImage: NetworkImage(data.image),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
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
                              borderRadius: BorderRadius.circular(8),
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
    );
  }
}
