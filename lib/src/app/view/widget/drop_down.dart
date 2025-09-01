import 'package:flutter/material.dart';

class DropDownWidget<T> extends StatelessWidget {
  const DropDownWidget({
    required this.items,
    this.initialValue,
    this.onChanged,
    super.key,
  });

  final T? initialValue;
  final List<T> items;
  final void Function(T?)? onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButton<T>(
        value: initialValue,
        underline: const SizedBox(),
        icon: const Icon(Icons.arrow_drop_down),
        items: items.map((e) {
          return DropdownMenuItem(value: e, child: Text(e as String));
        }).toList(),
        onChanged: onChanged,
      ),
    );
  }
}
