import 'package:flutter/material.dart';

class ProductSellerInfoTab extends StatelessWidget {
  const ProductSellerInfoTab({
    super.key,
    required this.scale,
    this.shopName,
    this.sellerName,
    this.phone,
    this.whatsapp,
    this.address,
    this.operatingHours,
    this.businessType,
    this.services,
  });

  final double scale;
  final String? shopName;
  final String? sellerName;
  final String? phone;
  final String? whatsapp;
  final String? address;
  final String? operatingHours;
  final String? businessType;
  final List<String>? services;

  double s(double v) => v * scale;

  static const Color _textColor = Color(0xFF222222);
  static const Color _mutedColor = Color(0xFF6B7280);
  static const Color _dividerColor = Color(0xFFF0F1F5);
  static const Color _brandColor = Color(0xFFE30A1A);
  static const Color _strokeColor = Color(0xFFE5E8F0);
  static const Color _accentPurple = Color(0xFF6C38CC);

  void _handleCall(BuildContext context) {
    if (phone != null && phone!.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Calling $phone...'),
          duration: const Duration(seconds: 2),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Seller phone number is currently not provided.'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  void _handleWhatsapp(BuildContext context) {
    if (whatsapp != null && whatsapp!.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Opening WhatsApp chat with $whatsapp...'),
          duration: const Duration(seconds: 2),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('WhatsApp contact is not enabled for this seller.'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  void _handleMap(BuildContext context) {
    if (address != null && address!.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Opening map for $address...'),
          duration: const Duration(seconds: 2),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Map location is not provided for this seller.'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final effectiveShopName = shopName ?? 'Parax Official Store';
    final effectiveSellerName = sellerName ?? 'Parax Retailers India';
    final effectiveBusinessType = businessType ?? 'Authorized Brand Partner';
    final effectiveHours = operatingHours ?? 'Mon – Sun: 09:00 AM – 09:30 PM';
    final effectiveAddress = address ?? 'Sector 29, Cyber City Hub, Gurugram, Haryana';
    final effectiveServices = services ?? [
      'Express Hyperlocal Delivery',
      'Verified Authentic Brand Guarantee',
      'Dedicated Customer Support',
    ];

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: s(31.53), vertical: s(30.0)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Seller Header Row
          Container(
            padding: EdgeInsets.all(s(24.0)),
            decoration: BoxDecoration(
              color: const Color(0xFFF9FAFD),
              borderRadius: BorderRadius.circular(s(24.0)),
              border: Border.all(color: const Color(0xFFEDF0F7), width: s(1.0)),
            ),
            child: Row(
              children: [
                Container(
                  width: s(124.0),
                  height: s(124.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(s(28.0)),
                    border: Border.all(color: _strokeColor, width: s(1.5)),
                    color: const Color(0xFFFFF7F7),
                  ),
                  child: Center(
                    child: Text(
                      'Parax',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w800,
                        fontStyle: FontStyle.italic,
                        fontSize: s(36.0),
                        color: _brandColor,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: s(24.0)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              effectiveShopName,
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w700,
                                fontSize: s(38.0),
                                color: _textColor,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          SizedBox(width: s(8.0)),
                          Icon(Icons.verified, size: s(28.0), color: _accentPurple),
                        ],
                      ),
                      SizedBox(height: s(6.0)),
                      Text(
                        effectiveSellerName,
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w500,
                          fontSize: s(30.0),
                          color: _mutedColor,
                        ),
                      ),
                      SizedBox(height: s(6.0)),
                      Text(
                        effectiveBusinessType,
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w600,
                          fontSize: s(26.0),
                          color: const Color(0xFF28850B),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: s(26.0)),

          // Contact Actions: Call, WhatsApp, Map
          Row(
            children: [
              Expanded(
                child: _buildActionButton(
                  context: context,
                  icon: Icons.phone_in_talk_rounded,
                  label: 'Call',
                  color: _accentPurple,
                  bgColor: const Color(0xFFF5EFFF),
                  onTap: () => _handleCall(context),
                ),
              ),
              SizedBox(width: s(16.0)),
              Expanded(
                child: _buildActionButton(
                  context: context,
                  icon: Icons.chat_rounded,
                  label: 'WhatsApp',
                  color: const Color(0xFF25D366),
                  bgColor: const Color(0xFFE9F9EE),
                  onTap: () => _handleWhatsapp(context),
                ),
              ),
              SizedBox(width: s(16.0)),
              Expanded(
                child: _buildActionButton(
                  context: context,
                  icon: Icons.location_on_rounded,
                  label: 'Map',
                  color: const Color(0xFFFF5252),
                  bgColor: const Color(0xFFFFEEEE),
                  onTap: () => _handleMap(context),
                ),
              ),
            ],
          ),

          SizedBox(height: s(28.0)),
          Divider(height: s(1.0), color: _dividerColor),
          SizedBox(height: s(24.0)),

          // Business Details
          Text(
            'Business Details',
            style: TextStyle(
              fontFamily: 'Inter',
              fontWeight: FontWeight.w700,
              fontSize: s(36.0),
              color: _textColor,
            ),
          ),
          SizedBox(height: s(18.0)),

          _buildInfoRow(
            icon: Icons.store_rounded,
            title: 'Business Type',
            value: effectiveBusinessType,
          ),
          _buildInfoRow(
            icon: Icons.access_time_rounded,
            title: 'Operating Hours',
            value: effectiveHours,
          ),
          _buildInfoRow(
            icon: Icons.place_outlined,
            title: 'Store Location',
            value: effectiveAddress,
          ),

          SizedBox(height: s(20.0)),
          Text(
            'Services & Guarantees',
            style: TextStyle(
              fontFamily: 'Inter',
              fontWeight: FontWeight.w700,
              fontSize: s(36.0),
              color: _textColor,
            ),
          ),
          SizedBox(height: s(16.0)),

          ...effectiveServices.map(
            (srv) => Padding(
              padding: EdgeInsets.symmetric(vertical: s(7.0)),
              child: Row(
                children: [
                  Icon(Icons.check_circle_outline, size: s(28.0), color: const Color(0xFF28850B)),
                  SizedBox(width: s(14.0)),
                  Expanded(
                    child: Text(
                      srv,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w400,
                        fontSize: s(30.0),
                        color: _textColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required BuildContext context,
    required IconData icon,
    required String label,
    required Color color,
    required Color bgColor,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(s(20.0)),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: s(18.0)),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(s(20.0)),
          border: Border.all(color: color.withValues(alpha: 0.25), width: s(1.0)),
        ),
        child: Column(
          children: [
            Icon(icon, size: s(34.0), color: color),
            SizedBox(height: s(8.0)),
            Text(
              label,
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w700,
                fontSize: s(28.0),
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: s(12.0)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: s(30.0), color: _mutedColor),
          SizedBox(width: s(18.0)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: s(26.0),
                    fontWeight: FontWeight.w500,
                    color: _mutedColor,
                  ),
                ),
                SizedBox(height: s(4.0)),
                Text(
                  value,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: s(32.0),
                    fontWeight: FontWeight.w600,
                    color: _textColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
