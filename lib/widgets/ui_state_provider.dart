import 'package:flutter/material.dart';

import 'package:tred_mobile_presentation/view_models/state_base_view_model.dart';

class UiStateProvider<T extends StateBaseViewModel<S>, S>
    extends InheritedNotifier<T> {
  const UiStateProvider({super.key, required T viewModel, required super.child})
      : super(notifier: viewModel);

  static T of<T extends StateBaseViewModel<S>, S>(BuildContext context) {
    final provider =
        context.dependOnInheritedWidgetOfExactType<UiStateProvider<T, S>>();
    assert(
      provider != null,
      'UiStateProvider<$T, $S> not found in widget tree',
    );
    return provider!.notifier!;
  }

  static T? maybeOf<T extends StateBaseViewModel<S>, S>(BuildContext context) {
    final provider =
        context.getInheritedWidgetOfExactType<UiStateProvider<T, S>>();
    return provider?.notifier;
  }
}
