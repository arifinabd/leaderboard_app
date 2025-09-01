import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.freezed.dart';
part 'user.g.dart';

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
class User with _$User {
  const factory User({
    required int rank,
    required String name,
    required String username,
    required int points,
    required String image,
    @JsonKey(fromJson: _trendFromString) required Trend trend,
  }) = _User;

  const User._();

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}

