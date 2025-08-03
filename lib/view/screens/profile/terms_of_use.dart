import 'dart:developer';
import 'package:dupe_dictionary_app/view/widget/general_appbar.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class TermsOfUsePage extends StatefulWidget {
  const TermsOfUsePage({super.key});

  @override
  State<TermsOfUsePage> createState() => _TermsOfUsePageState();
}

class _TermsOfUsePageState extends State<TermsOfUsePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(title: "Terms of Use"),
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
