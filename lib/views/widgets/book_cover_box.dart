import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

/// Menampilkan sampul buku dengan fallback warna krem editorial saat URL kosong.
class BookCoverBox extends StatelessWidget {
  final String imageUrl;
  final BorderRadius borderRadius;

  const BookCoverBox({
    super.key,
    required this.imageUrl,
    this.borderRadius = const BorderRadius.all(Radius.circular(12)),
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: Container(
        color: AppColors.imagePlaceholder,
        child: imageUrl.isEmpty
            ? const SizedBox.expand()
            : Image.network(
                imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, error, stackTrace) => const SizedBox.expand(),
              ),
      ),
    );
  }
}
