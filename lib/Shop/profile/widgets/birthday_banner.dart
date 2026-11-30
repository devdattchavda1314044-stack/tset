import 'package:flutter/material.dart';

import '../profile_theme.dart';
import 'profile_icons.dart';

/// Warm birthday prompt shown below the profile header.
class BirthdayBanner extends StatelessWidget {
  const BirthdayBanner({
    super.key,
    required this.scale,
    this.onTap,
    this.title = 'Add your birthday',
    this.actionLabel = 'Enter details',
  });

  final double scale;
  final VoidCallback? onTap;
  final String title;
  final String actionLabel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 14 * scale),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(12 * scale),
        clipBehavior: Clip.antiAlias,
        child: Ink(
          height: 64 * scale,
          decoration: BoxDecoration(
            gradient: ProfileTheme.birthdayGradient,
            borderRadius: BorderRadius.circular(12 * scale),
          ),
          child: InkWell(
            onTap: onTap,
            child: Stack(
              children: <Widget>[
                Positioned(
                  left: 17 * scale,
                  top: 0,
                  bottom: 0,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        title,
                        style: TextStyle(
                          fontFamily: ProfileTheme.fontFamily,
                          fontSize: 14 * scale,
                          fontWeight: FontWeight.w800,
                          height: 1.1,
                          letterSpacing: -0.2 * scale,
                          color: ProfileTheme.textPrimary,
                        ),
                      ),
                      SizedBox(height: 4 * scale),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          Text(
                            actionLabel,
                            style: TextStyle(
                              fontFamily: ProfileTheme.fontFamily,
                              fontSize: 12 * scale,
                              fontWeight: FontWeight.w800,
                              height: 1.1,
                              color: ProfileTheme.green,
                            ),
                          ),
                          SizedBox(width: 2 * scale),
                          PlayTriangle(
                            height: 10 * scale,
                            color: ProfileTheme.green,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Positioned(
                  right: 10 * scale,
                  bottom: 0,
                  child: BirthdayCakeArt(
                    width: 110 * scale,
                    height: 64 * scale,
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
