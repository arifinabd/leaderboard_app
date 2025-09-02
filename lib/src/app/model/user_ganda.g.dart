// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_ganda.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserGandaImpl _$$UserGandaImplFromJson(Map<String, dynamic> json) =>
    _$UserGandaImpl(
      rank: (json['rank'] as num).toInt(),
      nameOne: json['name_one'] as String,
      nameTwo: json['name_two'] as String,
      usernameOne: json['username_one'] as String,
      usernameTwo: json['username_two'] as String,
      imageOne: json['image_one'] as String,
      imageTwo: json['image_two'] as String,
      points: (json['points'] as num).toInt(),
      trend: _trendFromString(json['trend'] as String),
    );

Map<String, dynamic> _$$UserGandaImplToJson(_$UserGandaImpl instance) =>
    <String, dynamic>{
      'rank': instance.rank,
      'name_one': instance.nameOne,
      'name_two': instance.nameTwo,
      'username_one': instance.usernameOne,
      'username_two': instance.usernameTwo,
      'image_one': instance.imageOne,
      'image_two': instance.imageTwo,
      'points': instance.points,
      'trend': _$TrendEnumMap[instance.trend]!,
    };

const _$TrendEnumMap = {
  Trend.up: 'up',
  Trend.empty: 'empty',
  Trend.down: 'down',
};
