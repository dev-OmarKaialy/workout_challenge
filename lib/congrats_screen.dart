import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:workout_challenge/workout_tracker_screen.dart';

class CongratsScreen extends StatelessWidget {
  const CongratsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Background & Main Image
            Container(
              alignment: Alignment.bottomCenter,
              clipBehavior: Clip.hardEdge,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/background.png'),
                  fit: BoxFit.contain,
                ),
              ),
              height: 500,
              child: Image.asset('assets/images/congrats.png', width: 250, fit: BoxFit.fitWidth)
                  .animate()
                  .fadeIn(duration: 800.ms)
                  .slideY(begin: 0.3, duration: 800.ms, curve: Curves.easeOut),
            ),

            SizedBox(height: 16),

            // Title Text
            Center(
              child: Text(
                'Congrats On Start With Us!!',
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.2, delay: 300.ms),
            ),

            SizedBox(height: 8),

            // Subtitle Text
            Center(
              child: SizedBox(
                width: 300,
                child: Text(
                  'You are all set now, let’s reach your goals together with us',
                  textAlign: TextAlign.center,
                ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.2, delay: 500.ms),
              ),
            ),

            Spacer(),

            // Continue Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child:
                  ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          foregroundColor: Colors.white,
                          backgroundColor: Theme.of(context).primaryColor,
                          minimumSize: Size(100, 50),
                        ),
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => WorkoutTrackerScreen()),
                          );
                        },
                        child: const Text('Continue'),
                      )
                      .animate()
                      .fadeIn(duration: 600.ms)
                      .slideY(begin: 0.3, delay: 700.ms, curve: Curves.easeOut),
            ),

            Spacer(),
          ],
        ),
      ),
    );
  }
}
