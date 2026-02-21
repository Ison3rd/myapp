import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/data/dummy_data.dart';
import 'package:myapp/models/topic.dart';
import 'package:myapp/widgets/fade_in.dart';
import 'package:provider/provider.dart';
import 'package:myapp/main.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Civic Education'),
        actions: [
          IconButton(
            icon: const Icon(Icons.book),
            onPressed: () => context.go('/glossary'),
            tooltip: 'Glossary',
          ),
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () => context.go('/essay'),
            tooltip: 'Essay Writing',
          ),
          IconButton(
            icon: Icon(themeProvider.themeMode == ThemeMode.dark ? Icons.light_mode : Icons.dark_mode),
            onPressed: () => themeProvider.toggleTheme(),
            tooltip: 'Toggle Theme',
          ),
        ],
      ),
      body: FadeIn(
        child: GridView.builder(
          padding: const EdgeInsets.all(16.0),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16.0,
            mainAxisSpacing: 16.0,
            childAspectRatio: 1.2,
          ),
          itemCount: dummyTopics.length,
          itemBuilder: (context, index) {
            final Topic topic = dummyTopics[index];
            return Card(
              elevation: 4.0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.0),
              ),
              child: InkWell(
                onTap: () => context.go('/topic/${topic.id}'),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(topic.icon, size: 48.0, color: Theme.of(context).colorScheme.primary),
                    const SizedBox(height: 12.0),
                    Text(
                      topic.title,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontSize: 16.0, // Adjusted for card size
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
