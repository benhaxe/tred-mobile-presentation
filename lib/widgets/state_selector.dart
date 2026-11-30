import 'package:flutter/material.dart';

import 'package:tred_mobile_presentation/view_models/state_base_view_model.dart';
import 'package:tred_mobile_presentation/widgets/ui_state_provider.dart';

class StateSelector<T extends StateBaseViewModel<S>, S, R>
    extends StatefulWidget {
  const StateSelector({
    super.key,
    required this.selector,
    required this.builder,
    this.shouldRebuild,
  });

  final R Function(S state) selector;
  final Widget Function(BuildContext context, R value) builder;
  final bool Function(R previous, R current)? shouldRebuild;

  @override
  State<StateSelector<T, S, R>> createState() => _StateSelectorState<T, S, R>();
}

class _StateSelectorState<T extends StateBaseViewModel<S>, S, R>
    extends State<StateSelector<T, S, R>> {
  T? _viewModel;
  late R _selectedValue;
  bool _isInitialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final newViewModel = UiStateProvider.of<T, S>(context);
    if (_viewModel != newViewModel) {
      _viewModel?.removeListener(_onStateChanged);
      _viewModel = newViewModel;
      _selectedValue = widget.selector(_viewModel!.uiState);
      _viewModel!.addListener(_onStateChanged);
      _isInitialized = true;
    }
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _viewModel?.removeListener(_onStateChanged);
    super.dispose();
  }

  void _onStateChanged() {
    if (!_isInitialized || _viewModel == null) return;
    final newValue = widget.selector(_viewModel!.uiState);
    final shouldUpdate = widget.shouldRebuild?.call(_selectedValue, newValue) ??
        (_selectedValue != newValue);
    if (shouldUpdate) {
      setState(() => _selectedValue = newValue);
    }
  }

  @override
  Widget build(BuildContext context) {
    return widget.builder(context, _selectedValue);
  }
}

class ValueSelector<T extends StateBaseViewModel<S>, S, R>
    extends StatelessWidget {
  const ValueSelector({super.key, required this.selector, required this.builder});

  final R Function(S state) selector;
  final Widget Function(BuildContext context, R value) builder;

  @override
  Widget build(BuildContext context) {
    return StateSelector<T, S, R>(selector: selector, builder: builder);
  }
}

class BoolSelector<T extends StateBaseViewModel<S>, S> extends StatelessWidget {
  const BoolSelector({super.key, required this.selector, required this.builder});

  final bool Function(S state) selector;
  final Widget Function(BuildContext context, bool value) builder;

  @override
  Widget build(BuildContext context) {
    return StateSelector<T, S, bool>(selector: selector, builder: builder);
  }
}

class LoadingSelector<T extends StateBaseViewModel<S>, S>
    extends StatelessWidget {
  const LoadingSelector({
    super.key,
    required this.selector,
    required this.builder,
  });

  final bool Function(S state) selector;
  final Widget Function(BuildContext context, bool isLoading) builder;

  @override
  Widget build(BuildContext context) {
    return BoolSelector<T, S>(selector: selector, builder: builder);
  }
}
