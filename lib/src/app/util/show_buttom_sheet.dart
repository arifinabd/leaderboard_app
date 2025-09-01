import 'package:flutter/material.dart';

Future<T?> showSheet<T>({
  required BuildContext context,
  required Widget child,
}) async {
  final data = await showModalBottomSheet<T?>(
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
    builder: (context) => child,
  );
  return data;
}
