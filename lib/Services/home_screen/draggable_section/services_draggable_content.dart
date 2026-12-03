import 'package:flutter/material.dart';

import '../../bottom_nav_bar/services_bottom_nav_bar.dart';
import '../six_boxes/services_six_boxes_section.dart';
import 'beauty_and_grooming/services_beauty_and_grooming_section.dart';
import 'christmas_services/christmas_services_section.dart';
import 'cover_banner/services_monsoon_video_banner.dart';
import 'rent_and_hire/services_rent_and_hire_section.dart';
import 'services_business_listing_banner.dart';
import 'services_draggable_handle.dart';
import 'trending_categories/services_trending_categories_section.dart';

/// Scrollable content of the permanent Services sheet.
///
/// Order matches the requested Services home layout: drag handle, six-box
/// campaign section, business-listing banner, Christmas Services, Beauty and
/// Grooming, Rent & Hire, Trending Categories near you, then the compact
/// Monsoon video banner. All sections share this one [ListView], so they
/// expand, collapse and scroll together with the sheet. The [scrollController]
/// is supplied by [DraggableScrollableSheet] so it coordinates nested scrolling
/// with sheet expansion/collapse, and [sheetController] lets the video banner
/// detect when a sheet resize reveals or hides it.
class ServicesDraggableContent extends StatelessWidget {
  const ServicesDraggableContent({
    super.key,
    required this.scrollController,
    this.sheetController,
  });

  final ScrollController scrollController;
  final DraggableScrollableController? sheetController;

  @override
  Widget build(BuildContext context) {
    return ListView(
      controller: scrollController,
      physics: const ClampingScrollPhysics(),
      // The body extends behind the floating bar; keep the final row above it.
      padding: EdgeInsets.only(
        bottom: ServicesBottomNavBar.reservedHeight(context),
      ),
      children: <Widget>[
        const ServicesDraggableHandle(),
        const RepaintBoundary(child: ServicesSixBoxesSection()),
        const SizedBox(height: 10),
        const ServicesBusinessListingBanner(),
        const RepaintBoundary(child: ChristmasServicesSection()),
        const RepaintBoundary(child: ServicesBeautyAndGroomingSection()),
        const RepaintBoundary(child: ServicesRentAndHireSection()),
        const RepaintBoundary(child: ServicesTrendingCategoriesSection()),
        ServicesMonsoonVideoBanner(
          scrollController: scrollController,
          sheetController: sheetController,
        ),
      ],
    );
  }
}
