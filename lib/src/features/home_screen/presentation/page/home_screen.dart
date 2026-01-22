import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:rick_and_morty_explorer/src/features/home_screen/data/datasources/api/character_repository_impl.dart';
import 'package:rick_and_morty_explorer/src/features/home_screen/presentation/bloc/characters_bloc.dart';
import 'package:rick_and_morty_explorer/src/features/home_screen/presentation/page/widgets/card_character_widget.dart';
import 'package:rick_and_morty_explorer/src/features/home_screen/presentation/page/widgets/custom_app_bar.dart';
import 'package:rick_and_morty_explorer/src/features/home_screen/presentation/page/widgets/custom_bottom_nav_bar.dart';
import '../../../../../app_colors.dart';
import '../../../../../models/profile_model.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CharactersBloc(
        characterRepository: CharacterRepositoryImpl(),
      )..add(const CharactersInitialEvent()),
      child: const _HomeScreenView(),
    );
  }
}

class _HomeScreenView extends StatefulWidget {
  const _HomeScreenView();

  @override
  State<_HomeScreenView> createState() => _HomeScreenViewState();
}

class _HomeScreenViewState extends State<_HomeScreenView> {
  final CardSwiperController _cardController = CardSwiperController();

  @override
  void dispose() {
    _cardController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 12),
              // Top Header
              const CustomAppBar(),
              const SizedBox(height: 16),
              // Card Swiper with BLoC
              Expanded(
                child: BlocBuilder<CharactersBloc, CharactersState>(
                  builder: (context, state) {
                    if (state is CharactersLoadingState) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primary,
                        ),
                      );
                    }

                    if (state is CharactersErrorState) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.error_outline,
                              color: Colors.red,
                              size: 60,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Error: ${state.error}',
                              style: const TextStyle(color: Colors.white),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 16),
                            ElevatedButton(
                              onPressed: () {
                                context.read<CharactersBloc>().add(
                                      const CharactersInitialEvent(),
                                    );
                              },
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      );
                    }

                    if (state is CharactersEmptyDataState) {
                      return const Center(
                        child: Text(
                          'No characters found',
                          style: TextStyle(color: Colors.white),
                        ),
                      );
                    }

                    if (state is CharactersDataLoadedState) {
                      final characters = state.characters;
                      
                      return CardSwiper(
                        controller: _cardController,
                        cardsCount: characters.length,
                        numberOfCardsDisplayed: 3,
                        scale: 0.85,
                        backCardOffset: const Offset(0, 60),
                        padding: const EdgeInsets.only(top: 20, bottom: 20),
                        maxAngle: 30,
                        onSwipe: _onSwipe,
                        onUndo: _onUndo,
                        cardBuilder: (context, index, percentThresholdX, percentThresholdY) {
                          final character = characters[index];
                          
                          // Create a ProfileModel from CharacterModel for compatibility
                          final profile = ProfileModel(
                            id: character.id.toString(),
                            name: character.name,
                            age: 0, // Not available in API
                            location: character.location.name,
                            distance: '${character.id} km away',
                            imageUrl: character.image,
                            tags: ['#${character.species}', '#${character.status}', '#${character.gender}'],
                          );
                          
                          return Stack(
                            children: [
                              CardCharacterWidget(profile: profile),
                              // Add character name overlay
                              Positioned(
                                top: 20,
                                left: 20,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.black.withValues(alpha: 0.6),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    character.name,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      );
                    }

                    return const SizedBox.shrink();
                  },
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const CustomBottomNavBar(),
    );
  }

  bool _onSwipe(int previousIndex, int? currentIndex, CardSwiperDirection direction) {
    debugPrint('Card $previousIndex swiped ${direction.name}');
    return true;
  }

  bool _onUndo(int? previousIndex, int currentIndex, CardSwiperDirection direction) {
    debugPrint('Undo swipe on card $currentIndex');
    return true;
  }
}