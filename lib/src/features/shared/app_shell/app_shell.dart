import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_and_morty_explorer/src/features/home_screen/data/datasources/api/character_repository_impl.dart';
import 'package:rick_and_morty_explorer/src/features/home_screen/presentation/bloc/characters_bloc.dart';
import 'package:rick_and_morty_explorer/src/features/home_screen/presentation/page/home_screen.dart';
import 'package:rick_and_morty_explorer/src/features/search/data/datasources/api/search_repository_impl.dart';
import 'package:rick_and_morty_explorer/src/features/search/presentation/bloc/search_bloc.dart';
import 'package:rick_and_morty_explorer/src/features/search/presentation/page/search_screen.dart';
import 'package:rick_and_morty_explorer/src/features/shared/app_shell/bloc/app_shell_bloc.dart';
import 'package:rick_and_morty_explorer/src/core/design/atoms/custom_bottom_nav.dart';

/// Main application shell that handles bottom navigation between screens.
/// 
/// Uses [AppShellBloc] for state management and [CustomBottomNav] for 
/// the floating bottom navigation bar with glassmorphism effect.
/// 
/// All feature blocs are provided here to preserve state across tab switches.
class AppShell extends StatelessWidget {
  const AppShell({super.key});

  static const List<Widget> _pages = [
    HomeScreen(),
    SearchScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // Navigation bloc
        BlocProvider(create: (_) => AppShellBloc()),
        // Home screen bloc - persisted across tab switches
        BlocProvider(
          create: (_) => CharactersBloc(
            characterRepository: CharacterRepositoryImpl(),
          )..add(const CharactersInitialEvent()),
        ),
        // Search screen bloc - persisted across tab switches
        BlocProvider(
          create: (_) => SearchBloc(
            searchRepository: SearchRepositoryImpl(),
          ),
        ),
      ],
      child: BlocBuilder<AppShellBloc, AppShellState>(
        builder: (context, state) {
          return Scaffold(
            body: Stack(
              children: [
                // Page content with IndexedStack to preserve state
                IndexedStack(
                  index: state.currentPageIndex,
                  children: _pages,
                ),
                // Floating bottom navigation bar
                Padding(
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.paddingOf(context).bottom,
                  ),
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CustomBottomNav(
                          currentIndex: state.currentPageIndex,
                          onTap: (index) => context
                              .read<AppShellBloc>()
                              .add(AppShellPageChangedEvent(index)),
                        ),
                        const SizedBox(height: 18,),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
