import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:tred_mobile_shell_core/events/navigation_events.dart';
import 'package:tred_mobile_presentation/view_models/state_base_view_model.dart';
import 'package:tred_mobile_presentation/widgets/ui_state_provider.dart';

abstract class BaseStatefulScreen<VM extends StateBaseViewModel<S>, S>
    extends StatefulWidget {
  const BaseStatefulScreen({super.key});

  VM createViewModel();
  Widget buildScreen(BuildContext context, S state, VM viewModel);
  void onViewModelInit(VM viewModel) {}
  void onViewModelDispose(VM viewModel) {}

  @override
  State<BaseStatefulScreen<VM, S>> createState() =>
      _BaseStatefulScreenState<VM, S>();
}

class _BaseStatefulScreenState<VM extends StateBaseViewModel<S>, S>
    extends State<BaseStatefulScreen<VM, S>> {
  late final VM _viewModel;
  StreamSubscription<NavigationEvent<dynamic>>? _navigationSub;

  VM get viewModel => _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = widget.createViewModel();
    widget.onViewModelInit(_viewModel);

    _navigationSub = _viewModel.navigationEvents.listen((event) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && !event.isContentHandled) event.navigate(context);
      });
    });
  }

  @override
  void dispose() {
    _navigationSub?.cancel();
    widget.onViewModelDispose(_viewModel);
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableProvider<VM>.value(
      value: _viewModel,
      child: UiStateProvider<VM, S>(
        viewModel: _viewModel,
        child: AnimatedBuilder(
          animation: _viewModel,
          builder: (context, child) {
            return widget.buildScreen(context, _viewModel.uiState, _viewModel);
          },
        ),
      ),
    );
  }
}
