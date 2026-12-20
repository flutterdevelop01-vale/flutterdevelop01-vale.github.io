import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class StartupLoader extends StatefulWidget {
  final Widget child;

  const StartupLoader({super.key, required this.child});

  @override
  State<StartupLoader> createState() => _StartupLoaderState();
}

class _StartupLoaderState extends State<StartupLoader>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _isComplete = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this)
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed && mounted) {
          setState(() => _isComplete = true);
        }
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_isComplete) {
      return widget.child;
    }

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Center(
        child: Semantics(
          label: 'Loading portfolio',
          child: Lottie.asset(
            'assets/animations/loading.json',
            width: 180,
            height: 180,
            controller: _controller,
            repeat: false,
            onLoaded: (composition) {
              _controller
                ..duration = composition.duration
                ..forward(from: 0);
            },
          ),
        ),
      ),
    );
  }
}
