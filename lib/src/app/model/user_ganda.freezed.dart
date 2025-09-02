// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_ganda.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

UserGanda _$UserGandaFromJson(Map<String, dynamic> json) {
  return _UserGanda.fromJson(json);
}

/// @nodoc
mixin _$UserGanda {
  int get rank => throw _privateConstructorUsedError;
  @JsonKey(name: 'name_one')
  String get nameOne => throw _privateConstructorUsedError;
  @JsonKey(name: 'name_two')
  String get nameTwo => throw _privateConstructorUsedError;
  @JsonKey(name: 'username_one')
  String get usernameOne => throw _privateConstructorUsedError;
  @JsonKey(name: 'username_two')
  String get usernameTwo => throw _privateConstructorUsedError;
  @JsonKey(name: 'image_one')
  String get imageOne => throw _privateConstructorUsedError;
  @JsonKey(name: 'image_two')
  String get imageTwo => throw _privateConstructorUsedError;
  int get points => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _trendFromString)
  Trend get trend => throw _privateConstructorUsedError;

  /// Serializes this UserGanda to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserGanda
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserGandaCopyWith<UserGanda> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserGandaCopyWith<$Res> {
  factory $UserGandaCopyWith(UserGanda value, $Res Function(UserGanda) then) =
      _$UserGandaCopyWithImpl<$Res, UserGanda>;
  @useResult
  $Res call({
    int rank,
    @JsonKey(name: 'name_one') String nameOne,
    @JsonKey(name: 'name_two') String nameTwo,
    @JsonKey(name: 'username_one') String usernameOne,
    @JsonKey(name: 'username_two') String usernameTwo,
    @JsonKey(name: 'image_one') String imageOne,
    @JsonKey(name: 'image_two') String imageTwo,
    int points,
    @JsonKey(fromJson: _trendFromString) Trend trend,
  });
}

