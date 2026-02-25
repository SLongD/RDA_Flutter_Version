import 'dart:io';

import 'package:flutter/material.dart';

class ProfileImage extends StatelessWidget {
  final String? imagePath;
  final double size;

  static const String _fallback =
      "https://i.pinimg.com/736x/3d/71/4f/3d714ff27bc67039cfc70c4b28cac922.jpg";

  const ProfileImage({
    super.key,
    this.imagePath,
    this.size = 60,
  });

  @override
  Widget build(BuildContext context) {
    return  ClipRRect(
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
    return Image.network(
      url,
      width: size,
      height: size,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => _networkImage(_fallback),
    );
  }
}