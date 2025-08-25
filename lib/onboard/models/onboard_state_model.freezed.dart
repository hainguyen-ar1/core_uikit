// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target

part of 'onboard_state_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$OnBoardState {
  int get page => throw _privateConstructorUsedError;
  bool get isLastPage => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $OnBoardStateCopyWith<OnBoardState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OnBoardStateCopyWith<$Res> {
  factory $OnBoardStateCopyWith(
          OnBoardState value, $Res Function(OnBoardState) then) =
      _$OnBoardStateCopyWithImpl<$Res, OnBoardState>;
  @useResult
  $Res call({int page, bool isLastPage});
}

/// @nodoc
class _$OnBoardStateCopyWithImpl<$Res, $Val extends OnBoardState>
    implements $OnBoardStateCopyWith<$Res> {
  _$OnBoardStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = null,
    Object? isLastPage = null,
  }) {
    return _then(_value.copyWith(
      page: null == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int,
      isLastPage: null == isLastPage
          ? _value.isLastPage
          : isLastPage // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$_OnBoardStateCopyWith<$Res>
    implements $OnBoardStateCopyWith<$Res> {
  factory _$$_OnBoardStateCopyWith(
          _$_OnBoardState value, $Res Function(_$_OnBoardState) then) =
      __$$_OnBoardStateCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int page, bool isLastPage});
}

/// @nodoc
class __$$_OnBoardStateCopyWithImpl<$Res>
    extends _$OnBoardStateCopyWithImpl<$Res, _$_OnBoardState>
    implements _$$_OnBoardStateCopyWith<$Res> {
  __$$_OnBoardStateCopyWithImpl(
      _$_OnBoardState _value, $Res Function(_$_OnBoardState) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = null,
    Object? isLastPage = null,
  }) {
    return _then(_$_OnBoardState(
      page: null == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int,
      isLastPage: null == isLastPage
          ? _value.isLastPage
          : isLastPage // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$_OnBoardState implements _OnBoardState {
  const _$_OnBoardState({this.page = 0, this.isLastPage = false});

  @override
  @JsonKey()
  final int page;
  @override
  @JsonKey()
  final bool isLastPage;

  @override
  String toString() {
    return 'OnBoardState(page: $page, isLastPage: $isLastPage)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_OnBoardState &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.isLastPage, isLastPage) ||
                other.isLastPage == isLastPage));
  }

  @override
  int get hashCode => Object.hash(runtimeType, page, isLastPage);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_OnBoardStateCopyWith<_$_OnBoardState> get copyWith =>
      __$$_OnBoardStateCopyWithImpl<_$_OnBoardState>(this, _$identity);
}

abstract class _OnBoardState implements OnBoardState {
  const factory _OnBoardState({final int page, final bool isLastPage}) =
      _$_OnBoardState;

  @override
  int get page;
  @override
  bool get isLastPage;
  @override
  @JsonKey(ignore: true)
  _$$_OnBoardStateCopyWith<_$_OnBoardState> get copyWith =>
      throw _privateConstructorUsedError;
}
