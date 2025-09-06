// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todoapp2/controllers/note_cubit.dart';
import 'package:todoapp2/controllers/note_states.dart';
import 'package:todoapp2/models/note_model.dart';
import 'package:todoapp2/views/screens/details_screen.dart';

class ListWidget extends StatefulWidget {
  final NoteModel note;
  const ListWidget({super.key, required this.note});

  @override
  State<ListWidget> createState() => _ListWidgetState();
}

class _ListWidgetState extends State<ListWidget> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NoteCubit, NoteStates>(
      builder: (context, state) {
        return GestureDetector(
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => DetailsScreen(note: widget.note),
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.only(bottom: 5.0),
            child: Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              color: Colors.grey[100],
              child: ListTile(
                title: Text(
                  widget.note.title,
                  style: TextStyle(
                    fontSize: !widget.note.isCompleted ? 20 : 18,
                    decoration: widget.note.isCompleted
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                    decorationColor: Colors.red,
                    decorationThickness: 2.0,
                    fontWeight: !widget.note.isCompleted
                        ? FontWeight.bold
                        : FontWeight.w300,
                  ),
                ),
                leading: Checkbox(
                  value: widget.note.isCompleted,
                  activeColor: Colors.green,
                  checkColor: Colors.white,
                  onChanged: (value) async {
                    if (value == null) return;

                    final email = await context
                        .read<NoteCubit>()
                        .getSavedEmail();
                    if (email == null) return;

                    final updatedNote = widget.note.copyWith(
                      isCompleted: value,
                    );
                    context.read<NoteCubit>().updateNote(updatedNote, email);
                  },
                ),
                trailing: IconButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: const Text('Delete Note'),
                          content: const Text(
                            'Are you sure you want to delete this note?',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              child: const Text('Cancel'),
                            ),
                            TextButton(
                              onPressed: () async {
                                final email = await context
                                    .read<NoteCubit>()
                                    .getSavedEmail();
                                if (email != null) {
                                  context.read<NoteCubit>().deleteNote(
                                    widget.note.id,
                                    email,
                                  );
                                }
                                Navigator.of(context).pop();
                              },
                              child: const Text(
                                'Delete',
                                style: TextStyle(color: Colors.red),
                              ),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  icon: const Icon(Icons.delete_outline, color: Colors.red),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
