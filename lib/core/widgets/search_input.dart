import 'dart:async';
import 'package:flutter/material.dart';
import 'package:nero/core/utils/app_theme.dart';

class SearchInput extends StatefulWidget {
  final void Function(String) onSearch;
  final Duration debounce;

  const SearchInput({
    super.key,
    required this.onSearch,
    this.debounce = const Duration(milliseconds: 500),
  });

  @override
  State<SearchInput> createState() => _SearchInputState();
}

class _SearchInputState extends State<SearchInput> {
  Timer? _timer;

  void _onChanged(String value) {
    _timer?.cancel();
    _timer = Timer(widget.debounce, () => widget.onSearch(value));
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(22),
      ),
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Icon(Icons.search, size: 20, color: AppColors.placeholder),
          SizedBox(width: 8),
          Expanded(
            child: TextField(
              onChanged: _onChanged,
              style: AppTextStyles.bodyMedium,
              decoration: InputDecoration(
                hintText: 'Pesquisar transações...',
                hintStyle: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.placeholder,
                ),
                border: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}