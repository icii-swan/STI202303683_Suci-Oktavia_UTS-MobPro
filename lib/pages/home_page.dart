import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<String> _journals = [];

  @override
  void initState() {
    super.initState();
    _loadJournals();
  }

  Future<void> _loadJournals() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _journals = prefs.getStringList('journals') ?? [];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Personal Journal'),
        backgroundColor: Colors.purple[300],
      ),
      body: _journals.isEmpty
          ? const Center(child: Text('No journal entries yet.'))
          : ListView.builder(
              itemCount: _journals.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.all(10),
                  child: ListTile(
                    title: Text(_journals[index]),
                  ),
                );
              },
            ),
    );
  }
}
