import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../shared/widgets/skeleton_loading/skeleton_loading.dart';
import '../skeletons/shop_skeletons.dart';
import '../wishlist/wishlist_screen.dart';
import '../your_order/your_order_screen.dart';
import 'about_us/about_us_section.dart';
import 'account_privacy/account_privacy_section.dart';
import 'address_book/address_book_screen.dart';
import 'change_password/change_password_modal.dart';
import 'edit_profile/edit_profile_modal.dart';
import 'login_registration/login_registration_modal.dart';
import 'need_help/need_help_modal.dart';
import 'profile_state/profile_controller.dart';
import 'profile_theme.dart';
import 'sell_on_udur/sell_on_udur_modal.dart';
import 'widgets/profile_branding.dart';
import 'widgets/profile_header.dart';
import 'widgets/profile_icons.dart';
import 'widgets/profile_menu_section.dart';
import 'widgets/profile_top_cards.dart';
import 'widgets/quick_actions.dart';

/// UDUR account / profile screen.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  static const Color pageBackground = ProfileTheme.pageBackground;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isLoggedIn = false;
  bool _isModalOpening = false;
  bool _isWishlistOpening = false;
  bool _isOrdersOpening = false;
  bool _isAddressBookOpening = false;
  bool _isEditProfileOpening = false;
  bool _isNeedHelpOpening = false;
  bool _isChangePasswordOpening = false;

  Future<void> _openLoginModal(BuildContext context, double scale) async {
    if (_isModalOpening) return;
    _isModalOpening = true;

    try {
      final String? contact = await showModalBottomSheet<String>(
        context: context,
        isScrollControlled: true,
        isDismissible: false,
        enableDrag: false,
        useSafeArea: false,
        backgroundColor: Colors.transparent,
        barrierColor: Colors.black54,
        builder: (BuildContext modalContext) {
          return PopScope<String>(
            canPop: false,
            onPopInvokedWithResult: (bool didPop, String? result) {
              if (!didPop) {
                final double keyboardInset = MediaQuery.viewInsetsOf(modalContext).bottom;
                if (keyboardInset > 0) {
                  FocusManager.instance.primaryFocus?.unfocus();
                }
              }
            },
            child: LoginRegistrationModal(scale: scale),
          );
        },
      );

      if (mounted && contact != null && contact.trim().isNotEmpty) {
        setState(() => _isLoggedIn = true);
        // Login keeps its existing behaviour; the phone now lives in the one
        // shared profile state so edits and login never diverge.
        unawaited(ProfileController.instance.setPhone(contact.trim()));
      }
    } finally {
      _isModalOpening = false;
    }
  }

  void _notifyUnavailable(BuildContext context, String label) {
    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            '$label is coming soon',
            style: const TextStyle(
              fontFamily: ProfileTheme.fontFamily,
              fontWeight: FontWeight.w600,
            ),
          ),
          duration: const Duration(milliseconds: 1400),
          behavior: SnackBarBehavior.floating,
          backgroundColor: ProfileTheme.textPrimary,
          margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );
  }

  Future<void> _openWishlist(BuildContext context) async {
    if (_isWishlistOpening) return;
    _isWishlistOpening = true;
    try {
      await Navigator.of(context).push<void>(
        MaterialPageRoute<void>(
          builder: (BuildContext context) => const WishlistScreen(),
        ),
      );
    } finally {
      if (mounted) {
        _isWishlistOpening = false;
      }
    }
  }

  Future<void> _openYourOrders(BuildContext context) async {
    if (_isOrdersOpening) return;
    _isOrdersOpening = true;
    try {
      await Navigator.of(context).push<void>(
        MaterialPageRoute<void>(
          builder: (BuildContext context) => const YourOrderScreen(),
        ),
      );
    } finally {
      if (mounted) {
        _isOrdersOpening = false;
      }
    }
  }

  Future<void> _openAddressBook(BuildContext context) async {
    if (_isAddressBookOpening) return;
    _isAddressBookOpening = true;
    try {
      await Navigator.of(context).push<void>(
        MaterialPageRoute<void>(
          builder: (BuildContext context) => const AddressBookScreen(),
        ),
      );
    } finally {
      if (mounted) _isAddressBookOpening = false;
    }
  }

  Future<void> _openEditProfile(double scale) async {
    if (_isEditProfileOpening) return;
    _isEditProfileOpening = true;
    try {
      await showEditProfileModal(context);
    } finally {
      if (mounted) _isEditProfileOpening = false;
    }
  }

  Future<void> _openNeedHelp(double scale) async {
    if (_isNeedHelpOpening) return;
    _isNeedHelpOpening = true;
    try {
      await showNeedHelpModal(context);
    } finally {
      if (mounted) _isNeedHelpOpening = false;
    }
  }

  Future<void> _openChangePassword(double scale) async {
    if (_isChangePasswordOpening) return;
    _isChangePasswordOpening = true;
    try {
      await showChangePasswordModal(context);
    } finally {
      if (mounted) _isChangePasswordOpening = false;
    }
  }

  void _openSellOnUdur(double scale) {
    SellOnUdurModal.show(context, scale);
  }

  void _logout() {
    FocusManager.instance.primaryFocus?.unfocus();
    if (!mounted) return;
    setState(() => _isLoggedIn = false);
    unawaited(
      ProfileController.instance.setPhone(kDefaultProfilePhone),
    );
  }

  ProfileMenuRow _menuRow(
    BuildContext context,
    double scale,
    ProfileIconDraw icon,
    String label, {
    VoidCallback? onTap,
  }) {
    return ProfileMenuRow(
      scale: scale,
      icon: ProfileGlyph(icon, size: 22 * scale),
      label: label,
      onTap: onTap ?? () => _notifyUnavailable(context, label),
    );
  }

  @override
  Widget build(BuildContext context) {
    final MediaQueryData media = MediaQuery.of(context);
    final double scale = ProfileTheme.scaleForWidth(media.size.width);
    final double bottomInset = media.padding.bottom;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
        systemNavigationBarColor: ProfileTheme.pageBackground,
        systemNavigationBarIconBrightness: Brightness.dark,
        systemNavigationBarDividerColor: Colors.transparent,
      ),
      child: ScreenSkeletonGate(
        skeleton: ProfileSkeleton(scale: scale),
        child: Scaffold(
        backgroundColor: ProfileTheme.pageBackground,
        body: SingleChildScrollView(
          physics: const ClampingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              ListenableBuilder(
                listenable: ProfileController.instance,
                builder: (BuildContext context, Widget? _) {
                  final ProfileData profile = ProfileController.instance.data;
                  return ProfileHeader(
                    scale: scale,
                    isLoggedIn: _isLoggedIn,
                    name: profile.name,
                    phone: profile.phone,
                    photoBytes: profile.photoBytes,
                    onBack: () => Navigator.of(context).maybePop(),
                    onLoginTap: () => _openLoginModal(context, scale),
                    onAvatarTap: () => _openEditProfile(scale),
                  );
                },
              ),
              SizedBox(height: 14 * scale),
              QuickActions(
                scale: scale,
                onOrdersTap: () => _openYourOrders(context),
                onWishlistTap: () {
                  _openWishlist(context);
                },
                onHelpTap: () => _openNeedHelp(scale),
              ),
              SizedBox(height: 13 * scale),
              AppUpdateCard(
                scale: scale,
                onTap: () => _notifyUnavailable(context, 'App update'),
              ),
              SizedBox(height: 15 * scale),
              AppearanceCard(scale: scale),
              SizedBox(height: 13 * scale),
              ProfileMenuSection(
                scale: scale,
                title: 'Your information',
                children: <Widget>[
                  _menuRow(
                    context,
                    scale,
                    ProfileIcons.addressBook,
                    'Address book',
                    onTap: () => _openAddressBook(context),
                  ),
                  _menuRow(
                    context,
                    scale,
                    ProfileIcons.heart,
                    'Your wishlist',
                    onTap: () {
                      _openWishlist(context);
                    },
                  ),
                  _menuRow(
                    context,
                    scale,
                    ProfileIcons.privacyLock,
                    'Change Password',
                    onTap: () => _openChangePassword(scale),
                  ),
                ],
              ),
              SizedBox(height: 13 * scale),
              ProfileMenuSection(
                scale: scale,
                title: 'Payment and coupons',
                children: <Widget>[
                  _menuRow(
                    context,
                    scale,
                    ProfileIcons.paymentCard,
                    'Payment settings',
                  ),
                ],
              ),
              SizedBox(height: 13 * scale),
              ProfileMenuSection(
                scale: scale,
                title: 'Other Information',
                children: <Widget>[
                  _menuRow(
                    context,
                    scale,
                    ProfileIcons.share,
                    'Share the app',
                  ),
                  AboutUsSection(scale: scale),
                  _menuRow(
                    context,
                    scale,
                    ProfileIcons.sellBasket,
                    'Sell on UDUR',
                    onTap: () => _openSellOnUdur(scale),
                  ),
                  AccountPrivacySection(scale: scale),
                  _menuRow(
                    context,
                    scale,
                    ProfileIcons.bell,
                    'Notification preferences',
                  ),
                  _menuRow(
                    context,
                    scale,
                    ProfileIcons.android,
                    'Manage beta program',
                  ),
                ],
              ),
              SizedBox(height: 21 * scale),
              LogoutCard(
                scale: scale,
                onTap: _logout,
              ),
              SizedBox(height: 52 * scale),
              ProfileBranding(scale: scale),
              SizedBox(height: 110 * scale + bottomInset),
            ],
          ),
        ),
      ),
      ),
    );
  }
}

