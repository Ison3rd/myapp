import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class EssayArchitectScreen extends StatefulWidget {
  const EssayArchitectScreen({super.key});

  @override
  State<EssayArchitectScreen> createState() => _EssayArchitectScreenState();
}

class _EssayArchitectScreenState extends State<EssayArchitectScreen> {
  final TextEditingController _promptController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Essay Architect'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Deconstruct Your Essay Prompt',
              style: GoogleFonts.lora(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Enter your essay prompt below. The Essay Architect will guide you through breaking it down, building a strong thesis, and structuring your arguments.',
              style: GoogleFonts.sourceSans3(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _promptController,
              maxLines: 5,
              decoration: InputDecoration(
                hintText: 'Paste your essay prompt here...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: theme.colorScheme.primary, width: 2),
                ),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                // TODO: Implement navigation to the thesis builder
              },
              child: const Text('Start Building Your Essay'),
            ),
          ],
        ),
      ),
    );
  }
}
