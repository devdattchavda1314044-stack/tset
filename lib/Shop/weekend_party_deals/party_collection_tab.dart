import 'package:flutter/material.dart';

import 'party_collection_data.dart';

class PartyCollectionTab extends StatelessWidget {
  const PartyCollectionTab({
    required this.data,
    required this.scale,
    super.key,
  });

  final PartyCollectionData data;
  final double scale;

  @override
  Widget build(BuildContext context) {
    final double height = data.selected ? 78 : 74;
    final Color tabColor = data.selected
        ? const Color(0xFF850C30)
        : const Color(0xFFC8A364);
    final Color labelColor = data.selected
        ? const Color(0xFFFFFFFF)
        : const Color(0xFFFFF7DE);
    final Color textColor = data.selected
        ? const Color(0xFF950738)
        : const Color(0xFF36363D);
    final FontWeight textWeight = data.selected
        ? FontWeight.w700
        : FontWeight.w400;

    return SizedBox(
      width: data.width * scale,
      height: height * scale,
      child: ClipRRect(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(23 * scale),
          topRight: Radius.circular(23 * scale),
        ),
        child: Container(
          color: tabColor,
          padding: EdgeInsets.only(top: 3 * scale),
          child: Column(
            children: [
              SizedBox(
                height: 10 * scale,
                child: Center(
                  child: Text(
                    data.startingPrice,
                    maxLines: 1,
                    textAlign: TextAlign.center,
                    textHeightBehavior: const TextHeightBehavior(
                      applyHeightToFirstAscent: false,
                      applyHeightToLastDescent: false,
                    ),
                    style: TextStyle(
                      color: const Color(0xFFFFFFFF),
                      fontFamily: 'Inter',
                      fontSize: 8 * scale,
                      fontWeight: FontWeight.w600,
                      height: 1.0,
                      letterSpacing: 0,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 5 * scale),
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 7 * scale),
                  decoration: BoxDecoration(
                    color: labelColor,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(22 * scale),
                      topRight: Radius.circular(22 * scale),
                    ),
                  ),
                  child: Row(
                    children: [
                      ClipRect(
                        child: SizedBox(
                          width: 37 * scale,
                          height: 45 * scale,
                          child: Image.asset(
                            data.thumbnailAsset,
                            fit: BoxFit.fill,
                          ),
                        ),
                      ),
                      SizedBox(width: 7 * scale),
                      Expanded(
                        child: Text(
                          data.name,
                          maxLines: 2,
                          style: TextStyle(
                            color: textColor,
                            fontFamily: 'Inter',
                            fontSize: 10 * scale,
                            fontWeight: textWeight,
                            height: 14 / 10,
                          ),
                        ),
                      ),
                    ],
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
