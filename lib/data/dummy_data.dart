import 'package:flutter/material.dart';
import 'package:myapp/models/lesson.dart';
import 'package:myapp/models/topic.dart';
import 'package:myapp/models/quiz.dart';

final List<Topic> dummyTopics = [
  Topic(id: 'civic-foundations', title: 'Civic Foundations', icon: Icons.gavel),
  Topic(id: 'us-constitution', title: 'U.S. Constitution', icon: Icons.article),
  Topic(id: 'political-process', title: 'Political Process', icon: Icons.how_to_vote),
  Topic(id: 'rights-and-responsibilities', title: 'Rights & Responsibilities', icon: Icons.balance),
];

final List<Lesson> dummyLessons = [
  Lesson(
    id: 'what-is-government',
    topicId: 'civic-foundations',
    title: 'What is Government?',
    content: 'This is a lesson about what government is.',
    imageUrl: 'https://picsum.photos/seed/what-is-government/800/400',
  ),
  Lesson(
    id: 'types-of-government',
    topicId: 'civic-foundations',
    title: 'Types of Government',
    content: 'This is a lesson about the different types of government.',
    imageUrl: 'https://picsum.photos/seed/types-of-government/800/400',
  ),
  Lesson(
    id: 'democracy',
    topicId: 'civic-foundations',
    title: 'Democracy',
    content: 'This is a lesson about democracy.',
    imageUrl: 'https://picsum.photos/seed/democracy/800/400',
  ),
  // Add more lessons for other topics here
];

final List<Quiz> dummyQuizzes = [
  Quiz(
    id: 'q1',
    lessonId: 'what-is-government',
    questions: [
      Question(
        id: 'q1-1',
        text: 'What is the primary purpose of government?',
        options: [
          'To provide entertainment',
          'To protect citizens\' rights',
          'To control every aspect of life',
          'To make a profit',
        ],
        correctAnswerIndex: 1,
      ),
      Question(
        id: 'q1-2',
        text: 'Which of the following is a common type of government?',
        options: [
          'Monarchy',
          'Corporation',
          'Non-profit organization',
          'Club',
        ],
        correctAnswerIndex: 0,
      ),
    ],
  ),
  Quiz(
    id: 'q2',
    lessonId: 'types-of-government',
    questions: [
      Question(
        id: 'q2-1',
        text: 'In a democracy, who holds the power?',
        options: [
          'The military',
          'The wealthy elite',
          'The people',
          'A single ruler',
        ],
        correctAnswerIndex: 2,
      ),
    ],
  ),
];