/// @nodoc
class _$UserGandaCopyWithImpl<$Res, $Val extends UserGanda>
    implements $UserGandaCopyWith<$Res> {
  _$UserGandaCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserGanda
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rank = null,
    Object? nameOne = null,
    Object? nameTwo = null,
    Object? usernameOne = null,
    Object? usernameTwo = null,
    Object? imageOne = null,
    Object? imageTwo = null,
    Object? points = null,
    Object? trend = null,
  }) {
    return _then(
      _value.copyWith(
            rank: null == rank
                ? _value.rank
                : rank // ignore: cast_nullable_to_non_nullable
                      as int,
            nameOne: null == nameOne
                ? _value.nameOne
                : nameOne // ignore: cast_nullable_to_non_nullable
                      as String,
            nameTwo: null == nameTwo
                ? _value.nameTwo
                : nameTwo // ignore: cast_nullable_to_non_nullable
                      as String,
            usernameOne: null == usernameOne
                ? _value.usernameOne
                : usernameOne // ignore: cast_nullable_to_non_nullable
                      as String,
            usernameTwo: null == usernameTwo
                ? _value.usernameTwo
                : usernameTwo // ignore: cast_nullable_to_non_nullable
                      as String,
            imageOne: null == imageOne
                ? _value.imageOne
                : imageOne // ignore: cast_nullable_to_non_nullable
                      as String,
            imageTwo: null == imageTwo
                ? _value.imageTwo
                : imageTwo // ignore: cast_nullable_to_non_nullable
                      as String,
            points: null == points
                ? _value.points
                : points // ignore: cast_nullable_to_non_nullable
                      as int,
            trend: null == trend
                ? _value.trend
                : trend // ignore: cast_nullable_to_non_nullable
                      as Trend,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$UserGandaImplCopyWith<$Res>
    implements $UserGandaCopyWith<$Res> {
  factory _$$UserGandaImplCopyWith(
    _$UserGandaImpl value,
    $Res Function(_$UserGandaImpl) then,
  ) = __$$UserGandaImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int rank,
    @JsonKey(name: 'name_one') String nameOne,
    @JsonKey(name: 'name_two') String nameTwo,
    @JsonKey(name: 'username_one') String usernameOne,
    @JsonKey(name: 'username_two') String usernameTwo,
    @JsonKey(name: 'image_one') String imageOne,
    @JsonKey(name: 'image_two') String imageTwo,
    int points,
    @JsonKey(fromJson: _trendFromString) Trend trend,
  });
}

/// @nodoc
class __$$UserGandaImplCopyWithImpl<$Res>
    extends _$UserGandaCopyWithImpl<$Res, _$UserGandaImpl>
    implements _$$UserGandaImplCopyWith<$Res> {
  __$$UserGandaImplCopyWithImpl(
    _$UserGandaImpl _value,
    $Res Function(_$UserGandaImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UserGanda
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rank = null,
    Object? nameOne = null,
    Object? nameTwo = null,
    Object? usernameOne = null,
    Object? usernameTwo = null,
    Object? imageOne = null,
    Object? imageTwo = null,
    Object? points = null,
    Object? trend = null,
  }) {
    return _then(
      _$UserGandaImpl(
        rank: null == rank
            ? _value.rank
            : rank // ignore: cast_nullable_to_non_nullable
                  as int,
        nameOne: null == nameOne
            ? _value.nameOne
            : nameOne // ignore: cast_nullable_to_non_nullable
                  as String,
        nameTwo: null == nameTwo
            ? _value.nameTwo
            : nameTwo // ignore: cast_nullable_to_non_nullable
                  as String,
        usernameOne: null == usernameOne
            ? _value.usernameOne
            : usernameOne // ignore: cast_nullable_to_non_nullable
                  as String,
        usernameTwo: null == usernameTwo
            ? _value.usernameTwo
            : usernameTwo // ignore: cast_nullable_to_non_nullable
                  as String,
        imageOne: null == imageOne
            ? _value.imageOne
            : imageOne // ignore: cast_nullable_to_non_nullable
                  as String,
        imageTwo: null == imageTwo
            ? _value.imageTwo
            : imageTwo // ignore: cast_nullable_to_non_nullable
                  as String,
        points: null == points
            ? _value.points
            : points // ignore: cast_nullable_to_non_nullable
                  as int,
        trend: null == trend
            ? _value.trend
            : trend // ignore: cast_nullable_to_non_nullable
                  as Trend,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UserGandaImpl extends _UserGanda {
  const _$UserGandaImpl({
    required this.rank,
    @JsonKey(name: 'name_one') required this.nameOne,
    @JsonKey(name: 'name_two') required this.nameTwo,
    @JsonKey(name: 'username_one') required this.usernameOne,
    @JsonKey(name: 'username_two') required this.usernameTwo,
    @JsonKey(name: 'image_one') required this.imageOne,
    @JsonKey(name: 'image_two') required this.imageTwo,
    required this.points,
    @JsonKey(fromJson: _trendFromString) required this.trend,
  }) : super._();

  factory _$UserGandaImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserGandaImplFromJson(json);

  @override
  final int rank;
  @override
  @JsonKey(name: 'name_one')
  final String nameOne;
  @override
  @JsonKey(name: 'name_two')
  final String nameTwo;
  @override
  @JsonKey(name: 'username_one')
  final String usernameOne;
  @override
  @JsonKey(name: 'username_two')
  final String usernameTwo;
  @override
  @JsonKey(name: 'image_one')
  final String imageOne;
  @override
  @JsonKey(name: 'image_two')
  final String imageTwo;
  @override
  final int points;
  @override
  @JsonKey(fromJson: _trendFromString)
  final Trend trend;

  @override
  String toString() {
    return 'UserGanda(rank: $rank, nameOne: $nameOne, nameTwo: $nameTwo, usernameOne: $usernameOne, usernameTwo: $usernameTwo, imageOne: $imageOne, imageTwo: $imageTwo, points: $points, trend: $trend)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserGandaImpl &&
            (identical(other.rank, rank) || other.rank == rank) &&
            (identical(other.nameOne, nameOne) || other.nameOne == nameOne) &&
            (identical(other.nameTwo, nameTwo) || other.nameTwo == nameTwo) &&
            (identical(other.usernameOne, usernameOne) ||
                other.usernameOne == usernameOne) &&
            (identical(other.usernameTwo, usernameTwo) ||
                other.usernameTwo == usernameTwo) &&
            (identical(other.imageOne, imageOne) ||
                other.imageOne == imageOne) &&
            (identical(other.imageTwo, imageTwo) ||
                other.imageTwo == imageTwo) &&
            (identical(other.points, points) || other.points == points) &&
            (identical(other.trend, trend) || other.trend == trend));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    rank,
    nameOne,
    nameTwo,
    usernameOne,
    usernameTwo,
    imageOne,
    imageTwo,
    points,
    trend,
  );

  /// Create a copy of UserGanda
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserGandaImplCopyWith<_$UserGandaImpl> get copyWith =>
      __$$UserGandaImplCopyWithImpl<_$UserGandaImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserGandaImplToJson(this);
  }
}

abstract class _UserGanda extends UserGanda {
  const factory _UserGanda({
    required final int rank,
    @JsonKey(name: 'name_one') required final String nameOne,
    @JsonKey(name: 'name_two') required final String nameTwo,
    @JsonKey(name: 'username_one') required final String usernameOne,
    @JsonKey(name: 'username_two') required final String usernameTwo,
    @JsonKey(name: 'image_one') required final String imageOne,
    @JsonKey(name: 'image_two') required final String imageTwo,
    required final int points,
    @JsonKey(fromJson: _trendFromString) required final Trend trend,
  }) = _$UserGandaImpl;
  const _UserGanda._() : super._();

  factory _UserGanda.fromJson(Map<String, dynamic> json) =
      _$UserGandaImpl.fromJson;

  @override
  int get rank;
  @override
  @JsonKey(name: 'name_one')
  String get nameOne;
  @override
  @JsonKey(name: 'name_two')
  String get nameTwo;
  @override
  @JsonKey(name: 'username_one')
  String get usernameOne;
  @override
  @JsonKey(name: 'username_two')
  String get usernameTwo;
  @override
  @JsonKey(name: 'image_one')
  String get imageOne;
  @override
  @JsonKey(name: 'image_two')
  String get imageTwo;
  @override
  int get points;
  @override
  @JsonKey(fromJson: _trendFromString)
  Trend get trend;

  /// Create a copy of UserGanda
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserGandaImplCopyWith<_$UserGandaImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
