import 'package:flutter/widgets.dart';
import 'locale_controller.dart';

class LocaleScope extends InheritedWidget {
  final LocaleController controller;
  const LocaleScope({
    super.key,
    required this.controller,
    required super.child,
  });

  static LocaleController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<LocaleScope>();
    assert(scope != null, 'LocaleScope not found in widget tree');
    return scope!.controller;
  }

  @override
  bool updateShouldNotify(LocaleScope oldWidget) =>
      oldWidget.controller != controller;
}
