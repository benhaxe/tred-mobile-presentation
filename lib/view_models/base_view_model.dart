import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import 'package:tred_mobile_shell_core/events/navigation_events.dart';
import 'package:tred_mobile_shell_core/services/event_bus.dart';

abstract class BaseViewModel extends ChangeNotifier {
  @visibleForTesting
  @protected
  final EventBus eventBus = GetIt.I<EventBus>();

  final Set<dynamic> _disposables = {};

  final StreamController<NavigationEvent<dynamic>> _navigationController =
      StreamController<NavigationEvent<dynamic>>.broadcast(sync: true);

  Stream<NavigationEvent<dynamic>> get navigationEvents =>
      _navigationController.stream;

  bool _hasCalledOnViewModelReady = false;

  @visibleForTesting
  @protected
  bool get hasCalledOnViewModelReady => _hasCalledOnViewModelReady;

  @visibleForTesting
  @protected
  set hasCalledOnViewModelReady(bool value) {
    _hasCalledOnViewModelReady = value;
  }

  @protected
  Timer? _debouncer;

  BaseViewModel() {
    onInitialize();
  }

  @protected
  void onInitialize() {}

  void debounce(Duration duration, VoidCallback action) {
    _debouncer?.cancel();
    _debouncer = Timer(duration, action);
  }

  void onEvent<T>(void Function(T event) subscriber) {
    _disposables.add(eventBus.on<T>().listen(subscriber));
  }

  void publishEvent(dynamic event) {
    if (event is NavigationEvent<dynamic>) {
      _navigationController.add(event);
    } else {
      eventBus.fire(event);
    }
  }

  void addDisposables(dynamic subscription) {
    _disposables.add(subscription);
  }

  @protected
  set updateState(void _) {
    notifyListeners();
  }

  @override
  void dispose() {
    _navigationController.close();
    for (final element in _disposables) {
      if (element is StreamSubscription) element.cancel();
      if (element is VoidCallback) element.call();
      if (element is VoidCallback?) element?.call();
      if (element is ScrollController) element.dispose();
    }
    _debouncer?.cancel();
    super.dispose();
  }
}
