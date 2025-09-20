import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'custom_widgets/todo_page.dart';
import 'note_page.dart';

class MeditationPage extends StatefulWidget {
  const MeditationPage({Key? key}) : super(key: key);

  @override
  _MeditationPageState createState() => _MeditationPageState();
}

class _MeditationPageState extends State<MeditationPage> {
  static const _primaryColor = Color(0xFFC13B20);

  final List<Map<String, dynamic>> _toDoItems = [
    {'name': 'Napa', 'time': 'Everyday At 6.00 Pm', 'isOverdue': false, 'isChecked': false},
    {'name': 'Viglimata', 'time': 'Everyday At 4.00 Pm', 'isOverdue': false, 'isChecked': true},
    {'name': 'Napa', 'time': 'Everyday At 4.00 Pm Overdue', 'isOverdue': true, 'isChecked': false},
    {'name': 'Napa', 'time': 'Everyday At 6.00 Pm', 'isOverdue': false, 'isChecked': false},
    {'name': 'Viglimata', 'time': 'Everyday At 4.00 Pm', 'isOverdue': false, 'isChecked': true},
    {'name': 'Napa', 'time': 'Everyday At 4.00 Pm Overdue', 'isOverdue': true, 'isChecked': false},
    {'name': 'Napa', 'time': 'Everyday At 6.00 Pm', 'isOverdue': false, 'isChecked': false},
    {'name': 'Viglimata', 'time': 'Everyday At 4.00 Pm', 'isOverdue': false, 'isChecked': true},
    {'name': 'Napa', 'time': 'Everyday At 4.00 Pm Overdue', 'isOverdue': true, 'isChecked': false},
  ];

  void _toggleChecked(int index) {
    setState(() {
      _toDoItems[index]['isChecked'] = !_toDoItems[index]['isChecked'];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _primaryColor,
      body: SafeArea(
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                _primaryColor,
                Color(0xFFE6845F),
              ],
              stops: [0.0, 0.45],
            ),
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'To-dos',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: _toDoItems.length,
                  itemBuilder: (context, index) {
                    final item = _toDoItems[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                      child: ToDoItem(
                        name: item['name'],
                        time: item['time'],
                        isOverdue: item['isOverdue'],
                        isChecked: item['isChecked'],
                        onTap: () {
                          _toggleChecked(index);
                        },
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 24.0, right: 24.0),
                child: Align(
                  alignment: Alignment.bottomRight,
                  child: FloatingActionButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const NotePage(),
                        ),
                      );
                    },
                    backgroundColor: Colors.white,
                    child: const Icon(Icons.add, color: _primaryColor),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}