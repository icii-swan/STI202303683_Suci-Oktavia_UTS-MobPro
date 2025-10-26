import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AddJournalPage extends StatefulWidget {
  AddJournalPage({super.key});

  @override
  State<AddJournalPage> createState() => _AddJournalPageState();
}

class _AddJournalPageState extends State<AddJournalPage> {
  final TextEditingController _controller = TextEditingController();

  Future<void> _saveEntry() async {
    if (_controller.text.isEmpty) return;

    final prefs = await SharedPreferences.getInstance();
    final List<String> journals = prefs.getStringList('journals') ?? [];
    journals.add(_controller.text);
    await prefs.setStringList('journals', journals);

    _controller.clear();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Journal entry added!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Journal'),
        backgroundColor: Colors.purple[300],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              maxLines: 4,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Write your thoughts here...',
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: _saveEntry,
              icon: const Icon(Icons.save),
              label: const Text('Save Entry'),
            ),
          ],
        ),
      ),
    );
  }
}
