import '../models/note_models.dart';

class NoteService {
  final List<Note> _notes = [];
  int _nextId = 1;

  List<Note> get notes => List.unmodifiable(_notes);

  void addNote(String title, String content) {
    if (title.trim().isEmpty || content.trim().isEmpty) {
      throw Exception('Judul dan isi catatan tidak boleh kosong');
    }

    final note = Note(id: _nextId++, title: title, content: content);

    _notes.add(note);
  }

  void updateNote(int id, String newTitle, String newContent) {
    if (newTitle.trim().isEmpty || newContent.trim().isEmpty) {
      throw Exception('Judul dan isi catatan tidak boleh kosong');
    }

    final index = _notes.indexWhere((note) => note.id == id);

    if (index == -1) {
      throw Exception('Catatan tidak ditemukan');
    }

    _notes[index].title = newTitle;
    _notes[index].content = newContent;
  }

  void deleteNote(int id) {
    final index = _notes.indexWhere((note) => note.id == id);

    if (index == -1) {
      throw Exception('Catatan tidak ditemukan');
    }

    _notes.removeAt(index);
  }

  Note getNoteById(int id) {
    return _notes.firstWhere(
      (note) => note.id == id,
      orElse: () => throw Exception('Catatan tidak ditemukan'),
    );
  }
}
