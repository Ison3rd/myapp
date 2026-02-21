import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/data/dummy_data.dart';
import 'package:myapp/models/lesson.dart';

class LessonDetailScreen extends StatelessWidget {
  final String lessonId;

  const LessonDetailScreen({super.key, required this.lessonId});

  @override
  Widget build(BuildContext context) {
    final Lesson lesson = dummyLessons.firstWhere((lesson) => lesson.id == lessonId);

    return Scaffold(
      appBar: AppBar(
        title: Text(lesson.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(lesson.content),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => context.go('/lesson/$lessonId/quiz'),
              child: Text('Take Quiz'),
            ),
          ],
        ),
      ),
    );
  }
}
