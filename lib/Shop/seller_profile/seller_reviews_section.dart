import 'package:flutter/material.dart';

import 'customer_ratings_reviews_section.dart';
import 'seller_profile_common.dart';

class SellerReviewsSection extends StatefulWidget {
  const SellerReviewsSection({super.key});

  @override
  State<SellerReviewsSection> createState() => _SellerReviewsSectionState();
}

class _SellerReviewsSectionState extends State<SellerReviewsSection> {
  final List<_LocalReview> _submittedReviews = <_LocalReview>[];

  Future<void> _showAddReviewSheet() async {
    final review = await showModalBottomSheet<_LocalReview>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const _AddReviewSheet(),
    );
    if (review != null && mounted) {
      setState(() => _submittedReviews.insert(0, review));
    }
  }

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
        child: SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: _showAddReviewSheet,
            icon: const Icon(Icons.rate_review_outlined, size: 18),
            label: const Text('Add Review'),
            style: ElevatedButton.styleFrom(
              backgroundColor: sellerRed,
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(vertical: 13),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              textStyle: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
      CustomerRatingsReviewsSection(submittedReviews: _submittedReviews),
    ],
  );
}

class _LocalReview {
  const _LocalReview({required this.rating, required this.text});
  final int rating;
  final String text;
}

class _AddReviewSheet extends StatefulWidget {
  const _AddReviewSheet();
  @override
  State<_AddReviewSheet> createState() => _AddReviewSheetState();
}

class _AddReviewSheetState extends State<_AddReviewSheet> {
  final TextEditingController _controller = TextEditingController();
  int _rating = 0;
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final text = _controller.text.trim();
    if (_rating == 0) {
      setState(() => _error = 'Please select a rating.');
      return;
    }
    if (text.length < 3) {
      setState(
        () => _error = 'Please write a little more about your experience.',
      );
      return;
    }
    Navigator.of(context).pop(_LocalReview(rating: _rating, text: text));
  }

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
    child: Material(
      color: Colors.white,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 38,
                height: 4,
                decoration: BoxDecoration(
                  color: sellerLine,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                sellerText(
                  'Share your experience',
                  20,
                  weight: FontWeight.w600,
                ),
                const Spacer(),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            const SizedBox(height: 8),
            sellerText(
              'How was your experience with Urban Lifestyle?',
              12,
              color: sellerMuted,
            ),
            const SizedBox(height: 18),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var i = 1; i <= 5; i++)
                  IconButton(
                    onPressed: () => setState(() {
                      _rating = i;
                      _error = null;
                    }),
                    icon: Icon(
                      i <= _rating ? Icons.star : Icons.star_border,
                      size: 34,
                      color: const Color(0xFFDDA64C),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _controller,
              minLines: 4,
              maxLines: 7,
              textInputAction: TextInputAction.newline,
              decoration: InputDecoration(
                hintText: 'Tell us what you liked...',
                hintStyle: const TextStyle(color: Color(0xFF70747B)),
                filled: true,
                fillColor: sellerSurface,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.all(14),
              ),
              onChanged: (_) {
                if (_error != null) setState(() => _error = null);
              },
            ),
            if (_error != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: sellerText(_error!, 11, color: sellerRed),
              ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: sellerRed,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: sellerText(
                  'Submit Review',
                  13,
                  weight: FontWeight.w600,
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
