import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shake_x_app/services/battery_level_stream.dart';
import 'package:shake_x_app/services/shake_detector.dart';

class ShakePage extends StatefulWidget {
  const ShakePage({super.key});

  @override
  State<ShakePage> createState() => _ShakePageState();
}

class _ShakePageState extends State<ShakePage>
    with SingleTickerProviderStateMixin {
  // int _batteryLevel = 0;
  // final BatteryService _batteryService = BatteryService();

  String currentQuote = 'Shake your phone to get inspired!';
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  final List<String> quotes = [
    'The only way to do great work is to love what you do. - Steve Jobs',
    'Innovation distinguishes between a leader and a follower. - Steve Jobs',
    'Life is what happens when you\'re busy making other plans. - John Lennon',
    'The future belongs to those who believe in the beauty of their dreams. - Eleanor Roosevelt',
    'It is during our darkest moments that we must focus to see the light. - Aristotle',
    'The way to get started is to quit talking and begin doing. - Walt Disney',
    'Don\'t let yesterday take up too much of today. - Will Rogers',
    'You learn more from failure than from success. Don\'t let it stop you. - Unknown',
    'It\'s not whether you get knocked down, it\'s whether you get up. - Vince Lombardi',
    'People who are crazy enough to think they can change the world, are the ones who do. - Rob Siltanen',
  ];

  @override
  void initState() {
    super.initState();
    // _getBatteryLevel();

    _animationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.1).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    ShakeDetector().shakeStream.listen((_) {
      setState(() {
        currentQuote = quotes[Random().nextInt(quotes.length)];
      });
      _animationController.forward().then(
        (_) => _animationController.reverse(),
      );
    });
  }

  // Future<void> _getBatteryLevel() async {
  //   final int batteryLevel = await _batteryService.getBatteryLevel();
  //   setState(() {
  //     _batteryLevel = batteryLevel;
  //   });
  // }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shake to Get a Quote'),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.format_quote,
                size: 60,
                color: Theme.of(context).primaryColor,
              ),
              const SizedBox(height: 30),
              ScaleTransition(
                scale: _scaleAnimation,
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Theme.of(context).primaryColor.withOpacity(0.1),
                        Theme.of(context).primaryColor.withOpacity(0.05),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: Theme.of(context).primaryColor.withOpacity(0.3),
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Theme.of(context).primaryColor.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Text(
                    currentQuote,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w500,
                      fontStyle: FontStyle.italic,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              const SizedBox(height: 40),
              const Icon(Icons.phone_android, size: 40, color: Colors.grey),
              const SizedBox(height: 10),
              const Text(
                'Shake your device',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              StreamBuilder<int>(
                stream: BatteryLevelStream().batteryLevelStream,
                builder: (context, snapshot) {
                  if (!snapshot.hasData) return CircularProgressIndicator();
                  return Text(
                    'Battery Level: ${snapshot.data}%',
                    style: TextStyle(fontSize: 18, color: Colors.green),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
