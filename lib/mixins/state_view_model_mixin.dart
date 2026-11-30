import 'package:flutter/material.dart';

import 'package:tred_mobile_presentation/view_models/state_base_view_model.dart';
import 'package:tred_mobile_presentation/widgets/ui_state_provider.dart';

mixin StateViewModelMixin<W extends StatefulWidget,
    VM extends StateBaseViewModel<S>, S> on State<W> {
  late final VM _viewModel;

  VM get viewModel => _viewModel;

  VM createViewModel();

  @override
  void initState() {
    super.initState();
    _viewModel = createViewModel();
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  Widget withViewModel({required Widget child}) {
    return UiStateProvider<VM, S>(viewModel: _viewModel, child: child);
  }
}
