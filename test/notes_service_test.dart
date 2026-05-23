import 'package:flutter_test/flutter_test.dart';
import '../lib/services/note_service.dart';

void main() {
  group('NoteService Test', () {
    late NoteService noteService;

    setUp(() {
      noteService = NoteService();
    });

    test('Berhasil menambahkan catatan baru', () {
      noteService.addNote('Belajar Flutter', 'Mengerjakan tugas TDD');

      expect(noteService.notes.length, 1);
      expect(noteService.notes[0].title, 'Belajar Flutter');
      expect(noteService.notes[0].content, 'Mengerjakan tugas TDD');
    });

    test('Gagal menambahkan catatan jika judul kosong', () {
      expect(() => noteService.addNote('', 'Isi catatan'), throwsException);
    });

    test('Gagal menambahkan catatan jika isi kosong', () {
      expect(() => noteService.addNote('Judul Catatan', ''), throwsException);
    });

    test('Berhasil mengubah catatan', () {
      noteService.addNote('Judul Lama', 'Isi lama');

      final noteId = noteService.notes[0].id;

      noteService.updateNote(noteId, 'Judul Baru', 'Isi baru');

      expect(noteService.notes[0].title, 'Judul Baru');
      expect(noteService.notes[0].content, 'Isi baru');
    });

    test('Gagal mengubah catatan jika catatan tidak ditemukan', () {
      expect(
        () => noteService.updateNote(99, 'Judul Baru', 'Isi baru'),
        throwsException,
      );
    });

    test('Berhasil menghapus catatan', () {
      noteService.addNote('Catatan 1', 'Isi catatan 1');

      final noteId = noteService.notes[0].id;

      noteService.deleteNote(noteId);

      expect(noteService.notes.length, 0);
    });

    test('Gagal menghapus catatan jika catatan tidak ditemukan', () {
      expect(() => noteService.deleteNote(99), throwsException);
    });

    test('Berhasil mengambil catatan berdasarkan id', () {
      noteService.addNote('Catatan Dicari', 'Isi catatan');

      final noteId = noteService.notes[0].id;
      final note = noteService.getNoteById(noteId);

      expect(note.title, 'Catatan Dicari');
      expect(note.content, 'Isi catatan');
    });
  });
}
