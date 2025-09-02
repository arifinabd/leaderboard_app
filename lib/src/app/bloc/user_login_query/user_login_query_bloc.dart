import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:leaderboard_app/src/app/model/user.dart';
import 'package:leaderboard_app/src/app/util/dummy_data.dart';

part 'user_login_query_bloc.freezed.dart';

@freezed
class UserLoginQueryEvent with _$UserLoginQueryEvent {
  const factory UserLoginQueryEvent.fetch() = _Fetch;
}

@freezed
class UserLoginQueryState with _$UserLoginQueryState {
  const factory UserLoginQueryState.initial() = _Initial;
  const factory UserLoginQueryState.loading() = _Loading;
  const factory UserLoginQueryState.loaded(List<User> user) = _Loaded;
  const factory UserLoginQueryState.error(String message) = _Error;
}

class UserLoginQueryBloc
    extends Bloc<UserLoginQueryEvent, UserLoginQueryState> {
  UserLoginQueryBloc() : super(const UserLoginQueryState.initial()) {
    on<_Fetch>((event, emit) async {
      emit(const UserLoginQueryState.loading());
      await Future.delayed(const Duration(seconds: 1));
      List<User> dataUser = [];

      final data = userSingle as List;

      for (final data in data) {
        dataUser.add(User.fromJson(data as Map<String, dynamic>));
      }
      emit(UserLoginQueryState.loaded(dataUser));
    });
  }
}
