// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todoapp2/controllers/note_cubit.dart';
import 'package:todoapp2/controllers/note_states.dart';
import 'package:todoapp2/views/screens/add_note_screen.dart';
import 'package:todoapp2/views/screens/login_screen.dart';
import 'package:todoapp2/views/widgets/list_widget.dart';

class AllNotsScreen extends StatefulWidget {
  const AllNotsScreen({super.key});

  @override
  State<AllNotsScreen> createState() => _AllNotsScreenState();
}

class _AllNotsScreenState extends State<AllNotsScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchText = '';
  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {
        _searchText = _searchController.text;
      });
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    context.read<NoteCubit>().getSavedEmail().then((value) {
      if (value != null) {
        context.read<NoteCubit>().loadNotes(value);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => const AddNoteScreen()),
          );
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text('My ToDos'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: const Text('Logout'),
                    content: const Text('Are you sure you want to logout?'),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        child: const Text('Cancel'),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pushAndRemoveUntil(
                            MaterialPageRoute(
                              builder: (context) => const LoginScreen(),
                            ),
                            (route) => false,
                          );
                        },
                        child: const Text(
                          'Logout',
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                    ],
                  );
                },
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            _search(_searchController),
            const SizedBox(height: 10),
            Expanded(
              child: BlocBuilder<NoteCubit, NoteStates>(
                builder: (context, state) {
                  if (state is NoteInitialState) {
                    return const Center(child: Text('No Notes Yet, Add Some!'));
                  } else if (state is NoteLoadedState) {
                    final notes = state.notes;
                    final filtered = _searchText.isEmpty
                        ? notes
                        : notes
                              .where(
                                (note) => note.title.toLowerCase().contains(
                                  _searchText.toLowerCase(),
                                ),
                              )
                              .toList();

                    if (filtered.isEmpty) {
                      return const Center(
                        child: Text('No matching notes found.'),
                      );
                    }

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Number of notes: ${filtered.length}',
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Expanded(
                          child: ListView.builder(
                            itemCount: filtered.length,
                            itemBuilder: (context, index) {
                              return ListWidget(note: filtered[index]);
                            },
                          ),
                        ),
                      ],
                    );
                  } else if (state is NoteErrorState) {
                    return Center(child: Text('Error: ${state.message}'));
                  } else {
                    return const Center(child: CircularProgressIndicator());
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _search(TextEditingController searchController) {
    return TextField(
      controller: searchController,
      decoration: InputDecoration(
        prefixIcon: Icon(Icons.search),
        hintText: 'Search...',
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8.0)),
          borderSide: BorderSide(color: Colors.black),
        ),
        focusColor: Colors.blue,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8.0)),
          borderSide: BorderSide(color: Colors.blue),
        ),
        filled: true,
        fillColor: Colors.grey[100],
      ),
    );
  }
}
