import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/data/dummy_data.dart';
import 'package:myapp/models/lesson.dart';
import 'package:myapp/models/topic.dart';

class LessonListScreen extends StatelessWidget {
  final String topicId;

  const LessonListScreen({super.key, required this.topicId});

  @override
  Widget build(BuildContext context) {
    final Topic topic = dummyTopics.firstWhere((topic) => topic.id == topicId);
    final List<Lesson> lessons = dummyLessons.where((lesson) => lesson.topicId == topicId).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(topic.title),
      ),
      body: ListView.builder(
        itemCount: lessons.length,
        itemBuilder: (context, index) {
          final Lesson lesson = lessons[index];
          return ListTile(
            title: Text(lesson.title),
            onTap: () => context.go('/lesson/${lesson.id}'),
          );
        },
      ),
    );
  }
}
