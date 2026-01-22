import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_and_morty_explorer/src/features/home_screen/presentation/page/home_screen.dart';
import 'package:rick_and_morty_explorer/src/features/search_screen/presentation/page/search_screen.dart';
import 'package:rick_and_morty_explorer/src/features/shared/app_shell/bloc/app_shell_bloc.dart';
import 'package:rick_and_morty_explorer/src/features/shared/presentation/widgets/custom_bottom_nav.dart';
import 'package:rick_and_morty_explorer/app_colors.dart';

/// Main application shell that handles bottom navigation between screens.
/// 
/// Uses [AppShellBloc] for state management and [CustomBottomNav] for 
/// the floating bottom navigation bar with glassmorphism effect.
class AppShell extends StatelessWidget {
  const AppShell({super.key});

  static final List<Widget> _pages = [
    const HomeScreen(),
    const SearchScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AppShellBloc(),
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
