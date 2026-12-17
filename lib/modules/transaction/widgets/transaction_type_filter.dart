import 'package:flutter/material.dart';

enum FilterTypes { all, income, expense }

class TransactionTypeFilter extends StatelessWidget {
  final FilterTypes selectedType;
  final ValueChanged<FilterTypes> onChanged;

  const TransactionTypeFilter({
    super.key,
    required this.selectedType,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SegmentedButton<FilterTypes>(
      segments: const [
        ButtonSegment(value: FilterTypes.all, label: Text('Todas')),
        ButtonSegment(value: FilterTypes.expense, label: Text('Saída')),
        ButtonSegment(value: FilterTypes.income, label: Text('Entrada')),
      ],
      selected: {selectedType},
      onSelectionChanged: (selection) => onChanged(selection.first),
      showSelectedIcon: false,
      style: ButtonStyle(
        minimumSize: const WidgetStatePropertyAll(Size.fromHeight(54)),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        ),
        side: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return BorderSide.none;
          }

          return BorderSide(color: colorScheme.outlineVariant);
        }),
        backgroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return colorScheme.primary;
          }

          return colorScheme.surface;
        }),
        foregroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return colorScheme.onPrimary;
          }

          return colorScheme.onSurfaceVariant;
        }),
        textStyle: const WidgetStatePropertyAll(
          TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}
