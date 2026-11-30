import 'package:flutter/material.dart';

import '../../bottom_nav_bar/services_bottom_nav_bar.dart';
import '../six_boxes/services_six_boxes_section.dart';
import 'beauty_and_grooming/services_beauty_and_grooming_section.dart';
import 'cover_banner/services_monsoon_cover_banner.dart';
import 'rent_and_hire/services_rent_and_hire_section.dart';
import 'services_business_listing_banner.dart';
import 'services_draggable_handle.dart';
import 'trending_categories/services_trending_categories_section.dart';

/// Scrollable content of the permanent Services sheet.
///
/// Order matches the requested Services home layout: drag handle, six-box
/// campaign section, business-listing banner, Beauty and Grooming, Rent & Hire,
/// then Trending Categories near you. All sections share this one [ListView],
/// so they expand, collapse and scroll together with the sheet. The
/// [scrollController] is supplied by [DraggableScrollableSheet] so it
/// coordinates nested scrolling with sheet expansion/collapse.
class ServicesDraggableContent extends StatelessWidget {
  const ServicesDraggableContent({super.key, required this.scrollController});

  final ScrollController scrollController;

  @override
  Widget build(BuildContext context) {
    return ListView(
      controller: scrollController,
      physics: const ClampingScrollPhysics(),
      // The body extends behind the floating bar; keep the final row above it.
      padding: EdgeInsets.only(
        bottom: ServicesBottomNavBar.reservedHeight(context),
      ),
      children: const <Widget>[
        ServicesDraggableHandle(),
        RepaintBoundary(child: ServicesSixBoxesSection()),
        SizedBox(height: 10),
        ServicesBusinessListingBanner(),
        RepaintBoundary(child: ServicesBeautyAndGroomingSection()),
        RepaintBoundary(child: ServicesRentAndHireSection()),
        RepaintBoundary(child: ServicesTrendingCategoriesSection()),
        ServicesMonsoonCoverBanner(),
      ],
    );
  }
}
