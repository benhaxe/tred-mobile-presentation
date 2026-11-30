// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ui_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$UiState<T> {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(T value) data,
    required TResult Function() loading,
    required TResult Function() none,
    required TResult Function(String? message, VoidCallback? retry) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(T value)? data,
    TResult? Function()? loading,
    TResult? Function()? none,
    TResult? Function(String? message, VoidCallback? retry)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(T value)? data,
    TResult Function()? loading,
    TResult Function()? none,
    TResult Function(String? message, VoidCallback? retry)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(UiData<T> value) data,
    required TResult Function(UiLoading<T> value) loading,
    required TResult Function(UiNone<T> value) none,
    required TResult Function(UiError<T> value) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(UiData<T> value)? data,
    TResult? Function(UiLoading<T> value)? loading,
    TResult? Function(UiNone<T> value)? none,
    TResult? Function(UiError<T> value)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(UiData<T> value)? data,
    TResult Function(UiLoading<T> value)? loading,
    TResult Function(UiNone<T> value)? none,
    TResult Function(UiError<T> value)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UiStateCopyWith<T, $Res> {
  factory $UiStateCopyWith(UiState<T> value, $Res Function(UiState<T>) then) =
      _$UiStateCopyWithImpl<T, $Res, UiState<T>>;
}

/// @nodoc
class _$UiStateCopyWithImpl<T, $Res, $Val extends UiState<T>>
    implements $UiStateCopyWith<T, $Res> {
  _$UiStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UiState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$UiDataImplCopyWith<T, $Res> {
  factory _$$UiDataImplCopyWith(
          _$UiDataImpl<T> value, $Res Function(_$UiDataImpl<T>) then) =
      __$$UiDataImplCopyWithImpl<T, $Res>;
  @useResult
  $Res call({T value});
}

/// @nodoc
class __$$UiDataImplCopyWithImpl<T, $Res>
    extends _$UiStateCopyWithImpl<T, $Res, _$UiDataImpl<T>>
    implements _$$UiDataImplCopyWith<T, $Res> {
  __$$UiDataImplCopyWithImpl(
      _$UiDataImpl<T> _value, $Res Function(_$UiDataImpl<T>) _then)
      : super(_value, _then);

  /// Create a copy of UiState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = freezed,
  }) {
    return _then(_$UiDataImpl<T>(
      freezed == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as T,
    ));
  }
}

/// @nodoc

class _$UiDataImpl<T> with DiagnosticableTreeMixin implements UiData<T> {
  const _$UiDataImpl(this.value);

  @override
  final T value;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'UiState<$T>.data(value: $value)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'UiState<$T>.data'))
      ..add(DiagnosticsProperty('value', value));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UiDataImpl<T> &&
            const DeepCollectionEquality().equals(other.value, value));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(value));

  /// Create a copy of UiState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UiDataImplCopyWith<T, _$UiDataImpl<T>> get copyWith =>
      __$$UiDataImplCopyWithImpl<T, _$UiDataImpl<T>>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(T value) data,
    required TResult Function() loading,
    required TResult Function() none,
    required TResult Function(String? message, VoidCallback? retry) error,
  }) {
    return data(value);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(T value)? data,
    TResult? Function()? loading,
    TResult? Function()? none,
    TResult? Function(String? message, VoidCallback? retry)? error,
  }) {
    return data?.call(value);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(T value)? data,
    TResult Function()? loading,
    TResult Function()? none,
    TResult Function(String? message, VoidCallback? retry)? error,
    required TResult orElse(),
  }) {
    if (data != null) {
      return data(value);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(UiData<T> value) data,
    required TResult Function(UiLoading<T> value) loading,
    required TResult Function(UiNone<T> value) none,
    required TResult Function(UiError<T> value) error,
  }) {
    return data(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(UiData<T> value)? data,
    TResult? Function(UiLoading<T> value)? loading,
    TResult? Function(UiNone<T> value)? none,
    TResult? Function(UiError<T> value)? error,
  }) {
    return data?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(UiData<T> value)? data,
    TResult Function(UiLoading<T> value)? loading,
    TResult Function(UiNone<T> value)? none,
    TResult Function(UiError<T> value)? error,
    required TResult orElse(),
  }) {
    if (data != null) {
      return data(this);
    }
    return orElse();
  }
}

