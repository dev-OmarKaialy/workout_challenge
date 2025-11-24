import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:workout_challenge/onboarding_data_model.dart';

class WorkoutTrackerScreen extends StatefulWidget {
  const WorkoutTrackerScreen({super.key});

  @override
  State<WorkoutTrackerScreen> createState() => _WorkoutTrackerScreenState();
}

class _WorkoutTrackerScreenState extends State<WorkoutTrackerScreen>
    with SingleTickerProviderStateMixin {
  final List<OnboardingDataModel> data = [
    OnboardingDataModel(
      title: 'Fullbody Workout',
      desc: '11 Exercises | 32mins',
      image: 'assets/images/vector1.png',
    ),
    OnboardingDataModel(
      title: 'Lowebody Workout',
      desc: '12 Exercises | 40mins',
      image: 'assets/images/vector0.png',
    ),
    OnboardingDataModel(
      title: 'AB Workout',
      desc: '14 Exercises | 20mins',
      image: 'assets/images/vector2.png',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        bottom: PreferredSize(preferredSize: Size(double.infinity, 30), child: SizedBox()),
        title: Text('Workout Tracker', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        leading: IconButton.filled(
          color: Colors.black,
          style: IconButton.styleFrom(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            backgroundColor: Colors.white,
          ),
          onPressed: () {},
          icon: Icon(Icons.arrow_back_ios_new_rounded),
        ),
      ),
      body: Container(
        color: Theme.of(context).primaryColor,
        child: BottomSheet(
          enableDrag: false,

          showDragHandle: true,
          animationController: AnimationController.unbounded(vsync: this),
          onClosing: () {},
          builder: (context) => SingleChildScrollView(
            padding: EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                CustomCard(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text(
                        'Daily Workout Schedule',
                      ).animate().fadeIn(duration: 400.ms).slideX(begin: -0.3),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 4),
                          minimumSize: Size(10, 10),
                          backgroundColor: Color(0xff7AA8CD),
                          foregroundColor: Colors.white,
                        ),
                        onPressed: () {},
                        child: Text('Check').animate().fadeIn(duration: 400.ms).slideX(begin: 0.3),
                      ),
                    ],
                  ),
                ).animate().fadeIn(duration: 400.ms).slideY(begin: -0.1),
                SizedBox(height: 25),
                Text(
                  'What Do You Want to Train?',
                  style: TextTheme.of(context).titleLarge?.copyWith(fontWeight: FontWeight.bold),
                ).animate().fadeIn(duration: 500.ms).slideY(begin: -0.2),
                SizedBox(height: 10),
                Column(
                  children: List.generate(
                    data.length,
                    (i) => CustomCard(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              SizedBox(width: 50),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 19),
                                  Text(
                                    data[i].title,
                                    style: TextTheme.of(
                                      context,
                                    ).titleSmall?.copyWith(fontWeight: FontWeight.bold),
                                  ),
                                  Text(data[i].desc),
                                ],
                              ),
                            ],
                          ),
                          Container(
                            height: 100,
                            width: 100,
                            clipBehavior: Clip.none,
                            decoration: BoxDecoration(
                              color: Colors.white30,
                              shape: BoxShape.circle,
                            ),
                            child: Image.asset(data[i].image),
                          ),
                        ],
                      ),
                    ).animate().fadeIn(duration: 500.ms, delay: (i * 150).ms).slideY(begin: 0.2),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class CustomCard extends StatelessWidget {
  const CustomCard({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Color(0x555F825C),
      elevation: 0,
      child: Padding(padding: const EdgeInsets.all(8.0), child: child),
    );
  }
}
