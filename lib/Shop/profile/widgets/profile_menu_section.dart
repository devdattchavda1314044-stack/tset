import 'package:flutter/material.dart';

import '../profile_theme.dart';
import 'profile_icons.dart';

/// A single tappable row inside a profile section card.
class ProfileMenuRow extends StatelessWidget {
  const ProfileMenuRow({
    super.key,
    required this.scale,
    required this.icon,
    required this.label,
    this.onTap,
    this.trailing,
    this.showChevron = true,
  });

  final double scale;
  final Widget icon;
  final String label;
  final VoidCallback? onTap;
  final Widget? trailing;
  final bool showChevron;

  static const double referenceHeight = 45.8;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: referenceHeight * scale,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.only(left: 12 * scale, right: 13 * scale),
            child: Row(
              children: <Widget>[
                SizedBox(
                  width: 22 * scale,
                  height: 22 * scale,
                  child: Center(child: icon),
                ),
                SizedBox(width: 12 * scale),
                Expanded(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: ProfileTheme.rowLabel(scale),
                  ),
                ),
                ?trailing,
                if (showChevron) ...<Widget>[
                  SizedBox(width: 6 * scale),
                  ProfileChevron(size: 15 * scale),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// White rounded card containing a heading and a list of menu rows.
class ProfileMenuSection extends StatelessWidget {
  const ProfileMenuSection({
    super.key,
    required this.scale,
    required this.title,
    required this.children,
  });

  final double scale;
  final String title;
  final List<Widget> children;

  static const double headerHeight = 45.0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> content = <Widget>[
      SizedBox(
        height: headerHeight * scale,
        child: Align(
          alignment: Alignment.centerLeft,
          child: Padding(
            padding: EdgeInsets.only(left: 13 * scale, right: 13 * scale),
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: ProfileTheme.sectionTitle(scale),
            ),
          ),
        ),
      ),
    ];

    for (int i = 0; i < children.length; i++) {
      if (i > 0) {
        content.add(
          Container(
            height: 0.8 * scale,
            color: ProfileTheme.divider,
          ),
        );
      }
      content.add(children[i]);
    }

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 13 * scale),
      child: Container(
        decoration: BoxDecoration(
          color: ProfileTheme.card,
          borderRadius: BorderRadius.circular(12 * scale),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: content,
        ),
      ),
    );
  }
}
