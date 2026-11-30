import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../product_details_visibility.dart';
import '../../../shared/widgets/skeleton_loading/screen_skeleton_gate.dart';
import '../../widgets/app_bottom_sheet/app_sheet_fields.dart';
import 'address_book_header.dart';
import 'address_book_skeleton.dart';
import 'address_card.dart';
import 'address_controller.dart';
import 'address_form_modal.dart';
import 'address_model.dart';

/// Full-screen saved-address manager, styled after the Order History screen.
class AddressBookScreen extends StatefulWidget {
  const AddressBookScreen({super.key});

  @override
  State<AddressBookScreen> createState() => _AddressBookScreenState();
}

class _AddressBookScreenState extends State<AddressBookScreen> {
  ValueNotifier<bool>? _detailsVisibility;
  bool? _previousDetailsVisibility;
  bool _visibilityCaptured = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_visibilityCaptured) return;
    _visibilityCaptured = true;
    // This pushed route must not show the shell's bottom bar or floating View
    // Cart button. Restore the previous value when the route pops.
    _detailsVisibility = ProductDetailsVisibility.maybeOf(context);
    _previousDetailsVisibility = _detailsVisibility?.value;
    _detailsVisibility?.value = true;
  }

  @override
  void dispose() {
    _detailsVisibility?.value = _previousDetailsVisibility ?? false;
    super.dispose();
  }

  Future<void> _openForm([Address? address]) async {
    await showAddressFormModal(context, address: address);
  }

  Future<void> _confirmDelete(Address address) async {
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Delete address?'),
          content: Text(
            'Remove ${address.type.label} address for ${address.fullName}?',
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text(
                'Delete',
                style: TextStyle(color: Color(0xFFD32F2F)),
              ),
            ),
          ],
        );
      },
    );
    if (confirmed == true && mounted) {
      AddressController.instance.remove(address.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final double bottomInset = MediaQuery.paddingOf(context).bottom;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: ScreenSkeletonGate(
        skeleton: const AddressBookSkeleton(),
        child: Scaffold(
          backgroundColor: const Color(0xFFF4F5F8),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              AddressBookHeader(
                onBack: () => Navigator.of(context).maybePop(),
              ),
              Expanded(
                child: ListenableBuilder(
                  listenable: AddressController.instance,
                  builder: (BuildContext context, Widget? _) {
                    final List<Address> addresses =
                        AddressController.instance.addresses;
                    return ListView.builder(
                      physics: const ClampingScrollPhysics(),
                      padding: EdgeInsets.only(bottom: 24.0 + bottomInset),
                      itemCount: addresses.isEmpty ? 2 : addresses.length + 1,
                      itemBuilder: (BuildContext context, int index) {
                        if (index == 0) {
                          return Padding(
                            padding: const EdgeInsets.fromLTRB(
                              16.0,
                              14.0,
                              16.0,
                              14.0,
                            ),
                            child: AppSheetActionButton(
                              label: 'Add New Address',
                              onTap: () => _openForm(),
                              height: 122.0,
                              fontSize: 36.0,
                            ),
                          );
                        }
                        if (addresses.isEmpty) {
                          return const Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 24.0,
                              vertical: 60.0,
                            ),
                            child: Column(
                              children: <Widget>[
                                Icon(
                                  Icons.location_off_outlined,
                                  size: 48.0,
                                  color: Color(0xFF9CA3AF),
                                ),
                                SizedBox(height: 12.0),
                                Text(
                                  'No saved addresses',
                                  style: TextStyle(
                                    fontSize: 16.0,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF1F2937),
                                  ),
                                ),
                                SizedBox(height: 6.0),
                                Text(
                                  'Add an address to make checkout faster.',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 13.5,
                                    color: Color(0xFF6B7280),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }
                        final Address address = addresses[index - 1];
                        return AddressCard(
                          address: address,
                          onSetPrimary: () =>
                              AddressController.instance.setPrimary(address.id),
                          onEdit: () => _openForm(address),
                          onDelete: () => _confirmDelete(address),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
