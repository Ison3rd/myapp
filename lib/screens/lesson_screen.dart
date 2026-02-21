import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/data/dummy_data.dart';
import 'package:myapp/models/lesson.dart';
import 'package:myapp/widgets/fade_in.dart';

class LessonScreen extends StatelessWidget {
  final String lessonId;

  const LessonScreen({super.key, required this.lessonId});

  @override
  Widget build(BuildContext context) {
    final Lesson lesson = dummyLessons.firstWhere((lesson) => lesson.id == lessonId);

    return Scaffold(
      appBar: AppBar(
        title: Text(lesson.title),
      ),
      body: FadeIn(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.network(
                lesson.imageUrl,
                width: double.infinity,
                height: 250,
                fit: BoxFit.cover,
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      lesson.title,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 16.0),
                    Text(
                      lesson.content,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 24.0),
                    ElevatedButton(
                      onPressed: () => context.go('/lesson/$lessonId/quiz'),
                      child: const Text('Take the Quiz'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
