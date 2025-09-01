import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:leaderboard_app/src/app/util/dummy_data.dart';

part 'city_query_bloc.freezed.dart';

@freezed
class CityQueryEvent with _$CityQueryEvent {
  const factory CityQueryEvent.fetch() = _Fetch;
}

@freezed
class CityQueryState with _$CityQueryState {
  const factory CityQueryState.initial() = _Initial;
  const factory CityQueryState.loading() = _Loading;
  const factory CityQueryState.loaded(List<String> cities) = _Loaded;
  const factory CityQueryState.error(String message) = _Error;
}

class CityQueryBloc extends Bloc<CityQueryEvent, CityQueryState> {
  CityQueryBloc() : super(const CityQueryState.initial()) {
    on<_Fetch>((event, emit) async {
      emit(const CityQueryState.loading());
      await Future.delayed(const Duration(seconds: 1));
      emit(CityQueryState.loaded(cityList));
    });
  }
}
