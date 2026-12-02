import 'package:flutter/material.dart';

import 'package:tred_mobile_presentation/view_models/state_base_view_model.dart';
import 'package:tred_mobile_presentation/widgets/ui_state_provider.dart';

class StateBuilder<T extends StateBaseViewModel<S>, S> extends StatelessWidget {
  const StateBuilder({super.key, required this.builder});

  final Widget Function(BuildContext context, S state, T viewModel) builder;

  @override
  Widget build(BuildContext context) {
    final viewModel = UiStateProvider.of<T, S>(context);
    return AnimatedBuilder(
      animation: viewModel,
      builder: (context, child) {
        return builder(context, viewModel.uiState, viewModel);
      },
    );
  }
}

typedef StateConsumer<S> = StateBuilder<StateBaseViewModel<S>, S>;
