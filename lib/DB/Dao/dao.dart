// import 'package:drift/drift.dart';
//
// import '../database.dart';
//
// part 'note_dao.g.dart';
//
// @DriftAccessor(tables: [Notes])
// class NoteDao extends DatabaseAccessor<AppDatabase> with _$NoteDaoMixin {
//   final AppDatabase db;
//   NoteDao(this.db) : super(db);
//
//   // Insert
//   Future<int> insertNote(NotesCompanion entry) => into(notes).insert(entry);
//
//   // Fetch all
//   Future<List<Note>> getAllNotes() => select(notes).get();
//
//   // Watch stream (reactive UI updates)
//   Stream<List<Note>> watchAllNotes() => select(notes).watch();
//
//   // Update
//   Future<bool> updateNote(NotesCompanion entry) => update(notes).replace(entry);
//
//   // Delete
//   Future<int> deleteNote(int id) =>
//       (delete(notes)..where((tbl) => tbl.id.equals(id))).go();
// }
