import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class PdfViewerScreen extends StatelessWidget {
  final String url;
  const PdfViewerScreen({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(url.split('/').last)),
      body: Stack(
        children: [
          SfPdfViewer.network(url),
          Positioned.fill(
            child: Center(
              child: Text(
                "CONFIDENTIAL",
                style: TextStyle(
                  fontSize: 50,
                  color: Colors.grey.withAlpha(75),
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
