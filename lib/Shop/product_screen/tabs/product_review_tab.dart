import 'package:flutter/material.dart';

class ReviewItem {
  ReviewItem({
    required this.id,
    required this.userName,
    required this.rating,
    required this.date,
    required this.comment,
    this.isSample = false,
    this.imageAsset,
  });

  final String id;
  final String userName;
  final double rating;
  final String date;
  final String comment;
  final bool isSample;
  final String? imageAsset;
}

class ProductReviewTab extends StatefulWidget {
  const ProductReviewTab({
    super.key,
    required this.scale,
    this.initialRating = 4.5,
  });

  final double scale;
  final double initialRating;

  @override
  State<ProductReviewTab> createState() => _ProductReviewTabState();
}

class _ProductReviewTabState extends State<ProductReviewTab> {
  double s(double v) => v * widget.scale;

  static const Color _starFilled = Color(0xFFFFB800);
  static const Color _starEmpty = Color(0xFFE2E4EC);
  static const Color _textColor = Color(0xFF222222);
  static const Color _mutedColor = Color(0xFF6B7280);
  static const Color _dividerColor = Color(0xFFF0F1F5);
  static const Color _brandColor = Color(0xFF6C38CC); // UDUR accent purple

  late final List<ReviewItem> _reviews;

  @override
  void initState() {
    super.initState();
    _reviews = [
      ReviewItem(
        id: 'rev_1',
        userName: 'Aarav Mehta',
        rating: 5.0,
        date: '14 Nov 2026',
        comment:
            'Fantastic quality! The warm glow on the Jack-o\'-lantern looks amazing at night. The PVC casing is sturdy and lightweight.',
        isSample: true,
      ),
      ReviewItem(
        id: 'rev_2',
        userName: 'Priya Sharma',
        rating: 4.5,
        date: '10 Nov 2026',
        comment:
            'Great decor piece for Halloween parties. Battery was included and worked straight out of the box. Highly recommended!',
        isSample: true,
      ),
      ReviewItem(
        id: 'rev_3',
        userName: 'Rohan Kapoor',
        rating: 4.0,
        date: '02 Nov 2026',
        comment:
            'Good product by Parax. Compact size, safe for kids to play with, and looks just like the picture.',
        isSample: true,
      ),
    ];
  }

  double get _averageRating {
    if (_reviews.isEmpty) return 0.0;
    final sum = _reviews.fold<double>(0.0, (acc, r) => acc + r.rating);
    return double.parse((sum / _reviews.length).toStringAsFixed(1));
  }

  Map<int, int> get _ratingDistribution {
    final dist = {5: 0, 4: 0, 3: 0, 2: 0, 1: 0};
    for (final r in _reviews) {
      final star = r.rating.round().clamp(1, 5);
      dist[star] = (dist[star] ?? 0) + 1;
    }
    return dist;
  }

