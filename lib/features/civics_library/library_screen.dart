import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  final List<Map<String, String>> _libraryItems = [
    {
      'title': 'The Constitution of the United States',
      'category': 'Foundational Document',
    },
    {
      'title': 'The Declaration of Independence',
      'category': 'Foundational Document',
    },
    {
      'title': 'The Federalist Papers',
      'category': 'Commentary',
    },
    {
      'title': 'The Bill of Rights',
      'category': 'Foundational Document',
    },
    {
      'title': 'Marbury v. Madison (1803)',
      'category': 'Landmark Case',
    },
    {
      'title': 'McCulloch v. Maryland (1819)',
      'category': 'Landmark Case',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Civics Library'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: _libraryItems.length,
        itemBuilder: (context, index) {
          final item = _libraryItems[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              title: Text(
                item['title']!,
                style: GoogleFonts.lora(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                item['category']!,
                style: GoogleFonts.sourceSans3(),
              ),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                context.push('/document-detail/${item['title']}');
              },
            ),
          );
        },
      ),
    );
  }
}
