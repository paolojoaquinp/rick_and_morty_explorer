import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:rick_and_morty_explorer/src/features/home_screen/presentation/page/widgets/card_character_widget.dart';
import 'package:rick_and_morty_explorer/src/features/home_screen/presentation/page/widgets/custom_app_bar.dart';
import 'package:rick_and_morty_explorer/src/features/home_screen/presentation/page/widgets/custom_bottom_nav_bar.dart';
import '../../../../../app_colors.dart';
import '../../../../../models/profile_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final CardSwiperController _cardController = CardSwiperController();
  final List<ProfileModel> _profiles = MockProfiles.profiles;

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
              // Card Swiper
              Expanded(
                child: CardSwiper(
                  controller: _cardController,
                  cardsCount: _profiles.length,
                  numberOfCardsDisplayed: 3,
                  scale: 0.85,
                  backCardOffset: const Offset(0, 60),
                  padding: const EdgeInsets.only(top: 20, bottom: 20),
                  maxAngle: 30,
                  onSwipe: _onSwipe,
                  onUndo: _onUndo,
                  cardBuilder: (context, index, percentThresholdX, percentThresholdY) {
                    return CardCharacterWidget(profile: _profiles[index]);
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