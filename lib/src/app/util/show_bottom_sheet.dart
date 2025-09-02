import 'package:flutter/material.dart';

Future<T?> showSheet<T>({
  required BuildContext context,
  required Widget child,
  required TickerProvider vsync,
}) async {
  return await showModalBottomSheet<T?>(
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(44),
        topRight: Radius.circular(44),
      ),
    ),
    showDragHandle: true,
    context: context,
    isScrollControlled: true,
    transitionAnimationController: AnimationController(
      vsync: vsync,
      duration: const Duration(milliseconds: 600),
      reverseDuration: const Duration(milliseconds: 400),
    ),
    builder: (context) => child,
  );
}
