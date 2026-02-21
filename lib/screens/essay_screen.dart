import 'package:flutter/material.dart';

class EssayScreen extends StatefulWidget {
  const EssayScreen({super.key});

  @override
  EssayScreenState createState() => EssayScreenState();
}

class EssayScreenState extends State<EssayScreen> {
  final _textController = TextEditingController();

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _submitEssay() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Essay Submitted'),
        content: const Text('Your essay has been submitted successfully!'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _textController.clear();
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Essay Writing Practice'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Write an essay on the importance of voting.',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16.0),
            TextField(
              controller: _textController,
              maxLines: 10,
              decoration: const InputDecoration(
                hintText: 'Start writing your essay here...',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16.0),
            ElevatedButton(
              onPressed: _submitEssay,
              child: const Text('Submit Essay'),
            ),
          ],
        ),
      ),
    );
  }
}