abstract class UiData<T> implements UiState<T> {
  const factory UiData(final T value) = _$UiDataImpl<T>;

  T get value;

  /// Create a copy of UiState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UiDataImplCopyWith<T, _$UiDataImpl<T>> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UiLoadingImplCopyWith<T, $Res> {
  factory _$$UiLoadingImplCopyWith(
          _$UiLoadingImpl<T> value, $Res Function(_$UiLoadingImpl<T>) then) =
      __$$UiLoadingImplCopyWithImpl<T, $Res>;
}

/// @nodoc
class __$$UiLoadingImplCopyWithImpl<T, $Res>
    extends _$UiStateCopyWithImpl<T, $Res, _$UiLoadingImpl<T>>
    implements _$$UiLoadingImplCopyWith<T, $Res> {
  __$$UiLoadingImplCopyWithImpl(
      _$UiLoadingImpl<T> _value, $Res Function(_$UiLoadingImpl<T>) _then)
      : super(_value, _then);

  /// Create a copy of UiState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$UiLoadingImpl<T> with DiagnosticableTreeMixin implements UiLoading<T> {
  const _$UiLoadingImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'UiState<$T>.loading()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties..add(DiagnosticsProperty('type', 'UiState<$T>.loading'));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$UiLoadingImpl<T>);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(T value) data,
    required TResult Function() loading,
    required TResult Function() none,
    required TResult Function(String? message, VoidCallback? retry) error,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(T value)? data,
    TResult? Function()? loading,
    TResult? Function()? none,
    TResult? Function(String? message, VoidCallback? retry)? error,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(T value)? data,
    TResult Function()? loading,
    TResult Function()? none,
    TResult Function(String? message, VoidCallback? retry)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(UiData<T> value) data,
    required TResult Function(UiLoading<T> value) loading,
    required TResult Function(UiNone<T> value) none,
    required TResult Function(UiError<T> value) error,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(UiData<T> value)? data,
    TResult? Function(UiLoading<T> value)? loading,
    TResult? Function(UiNone<T> value)? none,
    TResult? Function(UiError<T> value)? error,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(UiData<T> value)? data,
    TResult Function(UiLoading<T> value)? loading,
    TResult Function(UiNone<T> value)? none,
    TResult Function(UiError<T> value)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class UiLoading<T> implements UiState<T> {
  const factory UiLoading() = _$UiLoadingImpl<T>;
}

/// @nodoc
abstract class _$$UiNoneImplCopyWith<T, $Res> {
  factory _$$UiNoneImplCopyWith(
          _$UiNoneImpl<T> value, $Res Function(_$UiNoneImpl<T>) then) =
      __$$UiNoneImplCopyWithImpl<T, $Res>;
}

/// @nodoc
class __$$UiNoneImplCopyWithImpl<T, $Res>
    extends _$UiStateCopyWithImpl<T, $Res, _$UiNoneImpl<T>>
    implements _$$UiNoneImplCopyWith<T, $Res> {
  __$$UiNoneImplCopyWithImpl(
      _$UiNoneImpl<T> _value, $Res Function(_$UiNoneImpl<T>) _then)
      : super(_value, _then);

  /// Create a copy of UiState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$UiNoneImpl<T> with DiagnosticableTreeMixin implements UiNone<T> {
  const _$UiNoneImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'UiState<$T>.none()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties..add(DiagnosticsProperty('type', 'UiState<$T>.none'));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$UiNoneImpl<T>);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(T value) data,
    required TResult Function() loading,
    required TResult Function() none,
    required TResult Function(String? message, VoidCallback? retry) error,
  }) {
    return none();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(T value)? data,
    TResult? Function()? loading,
    TResult? Function()? none,
    TResult? Function(String? message, VoidCallback? retry)? error,
  }) {
    return none?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(T value)? data,
    TResult Function()? loading,
    TResult Function()? none,
    TResult Function(String? message, VoidCallback? retry)? error,
    required TResult orElse(),
  }) {
    if (none != null) {
      return none();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(UiData<T> value) data,
    required TResult Function(UiLoading<T> value) loading,
    required TResult Function(UiNone<T> value) none,
    required TResult Function(UiError<T> value) error,
  }) {
    return none(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(UiData<T> value)? data,
    TResult? Function(UiLoading<T> value)? loading,
    TResult? Function(UiNone<T> value)? none,
    TResult? Function(UiError<T> value)? error,
  }) {
    return none?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(UiData<T> value)? data,
    TResult Function(UiLoading<T> value)? loading,
    TResult Function(UiNone<T> value)? none,
    TResult Function(UiError<T> value)? error,
    required TResult orElse(),
  }) {
    if (none != null) {
      return none(this);
    }
    return orElse();
  }
}

