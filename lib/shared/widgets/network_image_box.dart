import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';

/// A network image with consistent loading and error placeholders.
///
/// Used everywhere a product image is shown so the loading spinner and the
/// "broken image" fallback look the same across the app.
class NetworkImageBox extends StatelessWidget {
  const NetworkImageBox({
    super.key,
    required this.url,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.errorIconSize = 32,
  });

  final String url;
  final double? width;
  final double? height;
  final BoxFit fit;
  final double errorIconSize;

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      width: width,
      height: height,
      fit: fit,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return _placeholder(
          child: const SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) => _placeholder(
        child: Icon(
          Icons.image_not_supported_outlined,
          color: Colors.black26,
          size: errorIconSize,
        ),
      ),
    );
  }

  Widget _placeholder({required Widget child}) {
    return Container(
      width: width,
      height: height,
      color: AppColors.imagePlaceholder,
      alignment: Alignment.center,
      child: child,
    );
  }
}
