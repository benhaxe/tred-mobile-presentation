import 'dart:async';

import 'package:flutter/material.dart';

import 'package:tred_mobile_shell_core/events/navigation_events.dart';
import 'package:tred_mobile_presentation/view_models/state_base_view_model.dart';
import 'package:tred_mobile_presentation/widgets/ui_state_provider.dart';

abstract class ViewModelScreen<VM extends StateBaseViewModel<S>, S>
    extends StatefulWidget {
  const ViewModelScreen({super.key});

  VM createViewModel();
  Widget buildScreen(BuildContext context, S state, VM viewModel);
}

abstract class ViewModelScreenState<W extends ViewModelScreen<VM, S>,
    VM extends StateBaseViewModel<S>, S> extends State<W> {
  late final VM _viewModel;
  StreamSubscription<NavigationEvent<dynamic>>? _navigationSub;

  VM get viewModel => _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = widget.createViewModel();
    _navigationSub = _viewModel.navigationEvents.listen((event) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && !event.isContentHandled) event.navigate(context);
      });
    });
  }

  @override
  void dispose() {
    _navigationSub?.cancel();
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return UiStateProvider<VM, S>(
      viewModel: _viewModel,
      child: AnimatedBuilder(
        animation: _viewModel,
        builder: (context, child) {
          return widget.buildScreen(context, _viewModel.uiState, _viewModel);
        },
      ),
    );
  }
}

class ViewModelBuilder<VM extends StateBaseViewModel<S>, S>
    extends StatefulWidget {
  const ViewModelBuilder({
    super.key,
    required this.create,
    required this.builder,
  });

  final VM Function() create;
  final Widget Function(BuildContext context, S state, VM viewModel) builder;

  @override
  State<ViewModelBuilder<VM, S>> createState() =>
      _ViewModelBuilderState<VM, S>();
}

class _ViewModelBuilderState<VM extends StateBaseViewModel<S>, S>
    extends State<ViewModelBuilder<VM, S>> {
  late final VM _viewModel;
  StreamSubscription<NavigationEvent<dynamic>>? _navigationSub;

  @override
  void initState() {
    super.initState();
    _viewModel = widget.create();
    _navigationSub = _viewModel.navigationEvents.listen((event) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && !event.isContentHandled) event.navigate(context);
      });
    });
  }

  @override
  void dispose() {
    _navigationSub?.cancel();
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return UiStateProvider<VM, S>(
      viewModel: _viewModel,
      child: AnimatedBuilder(
        animation: _viewModel,
        builder: (context, child) {
          return widget.builder(context, _viewModel.uiState, _viewModel);
        },
      ),
    );
  }
}

mixin ViewModelMixin<VM extends StateBaseViewModel<S>, S> on State {
  late final VM _viewModel;
  StreamSubscription<NavigationEvent<dynamic>>? _navigationSub;

  VM get viewModel => _viewModel;

  VM createViewModel();

  @override
  void initState() {
    super.initState();
    _viewModel = createViewModel();
    _navigationSub = _viewModel.navigationEvents.listen((event) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && !event.isContentHandled) event.navigate(context);
      });
    });
  }

  @override
  void dispose() {
    _navigationSub?.cancel();
    _viewModel.dispose();
    super.dispose();
  }

  Widget buildWithViewModel(Widget child) {
    return UiStateProvider<VM, S>(viewModel: _viewModel, child: child);
  }
}
