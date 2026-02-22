import 'package:flutter/material.dart';

void safeSetState(VoidCallback fn) {
  WidgetsBinding.instance.addPostFrameCallback((_) {
    fn();
  });
}

extension ListExtensions<T> on List<T> {
  List<T> divide(Widget divider) {
    if (length <= 1) return this;
    final result = <T>[];

    for (int i = 0; i < length; i++) {
      result.add(this[i]);
      if (i < length - 1) {
        result.add(divider as T);
      }
    }
    return result;
  }

  List<T> addToStart(T item) {
    return [item, ...this];
  }
}

bool responsiveVisibility({
  required BuildContext context,
  bool phone = true,
  bool tablet = true,
  bool tabletLandscape = true,
  bool desktop = true,
}) {
  final width = MediaQuery.of(context).size.width;

  if (width < 600) return phone;
  if (width < 1024) return tablet;
  return desktop;
}

extension NavigationExtensions on BuildContext {
  Future pushNamed(String route) {
    return Navigator.pushNamed(this, route);
  }
}
