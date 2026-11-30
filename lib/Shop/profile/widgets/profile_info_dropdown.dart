import 'package:flutter/material.dart';

import 'profile_icons.dart';
import 'profile_menu_section.dart';

class ProfileInfoDropdown extends StatefulWidget {
  const ProfileInfoDropdown({
    super.key,
    required this.scale,
    required this.icon,
    required this.label,
    required this.content,
  });

  final double scale;
  final Widget icon;
  final String label;
  final Widget content;

  @override
  State<ProfileInfoDropdown> createState() => _ProfileInfoDropdownState();
}

class _ProfileInfoDropdownState extends State<ProfileInfoDropdown> {
  bool _expanded = false;

  void _toggle() {
    if (!mounted) return;
    setState(() => _expanded = !_expanded);
  }

  @override
  Widget build(BuildContext context) {
    final double scale = widget.scale;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        ProfileMenuRow(
          scale: scale,
          icon: widget.icon,
          label: widget.label,
          onTap: _toggle,
          showChevron: false,
          trailing: AnimatedRotation(
            turns: _expanded ? 0.75 : 0.25,
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOut,
            child: ProfileChevron(size: 15 * scale),
          ),
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          alignment: Alignment.topCenter,
          child: _expanded
              ? Padding(
                  padding: EdgeInsets.fromLTRB(46 * scale, 0, 14 * scale, 14 * scale),
                  child: widget.content,
                )
              : const SizedBox(width: double.infinity, height: 0),
        ),
      ],
    );
  }
}
