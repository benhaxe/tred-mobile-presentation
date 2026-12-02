import 'package:flutter/widgets.dart';

/// Mixin that lets a widget declare its own ViewModel provider scope.
///
/// Apply to a [StatefulWidget] (or any [Widget]) to describe how it should be
/// wrapped before it is placed in the tree. The widget then controls its own
/// ViewModel injection without requiring a parent to know about it.
///
/// Use [WrappedWidget] as the entry point, not the widget itself directly.
///
/// Example:
/// ```dart
/// class TransactionSheet extends StatefulWidget with WidgetWrapper {
///   const TransactionSheet({super.key});
///
///   @override
///   Widget wrappedWidget(BuildContext context) {
///     return ViewModelBuilder<TransactionSheetViewModel, TransactionSheetState>(
///       create: () => TransactionSheetViewModel(
///         repo: locator<TransactionRepository>(),
///       ),
///       builder: (context, state, vm) => this,
///     );
///   }
///
///   @override
///   State<TransactionSheet> createState() => _TransactionSheetState();
/// }
///
/// // Usage — show the wrapped version:
/// showModalBottomSheet(
///   context: context,
///   builder: (_) => WrappedWidget(child: TransactionSheet()),
/// );
/// ```
mixin WidgetWrapper {
  Widget wrappedWidget(BuildContext context);
}

/// Thin shell that delegates to [child.wrappedWidget].
///
/// Pass this to [showModalBottomSheet], [showDialog], or any place that
/// requires a widget, so the child widget provides its own ViewModel scope.
class WrappedWidget<T extends WidgetWrapper> extends StatelessWidget {
  const WrappedWidget({super.key, required this.child});

  final T child;

  @override
  Widget build(BuildContext context) {
    return child.wrappedWidget(context);
  }
}
