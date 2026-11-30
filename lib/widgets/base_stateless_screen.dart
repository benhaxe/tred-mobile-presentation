import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:tred_mobile_presentation/view_models/state_base_view_model.dart';

abstract class BaseStatelessScreen<VM extends StateBaseViewModel<S>, S>
    extends StatelessWidget {
  const BaseStatelessScreen({super.key});

  VM createViewModel();
  Widget buildScreen(BuildContext context);
  void onViewModelCreated(VM viewModel) {}

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<VM>(
      create: (context) {
        final viewModel = createViewModel();
        onViewModelCreated(viewModel);
        return viewModel;
      },
      child: buildScreen(context),
    );
  }
}
