import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';

class ImageViewerScreen extends StatelessWidget {
  const ImageViewerScreen({
    super.key,
    required this.imageProvider,
    required this.imageName,
    this.backgroundDecoration,
    this.minScale,
    this.maxScale,
  });

  final ImageProvider imageProvider;
  final String imageName;
  final BoxDecoration? backgroundDecoration;
  final dynamic minScale;
  final dynamic maxScale;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(imageName.split('/').last)),
      body: Stack(
        children: [
          Center(
            child: PhotoView(
              imageProvider: imageProvider,
              backgroundDecoration:
                  backgroundDecoration ??
                  const BoxDecoration(color: Colors.transparent),
              minScale: minScale ?? PhotoViewComputedScale.contained,
              maxScale: maxScale ?? PhotoViewComputedScale.covered * 3,
              heroAttributes: const PhotoViewHeroAttributes(tag: "preview"),
            ),
          ),
          // Watermark overlay
          Positioned.fill(
            child: Center(
              child: Text(
                "Confidential",
                style: TextStyle(
                  color: Colors.grey.withAlpha(70),
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
