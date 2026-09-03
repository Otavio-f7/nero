import 'package:flutter/material.dart';
import 'package:nero/core/utils/app_theme.dart';

class FilterChipGroup extends StatelessWidget {
  final List<String> options;
  final List<String> selected;
  final bool multiSelect;
  final void Function(List<String>) onChanged;

  const FilterChipGroup({
    super.key,
    required this.options,
    required this.selected,
    required this.onChanged,
    this.multiSelect = false,
  });

  void _onTap(String option) {
    if (multiSelect) {
      final updated = List<String>.from(selected);
      updated.contains(option) ? updated.remove(option) : updated.add(option);
      onChanged(updated);
    } else {
      onChanged([option]);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: options.map((option) {
          final isSelected = selected.contains(option);
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () => _onTap(option),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : AppColors.background,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected ? AppColors.primary : AppColors.border,
                  ),
                ),
                child: Text(
                  option,
                  style: AppTextStyles.labelSmall.copyWith(
                    fontSize: 12,
                    color: isSelected ? AppColors.surface : AppColors.secondary,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}