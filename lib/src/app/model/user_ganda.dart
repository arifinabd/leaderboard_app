import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_ganda.freezed.dart';
part 'user_ganda.g.dart';

enum Trend {
  up('up', 'UP', Colors.green),
  empty('', '', Colors.transparent),
  down('down', 'DOWN', Colors.red);

  const Trend(this.id, this.label, this.color);

  final String id;
  final String label;
  final Color color;
}

Trend _trendFromString(String id) {
  if (id == Trend.up.id) return Trend.up;
  if (id == Trend.down.id) return Trend.down;
  return Trend.empty;
}

@freezed
class UserGanda with _$UserGanda {
  const factory UserGanda({
    required int rank,
    @JsonKey(name: 'name_one') required String nameOne,
    @JsonKey(name: 'name_two') required String nameTwo,
    @JsonKey(name: 'username_one') required String usernameOne,
    @JsonKey(name: 'username_two') required String usernameTwo,
    @JsonKey(name: 'image_one') required String imageOne,
    @JsonKey(name: 'image_two') required String imageTwo,
    required int points,
    @JsonKey(fromJson: _trendFromString) required Trend trend,
  }) = _UserGanda;

  const UserGanda._();

  factory UserGanda.fromJson(Map<String, dynamic> json) => _$UserGandaFromJson(json);
}

