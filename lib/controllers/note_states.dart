import 'package:todoapp2/models/note_model.dart';

abstract class NoteStates {}

class NoteInitialState extends NoteStates {}

class NoteLoadedState extends NoteStates {
  final List<NoteModel> notes;

  NoteLoadedState(this.notes);
}

class NoteErrorState extends NoteStates {
  final String message;

  NoteErrorState(this.message);
}

class UpdatedNoteState extends NoteStates {
  final NoteModel updatedNote;
  UpdatedNoteState(this.updatedNote);
}