import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:tred_mobile_presentation/view_models/state_base_view_model.dart';

abstract class BaseStatelessWidget<VM extends StateBaseViewModel<S>, S>
    extends StatelessWidget {
  const BaseStatelessWidget({super.key});

  VM createViewModel();
  Widget buildScreen(BuildContext context);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<VM>.value(
      value: createViewModel(),
      child: Builder(builder: buildScreen),
    );
  }
}
