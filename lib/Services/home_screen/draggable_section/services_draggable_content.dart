import 'package:flutter/material.dart';

import '../../bottom_nav_bar/services_bottom_nav_bar.dart';
import '../category/services_category_section.dart';
import 'beauty_and_grooming/services_beauty_and_grooming_section.dart';
import 'christmas_services/christmas_services_section.dart';
import 'rent_and_hire/services_rent_and_hire_section.dart';
import 'services_business_listing_banner.dart';
import 'services_draggable_handle.dart';
import 'slider/services_slider_section.dart';
import 'trending_categories/services_trending_categories_section.dart';

/// Scrollable content of the permanent Services sheet.
///
/// Order matches the requested Services home layout: drag handle, 12-category
/// grid, promotional slider, business-listing banner, Christmas Services,
/// Beauty and Grooming, Rent & Hire, and Trending Categories near you. All
/// sections share this one [ListView], so they expand, collapse and scroll
/// together with the sheet. The [scrollController] is supplied by
/// [DraggableScrollableSheet] so it coordinates nested scrolling with sheet
/// expansion/collapse.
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
      children: <Widget>[
        const ServicesDraggableHandle(),
        const SizedBox(height: 8),
        const RepaintBoundary(child: ServicesCategorySection()),
        const SizedBox(height: 12),
        const RepaintBoundary(child: ServicesSliderSection()),
        const SizedBox(height: 12),
        const ServicesBusinessListingBanner(),
        const RepaintBoundary(child: ChristmasServicesSection()),
        const RepaintBoundary(child: ServicesBeautyAndGroomingSection()),
        const RepaintBoundary(child: ServicesRentAndHireSection()),
        const RepaintBoundary(child: ServicesTrendingCategoriesSection()),
      ],
    );
  }
}
