import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Pushes a named GoRouter route with optional [extra], falling back to [page].
void pushNamedOrPage({
  required BuildContext context,
  required String routeName,
  required Widget page,
  Object? extra,
}) {
  final router = GoRouter.maybeOf(context);
  if (router != null) {
    context.push(routeName, extra: extra);
    return;
  }
  Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
}

/// Replaces the stack with [routeName] when GoRouter is available.
void goNamedOrPopToRoot({
  required BuildContext context,
  required String routeName,
}) {
  final router = GoRouter.maybeOf(context);
  if (router != null) {
    context.go(routeName);
    return;
  }
  Navigator.of(context).popUntil((route) => route.isFirst);
}
