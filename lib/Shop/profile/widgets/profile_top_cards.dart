import 'package:flutter/material.dart';

import '../../../theme/app_theme_controller.dart';
import '../profile_theme.dart';
import 'profile_icons.dart';

/// "App update available" card with the version pill.
class AppUpdateCard extends StatelessWidget {
  const AppUpdateCard({
    super.key,
    required this.scale,
    this.version = 'v18.41.1',
    this.onTap,
  });

  final double scale;
  final String version;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final BorderRadius radius = BorderRadius.circular(12 * scale);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16 * scale),
      child: SizedBox(
        height: 61 * scale,
        child: Material(
          color: ProfileTheme.card,
          borderRadius: radius,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 12 * scale),
              child: Row(
                children: <Widget>[
                  Container(
                    width: 38 * scale,
                    height: 38 * scale,
                    decoration: BoxDecoration(
                      color: ProfileTheme.tileBlue,
                      borderRadius: BorderRadius.circular(9 * scale),
                    ),
                    child: Center(
                      child: ProfileGlyph(
                        ProfileIcons.phone,
                        size: 22 * scale,
                      ),
                    ),
                  ),
                  SizedBox(width: 10 * scale),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          'App update available',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: ProfileTheme.fontFamily,
                            fontSize: 11.5 * scale,
                            fontWeight: FontWeight.w700,
                            height: 1.1,
                            letterSpacing: -0.1 * scale,
                            color: ProfileTheme.textPrimary,
                          ),
                        ),
                        SizedBox(height: 4 * scale),
                        Text(
                          'bug fixes and improvements',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: ProfileTheme.fontFamily,
                            fontSize: 10.0 * scale,
                            fontWeight: FontWeight.w600,
                            height: 1.1,
                            color: ProfileTheme.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 8 * scale),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 6 * scale,
                      vertical: 4 * scale,
                    ),
                    decoration: BoxDecoration(
                      color: ProfileTheme.mintBackground,
                      borderRadius: BorderRadius.circular(5 * scale),
                    ),
                    child: Text(
                      version,
                      style: TextStyle(
                        fontFamily: ProfileTheme.fontFamily,
                        fontSize: 8.8 * scale,
                        fontWeight: FontWeight.w800,
                        height: 1.0,
                        color: ProfileTheme.mintText,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Generic single-row white card used by SBI, appearance, content
/// preferences and logout.
class ProfileRowCard extends StatelessWidget {
  const ProfileRowCard({
    super.key,
    required this.scale,
    required this.icon,
    required this.label,
    this.onTap,
    this.height = 44,
    this.horizontalMargin = 16,
    this.trailing,
    this.showChevron = true,
    this.borderColor,
    this.borderWidth = 1.6,
    this.labelFontSize = 12.0,
  });

  final double scale;
  final Widget icon;
  final String label;
  final VoidCallback? onTap;
  final double height;
  final double horizontalMargin;
  final Widget? trailing;
  final bool showChevron;
  final Color? borderColor;
  final double borderWidth;
  final double labelFontSize;

  @override
  Widget build(BuildContext context) {
    final BorderRadius radius = BorderRadius.circular(12 * scale);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: horizontalMargin * scale),
      child: Container(
        height: height * scale,
        decoration: BoxDecoration(
          color: ProfileTheme.card,
          borderRadius: radius,
          border: borderColor == null
              ? null
              : Border.all(color: borderColor!, width: borderWidth * scale),
        ),
        clipBehavior: Clip.antiAlias,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 14 * scale),
              child: Row(
                children: <Widget>[
                  SizedBox(
                    width: 22 * scale,
                    height: 22 * scale,
                    child: Center(child: icon),
                  ),
                  SizedBox(width: 8 * scale),
                  Expanded(
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: ProfileTheme.fontFamily,
                        fontSize: labelFontSize * scale,
                        fontWeight: FontWeight.w700,
                        height: 1.1,
                        letterSpacing: -0.05 * scale,
                        color: ProfileTheme.textPrimary,
                      ),
                    ),
                  ),
                  ?trailing,
                  if (showChevron) ...<Widget>[
                    SizedBox(width: 5 * scale),
                    ProfileChevron(size: 15 * scale),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Appearance card with an expandable Light / Dark / System dropdown.
class AppearanceCard extends StatefulWidget {
  const AppearanceCard({
    super.key,
    required this.scale,
  });

  final double scale;

  @override
  State<AppearanceCard> createState() => _AppearanceCardState();
}

class _AppearanceCardState extends State<AppearanceCard>
    with SingleTickerProviderStateMixin {
  bool _expanded = false;
  late final AnimationController _controller;
  late final Animation<double> _expandAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 220),
    );
    _expandAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() {
      _expanded = !_expanded;
      if (_expanded) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });
  }

  Future<void> _select(ThemeMode mode) async {
    await AppThemeController.instance.setMode(mode);
  }

  @override
  Widget build(BuildContext context) {
    final double scale = widget.scale;
    final BorderRadius radius = BorderRadius.circular(12 * scale);

    return ListenableBuilder(
      listenable: AppThemeController.instance,
      builder: (BuildContext context, Widget? _) {
        final AppThemeController theme = AppThemeController.instance;
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 16 * scale),
          child: Container(
            decoration: BoxDecoration(
              color: ProfileTheme.card,
              borderRadius: radius,
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: <Widget>[
                Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: _toggle,
                    child: SizedBox(
                      height: 44 * scale,
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 14 * scale),
                        child: Row(
                          children: <Widget>[
                            SizedBox(
                              width: 22 * scale,
                              height: 22 * scale,
                              child: Center(
                                child: ProfileGlyph(
                                  ProfileIcons.sun,
                                  size: 24 * scale,
                                ),
                              ),
                            ),
                            SizedBox(width: 8 * scale),
                            Expanded(
                              child: Text(
                                'Appearance',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontFamily: ProfileTheme.fontFamily,
                                  fontSize: 12.0 * scale,
                                  fontWeight: FontWeight.w700,
                                  height: 1.1,
                                  letterSpacing: -0.05 * scale,
                                  color: ProfileTheme.textPrimary,
                                ),
                              ),
                            ),
                            Text(
                              theme.label,
                              style: TextStyle(
                                fontFamily: ProfileTheme.fontFamily,
                                fontSize: 10.5 * scale,
                                fontWeight: FontWeight.w800,
                                height: 1.0,
                                letterSpacing: 0.3 * scale,
                                color: ProfileTheme.appearanceValue,
                              ),
                            ),
                            SizedBox(width: 3 * scale),
                            RotationTransition(
                              turns: Tween<double>(begin: 0, end: 0.5)
                                  .animate(_expandAnimation),
                              child: ProfileChevron(
                                size: 14 * scale,
                                color: ProfileTheme.appearanceValue,
                                down: true,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                SizeTransition(
                  sizeFactor: _expandAnimation,
                  alignment: Alignment.topCenter,
                  child: Column(
                    children: <Widget>[
                      Divider(
                        height: 1 * scale,
                        thickness: 1 * scale,
                        color: ProfileTheme.divider,
                      ),
                      _AppearanceOption(
                        scale: scale,
                        label: 'Light',
                        selected: theme.mode == ThemeMode.light,
                        onTap: () => _select(ThemeMode.light),
                      ),
                      _AppearanceOption(
                        scale: scale,
                        label: 'Dark',
                        selected: theme.mode == ThemeMode.dark,
                        onTap: () => _select(ThemeMode.dark),
                      ),
                      _AppearanceOption(
                        scale: scale,
                        label: 'System',
                        selected: theme.mode == ThemeMode.system,
                        onTap: () => _select(ThemeMode.system),
                      ),
                      SizedBox(height: 4 * scale),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _AppearanceOption extends StatelessWidget {
  const _AppearanceOption({
    required this.scale,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final double scale;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: 40 * scale,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 14 * scale),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: Text(
                    label,
                    style: TextStyle(
                      fontFamily: ProfileTheme.fontFamily,
                      fontSize: 12.0 * scale,
                      fontWeight: FontWeight.w700,
                      height: 1.1,
                      color: ProfileTheme.textPrimary,
                    ),
                  ),
                ),
                Container(
                  width: 18 * scale,
                  height: 18 * scale,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: selected
                          ? ProfileTheme.green
                          : ProfileTheme.chevron,
                      width: 1.8 * scale,
                    ),
                  ),
                  child: selected
                      ? Center(
                          child: Container(
                            width: 9 * scale,
                            height: 9 * scale,
                            decoration: const BoxDecoration(
                              color: ProfileTheme.green,
                              shape: BoxShape.circle,
                            ),
                          ),
                        )
                      : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Content preferences card with the green outline and NEW badge.
class ContentPreferencesCard extends StatelessWidget {
  const ContentPreferencesCard({
    super.key,
    required this.scale,
    this.onTap,
  });

  final double scale;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ProfileRowCard(
      scale: scale,
      height: 48,
      icon: ProfileGlyph(ProfileIcons.sliders, size: 22 * scale),
      label: 'Content preferences',
      onTap: onTap,
      borderColor: ProfileTheme.borderGreen,
      trailing: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 7 * scale,
          vertical: 4 * scale,
        ),
        decoration: BoxDecoration(
          color: ProfileTheme.badgeGreen,
          borderRadius: BorderRadius.circular(5 * scale),
        ),
        child: Text(
          'NEW',
          style: TextStyle(
            fontFamily: ProfileTheme.fontFamily,
            fontSize: 9 * scale,
            fontWeight: FontWeight.w800,
            height: 1.0,
            letterSpacing: 0.3 * scale,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

/// Eternal SBI Credit Card row.
class CreditCardRow extends StatelessWidget {
  const CreditCardRow({super.key, required this.scale, this.onTap});

  final double scale;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ProfileRowCard(
      scale: scale,
      height: 44,
      icon: ProfileGlyph(
        ProfileIcons.creditCardPortrait,
        size: 23 * scale,
      ),
      label: 'Eternal SBI Credit Card',
      onTap: onTap,
      labelFontSize: 11.5,
    );
  }
}

/// Log out card.
class LogoutCard extends StatelessWidget {
  const LogoutCard({super.key, required this.scale, this.onTap});

  final double scale;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ProfileRowCard(
      scale: scale,
      height: 46,
      horizontalMargin: 13,
      icon: ProfileGlyph(ProfileIcons.logout, size: 21 * scale),
      label: 'Log out',
      onTap: onTap,
      labelFontSize: 12.0,
    );
  }
}
