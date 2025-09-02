import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:leaderboard_app/src/app/model/user_ganda.dart';
import 'package:leaderboard_app/src/app/util/dummy_data.dart';

part 'user_ganda_list_query_bloc.freezed.dart';

@freezed
class UserGandaListQueryEvent with _$UserGandaListQueryEvent {
  const factory UserGandaListQueryEvent.fetch() = _Fetch;
}

@freezed
class UserGandaListQueryState with _$UserGandaListQueryState {
  const factory UserGandaListQueryState.initial() = _Initial;
  const factory UserGandaListQueryState.loading() = _Loading;
  const factory UserGandaListQueryState.loaded(List<UserGanda> userGanda) = _Loaded;
  const factory UserGandaListQueryState.error(String message) = _Error;
}

class UserGandaListQueryBloc
    extends Bloc<UserGandaListQueryEvent, UserGandaListQueryState> {
  UserGandaListQueryBloc() : super(const UserGandaListQueryState.initial()) {
    on<_Fetch>((event, emit) async {
      emit(const UserGandaListQueryState.loading());
      await Future.delayed(const Duration(seconds: 1));
      List<UserGanda> dataUser = [];

      final data = userGandaList as List;

      for (final data in data) {
        dataUser.add(UserGanda.fromJson(data as Map<String, dynamic>));
      }
      emit(UserGandaListQueryState.loaded(dataUser));
    });
  }
}
