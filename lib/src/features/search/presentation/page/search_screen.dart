import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_and_morty_explorer/src/core/design/tokens/tokens.dart';
import 'package:rick_and_morty_explorer/src/features/search/data/datasources/api/search_repository_impl.dart';
import 'package:rick_and_morty_explorer/src/features/search/presentation/bloc/search_bloc.dart';
import 'package:rick_and_morty_explorer/src/features/search/presentation/page/widgets/rick_and_morty_search_text_field.dart';

/// Screen for character search functionality.
class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SearchBloc(
        searchRepository: SearchRepositoryImpl(),
      ),
      child: const _Body(),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Palette.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 24),
              // Search Header
              Text(
                'Search Characters',
                style: AppTextStyle.headlineMedium,
              ),
              const SizedBox(height: 24),
              // Search Input
              const RickAndMortySearchTextField(),
              const SizedBox(height: 24),
              // Results
              Expanded(
                child: BlocBuilder<SearchBloc, SearchState>(
                  builder: (context, state) {
                    if (state is SearchInitial) {
                      return _buildEmptyState();
                    }

                    if (state is SearchLoadingState) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    }

                    if (state is SearchErrorState) {
                      return _buildErrorState(state.error);
                    }

                    if (state is SearchEmptyState) {
                      return _buildNoResultsState(state.query);
                    }

                    if (state is SearchLoadedState) {
                      return _buildResultsList(state);
                    }

                    return const SizedBox.shrink();
                  },
                ),
              ),
              const SizedBox(height: 120), // Space for bottom nav
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_rounded,
            size: 80,
            color: Palette.textTertiary,
          ),
          const SizedBox(height: 16),
          Text(
            'Search for characters',
            style: AppTextStyle.bodyLarge.copyWith(
              color: Palette.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Find your favorite Rick and Morty characters',
            style: AppTextStyle.bodySmall,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(String error) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline_rounded,
            size: 80,
            color: Palette.error,
          ),
          const SizedBox(height: 16),
          Text(
            'Error searching',
            style: AppTextStyle.bodyLarge.copyWith(
              color: Palette.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            error,
            style: AppTextStyle.bodySmall,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildNoResultsState(String query) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.sentiment_dissatisfied_rounded,
            size: 80,
            color: Palette.textTertiary,
          ),
          const SizedBox(height: 16),
          Text(
            'No characters found',
            style: AppTextStyle.bodyLarge.copyWith(
              color: Palette.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'No results for "$query"',
            style: AppTextStyle.bodySmall,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildResultsList(SearchLoadedState state) {
    return ListView.builder(
      itemCount: state.characters.length,
      itemBuilder: (context, index) {
        final character = state.characters[index];
        return ListTile(
          leading: CircleAvatar(
            backgroundImage: NetworkImage(character.image),
          ),
          title: Text(
            character.name,
            style: AppTextStyle.bodyLarge,
          ),
          subtitle: Text(
            '${character.species} • ${character.status}',
            style: AppTextStyle.bodySmall,
          ),
        );
      },
    );
  }
}
