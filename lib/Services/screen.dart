import 'package:flutter/material.dart';

import 'home_screen/services_home_screen.dart';

/// Compatibility entry point for the Services module.
///
/// The Shop bottom bar already pushes [ServicesScreen]; keeping this class
/// means the Shop module stays untouched while the Services module owns its
/// real home screen from here on.
class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ServicesHomeScreen();
  }
}
