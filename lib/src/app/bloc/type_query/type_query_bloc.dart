import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:leaderboard_app/src/app/util/dummy_data.dart';

part 'type_query_bloc.freezed.dart';

@freezed
class TypeQueryEvent with _$TypeQueryEvent {
  const factory TypeQueryEvent.fetch() = _Fetch;
}

@freezed
class TypeQueryState with _$TypeQueryState {
  const factory TypeQueryState.initial() = _Initial;
  const factory TypeQueryState.loading() = _Loading;
  const factory TypeQueryState.loaded(List<String> type) = _Loaded;
  const factory TypeQueryState.error(String message) = _Error;
}

class TypeQueryBloc extends Bloc<TypeQueryEvent, TypeQueryState> {
  TypeQueryBloc() : super(const TypeQueryState.initial()) {
    on<_Fetch>((event, emit) async {
      emit(const TypeQueryState.loading());
      await Future.delayed(const Duration(seconds: 1));
      emit(TypeQueryState.loaded(typeList));
    });
  }
}
