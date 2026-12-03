import 'package:flutter/material.dart';

class SiteImage extends StatelessWidget {
  final String image;
  final IconData icon;
  final double height;
  final double? width;

  const SiteImage({
    super.key,
    required this.image,
    required this.icon,
    this.height = 200,
    this.width,
  });

  Widget placeholder(BuildContext context) {
    return Container(
      height: height,
      width: width ?? double.infinity,
      color: Theme.of(context).colorScheme.secondaryContainer,
      child: Icon(icon, size: height * 0.4),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (image.isEmpty) return placeholder(context);
    return Image.asset(
      image,
      height: height,
      width: width ?? double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stack) => placeholder(context),
    );
  }
}