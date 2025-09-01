import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:leaderboard_app/src/app/util/dummy_data.dart';

part 'sport_query_bloc.freezed.dart';

@freezed
class SportQueryEvent with _$SportQueryEvent {
  const factory SportQueryEvent.fetch() = _Fetch;
}

@freezed
class SportQueryState with _$SportQueryState {
  const factory SportQueryState.initial() = _Initial;
  const factory SportQueryState.loading() = _Loading;
  const factory SportQueryState.loaded(List<String> sports) = _Loaded;
  const factory SportQueryState.error(String message) = _Error;
}

class SportQueryBloc extends Bloc<SportQueryEvent, SportQueryState> {
  SportQueryBloc() : super(const SportQueryState.initial()) {
    on<_Fetch>((event, emit) async {
      emit(const SportQueryState.loading());
      await Future.delayed(const Duration(seconds: 1));
      emit(SportQueryState.loaded(sportList));
    });
  }
}
