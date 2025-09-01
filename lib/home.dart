
import 'package:flutter/material.dart';
import 'package:serachfeature/db/crud.dart';
import 'package:serachfeature/widgets/note_form.dart';
import 'package:serachfeature/widgets/note_list.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
             
                TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search notes...',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onChanged: (value) {
                    if (value.isEmpty) {
                      Crud.instance.selectAll();
                    } else {
                      Crud.instance.searchNotes(value);
                    }
                  },
                ),
                SizedBox(height: 16),
                NoteForm(),
                NoteList(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

