import 'package:flutter/foundation.dart';

import 'package:tred_mobile_shell_core/events/system_events.dart';
import 'package:tred_mobile_presentation/state/ui_state.dart';
import 'package:tred_mobile_presentation/view_models/base_view_model.dart';

abstract class StateBaseViewModel<S> extends BaseViewModel {
  StateBaseViewModel(S initialUiState) : _uiState = initialUiState;

  S _uiState;

  S get uiState => _uiState;

  @protected
  @nonVirtual
  @visibleForTesting
  set uiState(S value) {
    final prev = _uiState;
    _uiState = value;
    _autoToastErrors(prev, value);
    notifyListeners();
  }

  void _autoToastErrors(S prev, S next) {
    if (next is! UiErrorReportable) return;
    final prevStates =
        prev is UiErrorReportable ? prev.errorableStates : <UiState>[];
    final nextStates = next.errorableStates;
    for (var index = 0; index < nextStates.length; index++) {
      final wasError = index < prevStates.length && prevStates[index].isError;
      if (nextStates[index].isError && !wasError) {
        publishEvent(
          ShowToastEvent(
            message: nextStates[index].errorMessage ?? 'Something went wrong',
          ),
        );
      }
    }
  }
}
