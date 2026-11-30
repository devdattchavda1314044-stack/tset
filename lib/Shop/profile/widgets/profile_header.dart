import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../profile_theme.dart';
import 'profile_icons.dart';

/// Yellow gradient header with the back button, avatar and account details.
class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    super.key,
    required this.scale,
    required this.onBack,
    this.onLoginTap,
    this.name = 'Your account',
    this.phone = '7878331246',
    this.isLoggedIn = false,
    this.photoBytes,
    this.onAvatarTap,
  });

  final double scale;
  final VoidCallback onBack;
  final VoidCallback? onLoginTap;
  final String name;
  final String phone;
  final bool isLoggedIn;

  /// Edited profile photo (decoded from local storage), when available.
  final Uint8List? photoBytes;

  /// Opens the Edit Profile sheet; the Home Screen profile icon navigation is
  /// untouched — it still opens this Profile Screen.
  final VoidCallback? onAvatarTap;

  @override
  Widget build(BuildContext context) {
    final double topInset = MediaQuery.paddingOf(context).top;

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(gradient: ProfileTheme.headerGradient),
      child: Column(
        children: <Widget>[
          SizedBox(height: topInset + 22 * scale),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16 * scale),
            child: Align(
              alignment: Alignment.centerLeft,
              child: _BackButton(scale: scale, onTap: onBack),
            ),
          ),
          SizedBox(height: 20 * scale),
          GestureDetector(
            onTap: onAvatarTap,
            child: Semantics(
              button: onAvatarTap != null,
              label: 'Edit profile photo',
              child: Container(
                width: 94 * scale,
                height: 94 * scale,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: <BoxShadow>[
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 12 * scale,
                      offset: Offset(0, 3 * scale),
                    ),
                  ],
                ),
                clipBehavior: Clip.antiAlias,
                child: photoBytes == null
                    ? Center(
                        child: ProfileGlyph(
                          ProfileIcons.person,
                          size: 54 * scale,
                          color: const Color(0xFF2D2D2D),
                        ),
                      )
                    : Image.memory(
                        photoBytes!,
                        fit: BoxFit.cover,
                        gaplessPlayback: true,
                      ),
              ),
            ),
          ),
          SizedBox(height: 11 * scale),
          Text(
            name,
            style: TextStyle(
              fontFamily: ProfileTheme.fontFamily,
              fontSize: 18.5 * scale,
              fontWeight: FontWeight.w800,
              height: 1.15,
              letterSpacing: -0.25 * scale,
              color: ProfileTheme.textPrimary,
            ),
          ),
          SizedBox(height: 2 * scale),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24 * scale),
            child: Text(
              phone,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: ProfileTheme.fontFamily,
                fontSize: 11.5 * scale,
                fontWeight: FontWeight.w600,
                height: 1.2,
                letterSpacing: 0.25 * scale,
                color: ProfileTheme.textSecondary,
              ),
            ),
          ),
          if (!isLoggedIn) ...<Widget>[
            SizedBox(height: 12 * scale),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16 * scale),
              child: SizedBox(
                width: double.infinity,
                height: 44 * scale,
                child: Material(
                  color: ProfileTheme.textPrimary,
                  borderRadius: BorderRadius.circular(12 * scale),
                  child: InkWell(
                    onTap: onLoginTap,
                    borderRadius: BorderRadius.circular(12 * scale),
                    child: Center(
                      child: Text(
                        'Login / Registration',
                        style: TextStyle(
                          fontFamily: ProfileTheme.fontFamily,
                          fontSize: 13.5 * scale,
                          fontWeight: FontWeight.w800,
                          height: 1.1,
                          letterSpacing: -0.1 * scale,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
          SizedBox(height: isLoggedIn ? 16 * scale : 14 * scale),
        ],
      ),
    );
  }
}

class _BackButton extends StatelessWidget {
  const _BackButton({required this.scale, required this.onTap});

  final double scale;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: const CircleBorder(),
      elevation: 0,
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Container(
          width: 40 * scale,
          height: 40 * scale,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: <BoxShadow>[
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 8 * scale,
                offset: Offset(0, 2 * scale),
              ),
            ],
          ),
          child: Center(
            child: ProfileGlyph(
              ProfileIcons.backArrow,
              size: 22 * scale,
              strokeWidth: 1.9,
            ),
          ),
        ),
      ),
    );
  }
}