abstract class UiNone<T> implements UiState<T> {
  const factory UiNone() = _$UiNoneImpl<T>;
}

/// @nodoc
abstract class _$$UiErrorImplCopyWith<T, $Res> {
  factory _$$UiErrorImplCopyWith(
          _$UiErrorImpl<T> value, $Res Function(_$UiErrorImpl<T>) then) =
      __$$UiErrorImplCopyWithImpl<T, $Res>;
  @useResult
  $Res call({String? message, VoidCallback? retry});
}

/// @nodoc
class __$$UiErrorImplCopyWithImpl<T, $Res>
    extends _$UiStateCopyWithImpl<T, $Res, _$UiErrorImpl<T>>
    implements _$$UiErrorImplCopyWith<T, $Res> {
  __$$UiErrorImplCopyWithImpl(
      _$UiErrorImpl<T> _value, $Res Function(_$UiErrorImpl<T>) _then)
      : super(_value, _then);

  /// Create a copy of UiState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
    Object? retry = freezed,
  }) {
    return _then(_$UiErrorImpl<T>(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      retry: freezed == retry
          ? _value.retry
          : retry // ignore: cast_nullable_to_non_nullable
              as VoidCallback?,
    ));
  }
}

/// @nodoc

class _$UiErrorImpl<T> with DiagnosticableTreeMixin implements UiError<T> {
  const _$UiErrorImpl({this.message, this.retry});

  @override
  final String? message;
  @override
  final VoidCallback? retry;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'UiState<$T>.error(message: $message, retry: $retry)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'UiState<$T>.error'))
      ..add(DiagnosticsProperty('message', message))
      ..add(DiagnosticsProperty('retry', retry));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UiErrorImpl<T> &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.retry, retry) || other.retry == retry));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message, retry);

  /// Create a copy of UiState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UiErrorImplCopyWith<T, _$UiErrorImpl<T>> get copyWith =>
      __$$UiErrorImplCopyWithImpl<T, _$UiErrorImpl<T>>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(T value) data,
    required TResult Function() loading,
    required TResult Function() none,
    required TResult Function(String? message, VoidCallback? retry) error,
  }) {
    return error(message, retry);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(T value)? data,
    TResult? Function()? loading,
    TResult? Function()? none,
    TResult? Function(String? message, VoidCallback? retry)? error,
  }) {
    return error?.call(message, retry);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(T value)? data,
    TResult Function()? loading,
    TResult Function()? none,
    TResult Function(String? message, VoidCallback? retry)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(message, retry);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(UiData<T> value) data,
    required TResult Function(UiLoading<T> value) loading,
    required TResult Function(UiNone<T> value) none,
    required TResult Function(UiError<T> value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(UiData<T> value)? data,
    TResult? Function(UiLoading<T> value)? loading,
    TResult? Function(UiNone<T> value)? none,
    TResult? Function(UiError<T> value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(UiData<T> value)? data,
    TResult Function(UiLoading<T> value)? loading,
    TResult Function(UiNone<T> value)? none,
    TResult Function(UiError<T> value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class UiError<T> implements UiState<T> {
  const factory UiError({final String? message, final VoidCallback? retry}) =
      _$UiErrorImpl<T>;

  String? get message;
  VoidCallback? get retry;

  /// Create a copy of UiState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UiErrorImplCopyWith<T, _$UiErrorImpl<T>> get copyWith =>
      throw _privateConstructorUsedError;
}
