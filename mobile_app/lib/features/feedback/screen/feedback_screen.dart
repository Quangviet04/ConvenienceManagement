import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/feedback_provider.dart';

class FeedbackScreen extends StatefulWidget {
  final int orderId;

  const FeedbackScreen({super.key, required this.orderId});

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  final commentController = TextEditingController();

  int rating = 5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Feedback")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            DropdownButton<int>(
              value: rating,
              items: [1, 2, 3, 4, 5]
                  .map(
                    (e) => DropdownMenuItem(value: e, child: Text("$e Stars")),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  rating = value!;
                });
              },
            ),

            TextField(
              controller: commentController,
              decoration: const InputDecoration(labelText: "Comment"),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () async {
                await context.read<FeedbackProvider>().submitFeedback(
                  orderId: widget.orderId,
                  rating: rating,
                  comment: commentController.text,
                );

                if (!context.mounted) {
                  return;
                }

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Feedback submitted")),
                );
              },
              child: const Text("Submit"),
            ),
          ],
        ),
      ),
    );
  }
}
