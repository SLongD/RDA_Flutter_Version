import 'dart:io';

import 'package:flutter/material.dart';

class ProfileImage extends StatelessWidget {
  final String? imagePath;
  final double size;

  static const String _fallback = "";

  const ProfileImage({
    super.key,
    this.imagePath,
    this.size = 60,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(size / 2),
      child: _buildImage(),
    );
  }

  Widget _buildImage() {
    if (imagePath == null || imagePath!.isEmpty || imagePath == 'null') {
      return _networkImage(_fallback);
    }
    if (imagePath!.startsWith('http')) {
      return _networkImage(imagePath!);
    }
    return Image.file(
      File(imagePath!),
      width: size,
      height: size,
      fit: BoxFit.cover,
    );
  }

  Widget _networkImage(String url) {
    if (url.isEmpty) {
      return _placeholder();
    }

    return Image.network(
      url,
      width: size,
      height: size,
      fit: BoxFit.cover,

      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;

        return SizedBox(
          width: size,
          height: size,
          child: const Center(
            child: CircularProgressIndicator(strokeWidth: 2, color: Colors.blue),
          ),
        );
      },

      errorBuilder: (context, error, stackTrace) {
        return _placeholder();
      },
    );
  }

  Widget _placeholder() {
    return Container(
      width: size,
      height: size,
      color: Colors.grey.shade300,
      child: Icon(
        Icons.person,
        size: size * 0.6,
        color: Colors.grey.shade600,
      ),
    );
  }
}
