import 'package:flutter/material.dart';
import 'package:todoapp2/models/note_model.dart';

class DetailsScreen extends StatefulWidget {
  final NoteModel note;
  const DetailsScreen({super.key, required this.note});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('Note Details'),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              elevation: 5,
              color: Colors.blue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: ListTile(
                title: Text(
                  widget.note.title,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                leading: Icon(Icons.note, color: Colors.white, size: 30),
              ),
            ),
            SizedBox(height: 20),
            Card(
              elevation: 5,
              color: Colors.blue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: ListTile(
                title: Text(
                  widget.note.description,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                leading: Icon(Icons.description, color: Colors.white, size: 30),
              ),
            ),
            SizedBox(height: 20),
            Card(
              elevation: 5,
              color: Colors.blue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: ListTile(
                title: Text(
                  '${widget.note.timeDate.day}/${widget.note.timeDate.month}/${widget.note.timeDate.year}',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                leading: Icon(
                  Icons.edit_calendar_outlined,
                  color: Colors.white,
                  size: 30,
                ),
              ),
            ),
            SizedBox(height: 20),
            Card(
              elevation: 5,
              color: Colors.blue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: ListTile(
                title: Text(
                  widget.note.timeHour,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                leading: Icon(
                  Icons.calendar_today,
                  color: Colors.white,
                  size: 30,
                ),
              ),
            ),
            SizedBox(height: 20),
            Card(
              elevation: 5,
              color: Colors.blue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: ListTile(
                title: Text(
                  widget.note.isCompleted ? "Completed" : "Not Completed",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: widget.note.isCompleted
                        ? Colors.greenAccent
                        : Colors.redAccent,
                  ),
                ),
                leading: Icon(
                  widget.note.isCompleted ? Icons.check_circle : Icons.cancel,
                  color: widget.note.isCompleted ? Colors.greenAccent : Colors.redAccent,
                  size: 30,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
