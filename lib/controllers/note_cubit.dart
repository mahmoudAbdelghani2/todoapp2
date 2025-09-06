import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todoapp2/controllers/note_states.dart';
import 'package:todoapp2/models/note_model.dart';

class NoteCubit extends Cubit<NoteStates> {
  NoteCubit() : super(NoteInitialState());
  final List<NoteModel> _notes = [];

  Future<int> _getNextId() async {
    final prefs = await SharedPreferences.getInstance();
    final lastId = prefs.getInt('last_id') ?? 0; // لو أول مرة يرجع 0
    final newId = lastId + 1;
    await prefs.setInt('last_id', newId);
    return newId;
  }

  Future<void> saveEmail(String email) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('current_email', email);
  }

  Future<String?> getSavedEmail() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('current_email');
  }

  Future<void> _saveNotes(String email) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = json.encode(_notes.map((note) => note.toJson()).toList());
    await prefs.setString('notes_$email', encoded);
  }

  Future<void> loadNotes(String email) async {
    final prefs = await SharedPreferences.getInstance();
    final notesJson = prefs.getString('notes_$email');
    _notes.clear();
    if (notesJson != null) {
      final List<dynamic> decoded = json.decode(notesJson);
      _notes.addAll(decoded.map((json) => NoteModel.fromJson(json)));
    }
    emit(NoteLoadedState(List.from(_notes)));
  }

  Future<void> addNote(NoteModel note, String email) async {
    final id = await _getNextId();
    final noteWithId = note.copyWith(id: id);
    _notes.add(noteWithId);
    await _saveNotes(email);
    emit(NoteLoadedState(List.from(_notes)));
  }

  Future<void> deleteNote(int id, String email) async {
    _notes.removeWhere((note) => note.id == id);
    await _saveNotes(email);
    if (_notes.isEmpty) {
      emit(NoteInitialState());
    } else {
      emit(NoteLoadedState(List.from(_notes)));
    }
  }

  Future<void> updateNote(NoteModel updatedNote, String email) async {
    final index = _notes.indexWhere((note) => note.id == updatedNote.id);
    if (index != -1) {
      _notes[index] = updatedNote;
      await _saveNotes(email);
      emit(NoteLoadedState(List.from(_notes)));
    } else {
      emit(NoteErrorState('Note not found'));
    }
  }
}
