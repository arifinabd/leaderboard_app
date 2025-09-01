// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserImpl _$$UserImplFromJson(Map<String, dynamic> json) => _$UserImpl(
  rank: (json['rank'] as num).toInt(),
  name: json['name'] as String,
  username: json['username'] as String,
  points: (json['points'] as num).toInt(),
  image: json['image'] as String,
  trend: _trendFromString(json['trend'] as String),
);

Map<String, dynamic> _$$UserImplToJson(_$UserImpl instance) =>
    <String, dynamic>{
      'rank': instance.rank,
      'name': instance.name,
      'username': instance.username,
      'points': instance.points,
      'image': instance.image,
      'trend': _$TrendEnumMap[instance.trend]!,
    };

const _$TrendEnumMap = {
  Trend.up: 'up',
  Trend.empty: 'empty',
  Trend.down: 'down',
};
