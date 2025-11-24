import 'package:carousel_slider_plus/carousel_slider_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:workout_challenge/congrats_screen.dart';
import 'package:workout_challenge/onboarding_data_model.dart';

class SelectGoalScreen extends StatefulWidget {
  const SelectGoalScreen({super.key});

  @override
  State<SelectGoalScreen> createState() => _SelectGoalScreenState();
}

class _SelectGoalScreenState extends State<SelectGoalScreen> {
  final controller = CarouselSliderController();
  final ValueNotifier<double> _pagePosition = ValueNotifier<double>(0.0);

  final List<OnboardingDataModel> data = [
    OnboardingDataModel(
      title: 'Improve Shape',
      desc: 'I have a low amount of body fat and need / want to build more muscle',
      image: 'assets/images/vector4.png',
    ),
    OnboardingDataModel(
      title: 'Lean & Tone',
      desc:
          'I’m “skinny fat”. look thin but have no shape. I want to add lean muscle in the right way',
      image: 'assets/images/vector5.png',
    ),
    OnboardingDataModel(
      title: 'Shredding',
      desc: 'I have over 20 lbs to lose. I want to drop fat and gain muscle mass',
      image: 'assets/images/vector3.png',
    ),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.jumpToPage(6);
    });
  }

  @override
  void dispose() {
    _pagePosition.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Column(
                children: [
                  const SizedBox(height: 12),
                  Text(
                    'What is your goal?',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Poppins',
                    ),
                    textAlign: TextAlign.center,
                  ).animate().fadeIn(duration: 400.ms).moveY(begin: -12, curve: Curves.easeOut),

                  const SizedBox(height: 12),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 48.0),
                    child:
                        Text(
                              'It will help us to choose a best program for you',
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Poppins',
                              ),
                              textAlign: TextAlign.center,
                            )
                            .animate()
                            .fadeIn(duration: 450.ms, delay: 150.ms)
                            .moveY(begin: -10, curve: Curves.easeOut),
                  ),
                ],
              ),
            ),

            Expanded(
              flex: 3,
              child: CarouselSlider.builder(
                controller: controller,
                itemCount: data.length,

                itemBuilder: (context, index, realIndex) {
                  return ValueListenableBuilder<double>(
                    valueListenable: _pagePosition,
                    builder: (context, page, child) {
                      final dist = (realIndex - page).abs();
                      final t = (1.0 - dist.clamp(0.0, 1.0));

                      return AnimatedContainer(
                            duration: 250.ms,
                            margin: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 12,
                            ).copyWith(top: 60 - (60 * t)),
                            decoration: BoxDecoration(
                              color: Theme.of(context).primaryColor.withOpacity(0.45 + (0.5 * t)),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(20.0),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(data[index].image),
                                  const SizedBox(height: 12),
                                  Text(
                                    data[index].title,
                                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                      color: Theme.of(context).colorScheme.onPrimary,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 12),

                                  Divider(
                                    thickness: 2,
                                    indent: 60,
                                    endIndent: 60,
                                    color: Theme.of(context).colorScheme.onPrimary.withOpacity(0.9),
                                  ),

                                  const SizedBox(height: 8),

                                  Text(
                                    data[index].desc,
                                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                      color: Theme.of(context).colorScheme.onPrimary,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            ),
                          )
                          .animate()
                          .fadeIn(duration: 500.ms, delay: (200 * index).ms)
                          .moveY(begin: 40, curve: Curves.easeOut)
                          .scale(begin: const Offset(0.95, 0.95), curve: Curves.easeOut);
                    },
                  );
                },

                options: CarouselOptions(
                  aspectRatio: 1 / 2,
                  enlargeCenterPage: false,
                  viewportFraction: .78,
                  animateToClosest: true,
                  enableInfiniteScroll: true,
                  padEnds: true,
                  enlargeFactor: .4,
                  autoPlay: false,
                  enlargeStrategy: CenterPageEnlargeStrategy.zoom,
                  onScrolled: (position) {
                    if (position != null) {
                      _pagePosition.value = position;
                    }
                  },
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child:
                  ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          foregroundColor: Colors.white,
                          backgroundColor: Theme.of(context).primaryColor,
                          minimumSize: const Size(100, 50),
                        ),
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => const CongratsScreen()),
                          );
                        },
                        child: const Text('Continue'),
                      )
                      .animate()
                      .fadeIn(duration: 600.ms, delay: 300.ms)
                      .moveY(begin: 20, curve: Curves.easeOut),
            ),
          ],
        ),
      ),
    );
  }
}
