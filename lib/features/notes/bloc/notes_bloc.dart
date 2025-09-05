import 'notes_event.dart';
import 'notes_state.dart';
import '../models/note.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nooot_app/core/service/storage_service%20.dart';

class NotesBloc extends Bloc<NotesEvent, NotesState> {
  List<Note> _notes = [];

  NotesBloc() : super(NotesInitial()) {
    on<LoadNotes>(_onLoadNotes);
    on<AddNote>(_onAddNote);
    on<UpdateNote>(_onUpdateNote);
    on<DeleteNote>(_onDeleteNote);
  }

  void _onLoadNotes(LoadNotes event, Emitter<NotesState> emit) async {
    emit(NotesLoading());
    try {
      _notes = await StorageService.loadNotes();
      emit(NotesLoaded(notes: List.from(_notes)));
    } catch (e) {
      emit(NotesError(message: 'Failed to load notes: $e'));
    }
  }

  void _onAddNote(AddNote event, Emitter<NotesState> emit) async {
    try {
      final newNote = Note(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: event.title,
        content: event.content,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      _notes.insert(0, newNote);
      await StorageService.saveNotes(_notes);
      emit(NotesLoaded(notes: List.from(_notes)));
    } catch (e) {
      emit(NotesError(message: 'Failed to add note: $e'));
    }
  }

  void _onUpdateNote(UpdateNote event, Emitter<NotesState> emit) async {
    try {
      final index = _notes.indexWhere((note) => note.id == event.note.id);
      if (index != -1) {
        _notes[index] = event.note.copyWith(updatedAt: DateTime.now());
        await StorageService.saveNotes(_notes);
        emit(NotesLoaded(notes: List.from(_notes)));
      }
    } catch (e) {
      emit(NotesError(message: 'Failed to update note: $e'));
    }
  }

  void _onDeleteNote(DeleteNote event, Emitter<NotesState> emit) async {
    try {
      _notes.removeWhere((note) => note.id == event.noteId);
      await StorageService.saveNotes(_notes);
      emit(NotesLoaded(notes: List.from(_notes)));
    } catch (e) {
      emit(NotesError(message: 'Failed to delete note: $e'));
    }
  }
}
