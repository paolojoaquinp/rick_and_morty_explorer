import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_and_morty_explorer/src/core/design/tokens/tokens.dart';
import 'package:rick_and_morty_explorer/src/core/utils/debouncer.dart';
import 'package:rick_and_morty_explorer/src/features/search/presentation/bloc/search_bloc.dart';

class RickAndMortySearchTextField extends StatefulWidget {
  const RickAndMortySearchTextField({super.key});

  @override
  State<RickAndMortySearchTextField> createState() => _RickAndMortySearchTextFieldState();
}

class _RickAndMortySearchTextFieldState extends State<RickAndMortySearchTextField> {
  final TextEditingController _textController = TextEditingController();
  final Debouncer _debouncer = Debouncer(milliseconds: 1000);
  bool _hasText = false;
  String _lastSearchedQuery = '';

  @override
  void initState() {
    super.initState();
    _textController.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    _textController.removeListener(_onTextChanged);
    _textController.dispose();
    super.dispose();
  }

  void _onTextChanged() {
    setState(() {
      _hasText = _textController.text.isNotEmpty;
    });

    // Usa debouncer para la búsqueda
    if (_hasText) {
      _debouncer.run(() {
        _searchCharacters(_textController.text);
      });
    } else {
      _lastSearchedQuery = '';
      context.read<SearchBloc>().add(const ClearSearchEvent());
    }
  }

  void _searchCharacters(String query) {
    if (query == _lastSearchedQuery) return; // Skip if already searched
    _lastSearchedQuery = query;
    context.read<SearchBloc>().add(SearchCharactersEvent(query: query));
  }

  void _onSubmitted(String value) {
    _debouncer.cancel(); // Cancel pending debouncer
    if (value.isNotEmpty && value != _lastSearchedQuery) {
      _searchCharacters(value); // Execute immediately if not yet searched
    }
    FocusScope.of(context).unfocus(); // Dismiss keyboard
  }

  void _clearText() {
    _textController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Palette.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Palette.border,
          width: 1,
        ),
      ),
      child: TextField(
        controller: _textController,
        textInputAction: TextInputAction.search,
        onSubmitted: _onSubmitted,
        style: AppTextStyle.bodyLarge.copyWith(
          height: 1,
        ),
        decoration: InputDecoration(
          hintText: 'Search by name...',
          hintStyle: AppTextStyle.bodyLarge.copyWith(
            color: Palette.textTertiary,
          ),
          border: InputBorder.none,
          icon: Icon(
            Icons.search_rounded,
            color: Palette.textSecondary,
          ),
          suffixIconConstraints: BoxConstraints(),
          suffixIcon: _hasText
              ? IconButton(
                constraints: BoxConstraints(),
                  onPressed: _clearText,
                  // iconSize: 24,
                  icon: Icon(
                    Icons.close_rounded,
                    color: Palette.textSecondary,
                  ),
                  style: IconButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                    padding: EdgeInsets.zero,
                  ),
                )
              : null,
        ),
      ),
    );
  }
}
