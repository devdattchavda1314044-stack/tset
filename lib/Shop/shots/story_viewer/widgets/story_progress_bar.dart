import 'package:flutter/material.dart';

class StoryProgressBar extends StatelessWidget {
  const StoryProgressBar({
    super.key,
    required this.segmentCount,
    required this.currentSegment,
    required this.progressAnimation,
  });

  final int segmentCount;
  final int currentSegment;
  final Animation<double>? progressAnimation;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: SizedBox(
        height: 3.0,
        child: Row(
          children: List.generate(
            segmentCount,
            (int index) => Expanded(
              child: Padding(
                padding: EdgeInsets.only(
                  left: index == 0 ? 0 : 2.0,
                  right: index == segmentCount - 1 ? 0 : 2.0,
                ),
                child: _buildSegment(index),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSegment(int index) {
    if (index < currentSegment) {
      return Container(
        height: 3.0,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(2.0),
        ),
      );
    } else if (index == currentSegment) {
      return AnimatedBuilder(
        animation: progressAnimation ?? const AlwaysStoppedAnimation(0.0),
        builder: (BuildContext context, Widget? child) {
          return Stack(
            children: <Widget>[
              Container(
                height: 3.0,
                decoration: BoxDecoration(
                  color: const Color(0x59FFFFFF),
                  borderRadius: BorderRadius.circular(2.0),
                ),
              ),
              FractionallySizedBox(
                widthFactor: progressAnimation?.value ?? 0.0,
                child: Container(
                  height: 3.0,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(2.0),
                  ),
                ),
              ),
            ],
          );
        },
      );
    } else {
      return Container(
        height: 3.0,
        decoration: BoxDecoration(
          color: const Color(0x59FFFFFF),
          borderRadius: BorderRadius.circular(2.0),
        ),
      );
    }
  }
}
