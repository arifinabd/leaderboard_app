import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:leaderboard_app/src/app/model/user.dart';
import 'package:leaderboard_app/src/app/util/dummy_data.dart';

part 'user_query_bloc.freezed.dart';

@freezed
class UserQueryEvent with _$UserQueryEvent {
  const factory UserQueryEvent.fetch() = _Fetch;
}

@freezed
class UserQueryState with _$UserQueryState {
  const factory UserQueryState.initial() = _Initial;
  const factory UserQueryState.loading() = _Loading;
  const factory UserQueryState.loaded(List<User> users) = _Loaded;
  const factory UserQueryState.error(String message) = _Error;
}

class UserQueryBloc extends Bloc<UserQueryEvent, UserQueryState> {
  UserQueryBloc() : super(const UserQueryState.initial()) {
    on<_Fetch>((event, emit) async {
      emit(const UserQueryState.loading());
      await Future.delayed(const Duration(seconds: 1));
      List<User> dataUser = [];

      final data = userSingleList as List;

      for (final data in data) {
        dataUser.add(User.fromJson(data as Map<String, dynamic>));
      }
      emit(UserQueryState.loaded(dataUser));
    });
  }
}
