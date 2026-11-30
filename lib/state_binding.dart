import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

typedef DataBindingBuilder<T, R> = Widget Function(
    BuildContext context, R value, T viewModel);

class StateBinding {
  StateBinding._();

  static Selector<T, R> bind<T, R>({
    required R Function(T) value,
    required DataBindingBuilder<T, R> builder,
    Key? key,
  }) {
    return Selector<T, R>(
      key: key,
      selector: (ctx, viewModel) => value(viewModel),
      builder: (ctx, value, _) => builder(ctx, value, ctx.read<T>()),
    );
  }
}
