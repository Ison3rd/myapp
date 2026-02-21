import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class DocumentDetailScreen extends StatelessWidget {
  final String documentTitle;

  const DocumentDetailScreen({super.key, required this.documentTitle});

  Future<String> _loadDocumentContent() async {
    final fileName = '${documentTitle.toLowerCase().replaceAll(' ', '_').replaceAll('.', '')}.txt';
    return await rootBundle.loadString('assets/texts/$fileName');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(documentTitle, style: GoogleFonts.lora(fontSize: 20)),
      ),
      body: FutureBuilder<String>(
        future: _loadDocumentContent(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error loading document: ${snapshot.error}'));
          } else {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                snapshot.data ?? '',
                style: GoogleFonts.sourceSans3(fontSize: 16, height: 1.5),
              ),
            );
          }
        },
      ),
    );
  }
}
