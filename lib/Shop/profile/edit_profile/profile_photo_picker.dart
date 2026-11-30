import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../widgets/profile_icons.dart';

/// Avatar with a small edit badge, used inside the Edit Profile sheet.
///
/// Displays the decoded shared profile photo when present, otherwise the
/// existing default profile glyph. Selecting is handled by the modal so the
/// original photo is retained when picking is cancelled.
class ProfilePhotoPicker extends StatelessWidget {
  const ProfilePhotoPicker({
    super.key,
    required this.scale,
    required this.photoBytes,
    required this.onTap,
  });

  final double scale;
  final Uint8List? photoBytes;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    const double avatar = 247.4; // 94 px on the 410 px reference width.
    const double badge = 66.0;

    return GestureDetector(
      onTap: onTap,
      child: Semantics(
        button: true,
        label: 'Change profile photo',
        child: SizedBox(
          width: avatar * scale,
          height: avatar * scale,
          child: Stack(
            clipBehavior: Clip.none,
            children: <Widget>[
              Positioned.fill(
                child: Container(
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
                            size: 142 * scale,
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
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  width: badge * scale,
                  height: badge * scale,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFF328616),
                  ),
                  child: Icon(
                    Icons.edit_rounded,
                    size: 34 * scale,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
