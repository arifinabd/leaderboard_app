import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:leaderboard_app/src/app/bloc/user_ganda_query/user_ganda_query_bloc.dart';
import 'package:leaderboard_app/src/app/bloc/user_login_query/user_login_query_bloc.dart';

class CardUserLogin extends StatefulWidget {
  const CardUserLogin._({required this.type, super.key});

  static Widget prepare({required String type, Key? key}) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<UserLoginQueryBloc>(create: (_) => UserLoginQueryBloc()),
        BlocProvider<UserGandaQueryBloc>(create: (_) => UserGandaQueryBloc()),
      ],
      child: CardUserLogin._(type: type, key: key),
    );
  }

  final String type;

  @override
  State<CardUserLogin> createState() => _CardUserLoginState();
}

class _CardUserLoginState extends State<CardUserLogin> {
  @override
  void initState() {
    super.initState();
    if (widget.type == "Tunggal") {
      context.read<UserLoginQueryBloc>().add(const UserLoginQueryEvent.fetch());
    } else {
      context.read<UserGandaQueryBloc>().add(const UserGandaQueryEvent.fetch());
    }
  }

  @override
  Widget build(BuildContext context) {
    return widget.type == "Ganda"
        ? BlocBuilder<UserGandaQueryBloc, UserGandaQueryState>(
            builder: (context, state) {
              return state.maybeWhen(
                loading: () => const Center(child: CircularProgressIndicator()),
                loaded: (users) => _buildGanda(users[0]),
                orElse: () => const SizedBox.shrink(),
              );
            },
          )
        : BlocBuilder<UserLoginQueryBloc, UserLoginQueryState>(
            builder: (context, state) {
              return state.maybeWhen(
                loading: () => const Center(child: CircularProgressIndicator()),
                loaded: (users) => _buildTunggal(users[0]),
                orElse: () => const SizedBox.shrink(),
              );
            },
          );
  }

  Widget _buildHeader(int rank) {
    return Container(
      margin: const EdgeInsets.only(top: 60),
      padding: const EdgeInsets.all(12),
      decoration: const BoxDecoration(
        color: Color(0xFF6A4DFF),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(12),
          bottomRight: Radius.circular(12),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              "Kamu ada di peringkat #$rank, bagikan yuk!",
              style: const TextStyle(color: Colors.white, fontSize: 12),
            ),
          ),
          const Icon(Icons.share, color: Colors.white, size: 14),
        ],
      ),
    );
  }

  Widget _buildCardContent({
    required Widget avatar,
    required String title,
    required String subtitle,
    required int points,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          avatar,
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.grey, fontSize: 13),
                ),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.only(top: 8),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFF7B61FF),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              "$points Pts",
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTunggal(dynamic data) {
    return Stack(
      children: [
        _buildHeader(data.rank),
        _buildCardContent(
          avatar: CircleAvatar(
            radius: 22,
            backgroundImage: NetworkImage(data.image),
          ),
          title: data.name,
          subtitle: data.username,
          points: data.points,
        ),
      ],
    );
  }

  Widget _buildGanda(dynamic data) {
    return Stack(
      children: [
        _buildHeader(data.rank),
        _buildCardContent(
          avatar: Wrap(
            children: List.generate(2, (index) {
              final imageUrl = index == 0 ? data.imageOne : data.imageTwo;
              return Transform.translate(
                offset: Offset(-20.0 * index, 0),
                child: CircleAvatar(
                  radius: 22,
                  backgroundImage: NetworkImage(imageUrl),
                ),
              );
            }),
          ),
          title: "${data.nameOne} / ${data.nameTwo}",
          subtitle: "${data.usernameOne} / ${data.usernameTwo}",
          points: data.points,
        ),
      ],
    );
  }
}
