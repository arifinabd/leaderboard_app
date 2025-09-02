import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:leaderboard_app/src/app/model/user_ganda.dart';
import 'package:leaderboard_app/src/app/util/dummy_data.dart';

part 'user_ganda_query_bloc.freezed.dart';

@freezed
class UserGandaQueryEvent with _$UserGandaQueryEvent {
  const factory UserGandaQueryEvent.fetch() = _Fetch;
}

@freezed
class UserGandaQueryState with _$UserGandaQueryState {
  const factory UserGandaQueryState.initial() = _Initial;
  const factory UserGandaQueryState.loading() = _Loading;
  const factory UserGandaQueryState.loaded(List<UserGanda> userGanda) = _Loaded;
  const factory UserGandaQueryState.error(String message) = _Error;
}

class UserGandaQueryBloc
    extends Bloc<UserGandaQueryEvent, UserGandaQueryState> {
  UserGandaQueryBloc() : super(const UserGandaQueryState.initial()) {
    on<_Fetch>((event, emit) async {
      emit(const UserGandaQueryState.loading());
      await Future.delayed(const Duration(seconds: 1));
      List<UserGanda> dataUser = [];

      final data = userGanda as List;

      for (final data in data) {
        dataUser.add(UserGanda.fromJson(data as Map<String, dynamic>));
      }
      emit(UserGandaQueryState.loaded(dataUser));
    });
  }
}