  void _openWriteReviewSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => _WriteReviewModal(
        scale: widget.scale,
        onSubmit: (newReview) {
          setState(() {
            _reviews.insert(0, newReview);
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final avg = _averageRating;
    final total = _reviews.length;
    final dist = _ratingDistribution;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: s(31.53), vertical: s(30.0)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Rating Summary Header
          Container(
            padding: EdgeInsets.all(s(28.0)),
            decoration: BoxDecoration(
              color: const Color(0xFFF9FAFD),
              borderRadius: BorderRadius.circular(s(24.0)),
              border: Border.all(color: const Color(0xFFEDF0F7), width: s(1.0)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Left overall rating box
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      avg.toStringAsFixed(1),
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: s(92.0),
                        fontWeight: FontWeight.w800,
                        color: _textColor,
                        height: 1.05,
                      ),
                    ),
                    SizedBox(height: s(12.0)),
                    Row(
                      children: List.generate(5, (i) {
                        final starVal = i + 1;
                        return Icon(
                          starVal <= avg
                              ? Icons.star_rounded
                              : (starVal - 0.5 <= avg
                                  ? Icons.star_half_rounded
                                  : Icons.star_outline_rounded),
                          color: _starFilled,
                          size: s(36.0),
                        );
                      }),
                    ),
                    SizedBox(height: s(10.0)),
                    Text(
                      '$total verified reviews',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: s(32.0),
                        fontWeight: FontWeight.w500,
                        color: _mutedColor,
                      ),
                    ),
                  ],
                ),
                SizedBox(width: s(40.0)),
                // Right star breakdown progress bars
                Expanded(
                  child: Column(
                    children: [5, 4, 3, 2, 1].map((star) {
                      final count = dist[star] ?? 0;
                      final pct = total == 0 ? 0.0 : count / total;
                      return Padding(
                        padding: EdgeInsets.symmetric(vertical: s(4.0)),
                        child: Row(
                          children: [
                            Text(
                              '$star',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: s(28.0),
                                fontWeight: FontWeight.w600,
                                color: _mutedColor,
                              ),
                            ),
                            Icon(
                              Icons.star_rounded,
                              size: s(22.0),
                              color: _starFilled,
                            ),
                            SizedBox(width: s(10.0)),
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(s(8.0)),
                                child: LinearProgressIndicator(
                                  value: pct,
                                  minHeight: s(14.0),
                                  backgroundColor: _starEmpty,
                                  valueColor: const AlwaysStoppedAnimation<Color>(
                                    _starFilled,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: s(14.0)),
                            SizedBox(
                              width: s(36.0),
                              child: Text(
                                '$count',
                                textAlign: TextAlign.end,
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: s(28.0),
                                  fontWeight: FontWeight.w600,
                                  color: _mutedColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: s(28.0)),

          // "Write a Review" CTA Button
          SizedBox(
            width: double.infinity,
            height: s(104.0),
            child: OutlinedButton.icon(
              onPressed: _openWriteReviewSheet,
              icon: Icon(Icons.edit_square, size: s(36.0), color: _brandColor),
              label: Text(
                'Write a Review',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: s(36.0),
                  fontWeight: FontWeight.w700,
                  color: _brandColor,
                ),
              ),
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: _brandColor.withValues(alpha: 0.35), width: s(1.8)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(s(22.0)),
                ),
                backgroundColor: const Color(0xFFF7F4FD),
              ),
            ),
          ),

          SizedBox(height: s(32.0)),
          Divider(height: s(1.0), color: _dividerColor),
          SizedBox(height: s(26.0)),

          // Review list title
          Text(
            'Customer Reviews (${_reviews.length})',
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: s(40.0),
              fontWeight: FontWeight.w700,
              color: _textColor,
            ),
          ),
          SizedBox(height: s(22.0)),

          // Customer Review Cards
          ..._reviews.map((rev) => _buildReviewCard(rev)),
        ],
      ),
    );
  }

  Widget _buildReviewCard(ReviewItem rev) {
    final initials = rev.userName.isNotEmpty
        ? rev.userName.trim().split(' ').map((e) => e.isNotEmpty ? e[0] : '').take(2).join()
        : 'U';

    return Container(
      margin: EdgeInsets.only(bottom: s(22.0)),
      padding: EdgeInsets.all(s(26.0)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(s(24.0)),
        border: Border.all(color: const Color(0xFFEBEFF5), width: s(1.2)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: s(10.0),
            offset: Offset(0, s(2.0)),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: s(32.0),
                backgroundColor: const Color(0xFFF3EDFD),
                child: Text(
                  initials,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: s(28.0),
                    fontWeight: FontWeight.w700,
                    color: _brandColor,
                  ),
                ),
              ),
              SizedBox(width: s(20.0)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            rev.userName,
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: s(36.0),
                              fontWeight: FontWeight.w700,
                              color: _textColor,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (rev.isSample) ...[
                          SizedBox(width: s(12.0)),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: s(12.0),
                              vertical: s(4.0),
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFE9F8EE),
                              borderRadius: BorderRadius.circular(s(10.0)),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.check, size: s(18.0), color: const Color(0xFF1E8238)),
                                SizedBox(width: s(4.0)),
                                Text(
                                  'Verified Purchase',
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: s(22.0),
                                    fontWeight: FontWeight.w600,
                                    color: const Color(0xFF1E8238),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                    SizedBox(height: s(8.0)),
                    Row(
                      children: [
                        Row(
                          children: List.generate(5, (i) {
                            return Icon(
                              i < rev.rating.round()
                                  ? Icons.star_rounded
                                  : Icons.star_outline_rounded,
                              size: s(24.0),
                              color: _starFilled,
                            );
                          }),
                        ),
                        SizedBox(width: s(16.0)),
                        Text(
                          rev.date,
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: s(28.0),
                            fontWeight: FontWeight.w400,
                            color: _mutedColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: s(18.0)),
          Text(
            rev.comment,
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: s(34.0),
              fontWeight: FontWeight.w400,
              height: 1.45,
              color: _textColor,
            ),
          ),
          if (rev.imageAsset != null && rev.imageAsset!.isNotEmpty) ...[
            SizedBox(height: s(18.0)),
            ClipRRect(
              borderRadius: BorderRadius.circular(s(16.0)),
              child: Image.asset(
                rev.imageAsset!,
                width: s(150.0),
                height: s(150.0),
                fit: BoxFit.cover,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _WriteReviewModal extends StatefulWidget {
  const _WriteReviewModal({
    required this.scale,
    required this.onSubmit,
  });

  final double scale;
  final ValueChanged<ReviewItem> onSubmit;

  @override
  State<_WriteReviewModal> createState() => _WriteReviewModalState();
}

class _WriteReviewModalState extends State<_WriteReviewModal> {
  int _selectedStars = 5;
  final _commentController = TextEditingController();
  bool _hasSelectedPhoto = false;
  bool _isSubmitting = false;
  String? _errorMessage;

  double s(double v) => v * widget.scale;

  String get _ratingLabel {
    switch (_selectedStars) {
      case 1:
        return 'Poor';
      case 2:
        return 'Fair';
      case 3:
        return 'Good';
      case 4:
        return 'Very Good';
      case 5:
        return 'Excellent';
      default:
        return 'Select a rating';
    }
  }

  Color get _ratingColor {
    switch (_selectedStars) {
      case 1:
        return const Color(0xFFE53935);
      case 2:
        return const Color(0xFFFB8C00);
      case 3:
        return const Color(0xFFFDD835);
      case 4:
        return const Color(0xFF7CB342);
      case 5:
        return const Color(0xFF2E7D32);
      default:
        return const Color(0xFF6B7280);
    }
  }

  void _submit() {
    if (_isSubmitting) return;

    final comment = _commentController.text.trim();

    if (_selectedStars <= 0) {
      setState(() => _errorMessage = 'Please select a star rating.');
      return;
    }
    if (comment.isEmpty) {
      setState(() => _errorMessage = 'Please enter your review text.');
      return;
    }

    setState(() {
      _isSubmitting = true;
      _errorMessage = null;
    });

    final newReview = ReviewItem(
      id: 'rev_${DateTime.now().millisecondsSinceEpoch}',
      userName: 'Verified Customer',
      rating: _selectedStars.toDouble(),
      date: 'Just now',
      comment: comment,
      isSample: false,
      imageAsset: _hasSelectedPhoto
          ? 'assets/shop/product_screen/product_main_photo.png'
          : null,
    );

    widget.onSubmit(newReview);
    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(s(40.0))),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: s(24.0),
            offset: Offset(0, s(-4.0)),
          ),
        ],
      ),
      padding: EdgeInsets.only(
        left: s(36.0),
        right: s(36.0),
        top: s(20.0),
        bottom: MediaQuery.of(context).viewInsets.bottom + s(36.0),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Center drag handle
            Center(
              child: Container(
                width: s(88.0),
                height: s(8.0),
                decoration: BoxDecoration(
                  color: const Color(0xFFDFE2E8),
                  borderRadius: BorderRadius.circular(s(4.0)),
                ),
              ),
            ),
            SizedBox(height: s(24.0)),

            // Header: Title + Subtitle + Close Icon
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Write a Review',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: s(44.0),
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFF1E2026),
                          letterSpacing: -0.3,
                        ),
                      ),
                      SizedBox(height: s(6.0)),
                      Text(
                        'Share your experience with this product',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: s(28.0),
                          fontWeight: FontWeight.w400,
                          color: const Color(0xFF6B7280),
                        ),
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  behavior: HitTestBehavior.opaque,
                  child: Container(
                    width: s(68.0),
                    height: s(68.0),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFFF1F3F7),
                    ),
                    child: Icon(
                      Icons.close_rounded,
                      size: s(34.0),
                      color: const Color(0xFF555555),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: s(28.0)),

            // Star Rating Section
            Center(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(5, (index) {
                      final starIndex = index + 1;
                      final isSelected = starIndex <= _selectedStars;
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedStars = starIndex;
                            _errorMessage = null;
                          });
                        },
                        behavior: HitTestBehavior.opaque,
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: s(8.0)),
                          child: Icon(
                            isSelected ? Icons.star_rounded : Icons.star_outline_rounded,
                            size: s(72.0),
                            color: isSelected
                                ? const Color(0xFFFFB800)
                                : const Color(0xFFD6DAE4),
                          ),
                        ),
                      );
                    }),
                  ),
                  SizedBox(height: s(14.0)),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: s(24.0), vertical: s(8.0)),
                    decoration: BoxDecoration(
                      color: _ratingColor.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(s(16.0)),
                    ),
                    child: Text(
                      '$_selectedStars ★  —  $_ratingLabel',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: s(26.0),
                        fontWeight: FontWeight.w700,
                        color: _ratingColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: s(30.0)),

            // Review Details Textbox Label
            Text(
              'Your Review',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: s(32.0),
                fontWeight: FontWeight.w700,
                color: const Color(0xFF222222),
              ),
            ),
            SizedBox(height: s(10.0)),
            TextField(
              controller: _commentController,
              maxLines: 4,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: s(30.0),
                color: const Color(0xFF222222),
              ),
              decoration: InputDecoration(
                hintText: 'Tell us what you loved or how this product could be better...',
                hintStyle: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: s(28.0),
                  color: const Color(0xFF9CA3AF),
                ),
                filled: true,
                fillColor: const Color(0xFFF9FAFC),
                contentPadding: EdgeInsets.all(s(22.0)),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(s(20.0)),
                  borderSide: const BorderSide(color: Color(0xFFE2E5EE)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(s(20.0)),
                  borderSide: const BorderSide(color: Color(0xFFE2E5EE)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(s(20.0)),
                  borderSide: const BorderSide(color: Color(0xFF6C38CC), width: 1.5),
                ),
              ),
            ),

            SizedBox(height: s(26.0)),

            // Optional Photo Upload Section
            GestureDetector(
              onTap: () {
                setState(() {
                  _hasSelectedPhoto = !_hasSelectedPhoto;
                });
              },
              behavior: HitTestBehavior.opaque,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: s(22.0), vertical: s(18.0)),
                decoration: BoxDecoration(
                  color: _hasSelectedPhoto ? const Color(0xFFF3F9F4) : const Color(0xFFF9FAFC),
                  borderRadius: BorderRadius.circular(s(20.0)),
                  border: Border.all(
                    color: _hasSelectedPhoto ? const Color(0xFF71A465) : const Color(0xFFE2E5EE),
                    width: s(1.2),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(s(12.0)),
                      decoration: BoxDecoration(
                        color: _hasSelectedPhoto ? const Color(0xFFE5F5E7) : const Color(0xFFEDF1F7),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        _hasSelectedPhoto ? Icons.check_circle_rounded : Icons.add_a_photo_outlined,
                        size: s(34.0),
                        color: _hasSelectedPhoto ? const Color(0xFF28850B) : const Color(0xFF6C38CC),
                      ),
                    ),
                    SizedBox(width: s(20.0)),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _hasSelectedPhoto ? 'Photo Attached' : 'Add Photos (Optional)',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: s(28.0),
                              fontWeight: FontWeight.w700,
                              color: _hasSelectedPhoto ? const Color(0xFF28850B) : const Color(0xFF222222),
                            ),
                          ),
                          SizedBox(height: s(4.0)),
                          Text(
                            _hasSelectedPhoto ? 'Tap to remove photo' : 'JPG or PNG from product gallery',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: s(24.0),
                              color: const Color(0xFF6B7280),
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (_hasSelectedPhoto) ...[
                      ClipRRect(
                        borderRadius: BorderRadius.circular(s(14.0)),
                        child: Image.asset(
                          'assets/shop/product_screen/product_main_photo.png',
                          width: s(72.0),
                          height: s(72.0),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),

            if (_errorMessage != null) ...[
              SizedBox(height: s(16.0)),
              Container(
                padding: EdgeInsets.symmetric(horizontal: s(18.0), vertical: s(12.0)),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFECEF),
                  borderRadius: BorderRadius.circular(s(14.0)),
                ),
                child: Row(
                  children: [
                    Icon(Icons.error_outline_rounded, size: s(26.0), color: Colors.redAccent),
                    SizedBox(width: s(12.0)),
                    Expanded(
                      child: Text(
                        _errorMessage!,
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: s(26.0),
                          fontWeight: FontWeight.w600,
                          color: Colors.redAccent,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],

            SizedBox(height: s(30.0)),

            // Large Prominent Submit Review Button
            SizedBox(
              width: double.infinity,
              height: s(108.0),
              child: ElevatedButton(
                onPressed: _isSubmitting ? null : _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6C38CC),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(s(22.0)),
                  ),
                  elevation: 0,
                ),
                child: _isSubmitting
                    ? SizedBox(
                        width: s(40.0),
                        height: s(40.0),
                        child: const CircularProgressIndicator(
                          strokeWidth: 2.8,
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : Text(
                        'Submit Review',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: s(36.0),
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
