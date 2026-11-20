import 'package:flutter/material.dart';

class StoryViewerFooter extends StatelessWidget {
  const StoryViewerFooter({
    super.key,
    this.location,
    this.caption,
    this.ctaLabel,
    this.creatorUsername,
    this.creatorAvatar,
  });

  final String? location;
  final String? caption;
  final String? ctaLabel;
  final String? creatorUsername;
  final String? creatorAvatar;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: Container(
        height: 334.0,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: <Color>[
              Color(0x00000000),
              Color(0xE0000000),
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(29.0, 0, 29.0, 44.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              if (location != null) ...[
                Text(
                  location!,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 11.0,
                    fontWeight: FontWeight.w500,
                    height: 16.0 / 11.0,
                    color: Color(0xFFE6E6E8),
                  ),
                ),
                const SizedBox(height: 11.0),
              ],
              if (creatorUsername != null && creatorAvatar != null) ...[
                Row(
                  children: <Widget>[
                    Container(
                      width: 34.0,
                      height: 34.0,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0x99FFFFFF),
                          width: 1.0,
                        ),
                      ),
                      child: ClipOval(
                        child: Image.asset(
                          creatorAvatar!,
                          width: 34.0,
                          height: 34.0,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(width: 9.0),
                    Flexible(
                      child: Text(
                        creatorUsername!,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 14.0,
                          fontWeight: FontWeight.w600,
                          height: 20.0 / 14.0,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(width: 9.0),
                    if (ctaLabel != null)
                      Container(
                        height: 28.0,
                        padding: const EdgeInsets.symmetric(horizontal: 12.0),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: const Color(0xA6FFFFFF),
                            width: 1.0,
                          ),
                          borderRadius: BorderRadius.circular(6.0),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          ctaLabel!,
                          style: const TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 12.0,
                            fontWeight: FontWeight.w600,
                            height: 16.0 / 12.0,
                            color: Colors.white,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 16.0),
              ],
              if (caption != null) ...[
                Text(
                  caption!,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14.0,
                    fontWeight: FontWeight.w400,
                    height: 20.0 / 14.0,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8.0),
                const Text(
                  'more',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 12.0,
                    fontWeight: FontWeight.w500,
                    height: 16.0 / 12.0,
                    color: Color(0xFFD4D4D8),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
