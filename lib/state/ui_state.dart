import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'ui_state.freezed.dart';

@freezed
sealed class UiState<T> with _$UiState<T> {
  const factory UiState.data(T value) = UiData;
  const factory UiState.loading() = UiLoading;
  const factory UiState.none() = UiNone<T>;
  const factory UiState.error({String? message, VoidCallback? retry}) = UiError;
}

/// Implement on your state class to get automatic error toasts.
///
/// [StateBaseViewModel] watches for transitions to [UiState.error] across
/// all returned states and fires [ShowToastEvent] automatically — no VM code needed.
///
/// ```dart
/// @freezed
/// class MyState with _$MyState implements UiErrorReportable {
///   const MyState._();
///   const factory MyState({...}) = _MyState;
///
///   @override
///   List<UiState> get errorableStates => [submit, fetch];
/// }
/// ```
abstract interface class UiErrorReportable {
  List<UiState> get errorableStates;
}

extension DataOrNull<T> on UiState<T> {
  T? dataOrNull() {
    return (this is UiData<T>) ? (this as UiData<T>).value : null;
  }

  bool get isLoading => this is UiLoading<T>;
  bool get isError => this is UiError<T>;
  bool get hasData => this is UiData<T>;
  bool get isEmpty => this is UiNone<T>;

  String? get errorMessage => isError ? (this as UiError<T>).message : null;
}
