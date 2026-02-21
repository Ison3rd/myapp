import 'package:flutter/material.dart';
import 'package:myapp/data/glossary_data.dart';

class GlossaryScreen extends StatelessWidget {
  const GlossaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Glossary'),
      ),
      body: ListView.builder(
        itemCount: dummyGlossary.length,
        itemBuilder: (context, index) {
          final term = dummyGlossary[index];
          return ExpansionTile(
            title: Text(term.term),
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(term.definition),
              ),
            ],
          );
        },
      ),
    );
  }
}
