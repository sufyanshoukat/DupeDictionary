import 'dart:developer';
import 'package:dupe_dictionary_app/view/widget/general_appbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class PrivacyPage extends StatefulWidget {
  const PrivacyPage({super.key});

  @override
  State<PrivacyPage> createState() => _PrivacyPageState();
}

class _PrivacyPageState extends State<PrivacyPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(title: "Privacy Policy"),
      body: SfPdfViewer.asset(
        "assets/pdf/my_sample.pdf",
        onDocumentLoadFailed: (details) {
          log('PDF load failed: ${details.description}');
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("Failed to load PDF: ${details.description}"),
            ),
          );
        },
      ),
    );
  }
}
