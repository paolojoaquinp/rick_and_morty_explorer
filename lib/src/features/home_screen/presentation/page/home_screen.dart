import 'dart:math' as math;

import 'package:appinio_swiper/appinio_swiper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_and_morty_explorer/src/core/context_extension.dart';
import 'package:rick_and_morty_explorer/src/core/design/atoms/custom_shimmer.dart';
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
      create: (context) =>
          CharactersBloc(characterRepository: CharacterRepositoryImpl())
            ..add(const CharactersInitialEvent()),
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
              const SizedBox(height: 48),
              // Card Swiper with BLoC
              Expanded(
                child: SizedBox(
                  height: 350,
                  child: BlocBuilder<CharactersBloc, CharactersState>(
                    builder: (context, state) {
                      if (state is CharactersLoadingState) {
                      return AppinioSwiper(
                          cardCount: 5,
                          backgroundCardScale: 1,
                          backgroundCardOffset: const Offset(30, 0),
                          isDisabled: true,
                          cardBuilder: (BuildContext context, int index) {
                            return Padding(
                              padding: context.left(48),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Transform.rotate(
                                  angle: index.isEven
                                      ? -math.pi / 30.0
                                      : math.pi / 30.0,
                                  child: AppShimmer(
                                    child: Container(
                                      width: context.width * .7,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.secondary,
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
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

                        return SizedBox(
                          child: AppinioSwiper(
                            cardCount: characters.length,
                            backgroundCardScale: 1,
                            backgroundCardOffset: const Offset(30, 0),
                            onSwipeEnd: (previousIndex, targetIndex, activity) {
                              // Load more characters when approaching the end
                              if (targetIndex == characters.length - 3) {
                                context.read<CharactersBloc>().add(
                                  const LoadMoreCharactersEvent(),
                                );
                              }
                            },
                            cardBuilder: (BuildContext context, int index) {
                              final character = characters[index];

                              // Create a ProfileModel from CharacterModel for compatibility
                              final profile = ProfileModel(
                                id: character.id.toString(),
                                name: character.name,
                                age: 0, // Not available in API
                                location: character.location.name,
                                distance: '${character.id} km away',
                                imageUrl: character.image,
                                tags: [
                                  '#${character.species}',
                                  '#${character.status}',
                                  '#${character.gender}',
                                ],
                              );

                              return Padding(
                                padding: context.left(context.width * 0.08),
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Transform.rotate(
                                    angle: index.isEven
                                        ? -math.pi / 30.0
                                        : math.pi / 30.0,
                                    child: CardCharacterWidget(
                                      profile: profile,
                                    ),
                                    // child: Stack(
                                    //   children: [
                                    //     CardCharacterWidget(profile: profile),
                                    //     // Add character name overlay
                                    //     Positioned(
                                    //       top: 20,
                                    //       left: 20,
                                    //       child: Text(
                                    //         character.name,
                                    //         style: const TextStyle(
                                    //           color: Colors.white,
                                    //           fontSize: 18,
                                    //           fontWeight: FontWeight.bold,
                                    //         ),
                                    //       ),
                                    //     ),
                                    //   ],
                                    // ),
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      }

                      return const SizedBox.shrink();
                    },
                  ),
                ),
              ),
              const SizedBox(height: 120),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const CustomBottomNavBar(),
    );
  }
}
