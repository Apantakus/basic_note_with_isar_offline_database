import 'package:flutter/cupertino.dart';
import 'package:isar/isar.dart';
import 'package:note_with_offline_database_with_isar/models/note.dart';
import 'package:path_provider/path_provider.dart';

class NoteDatabase extends ChangeNotifier{
  static late Isar isar;
  //INITIALIZE THE DATABASE
  static Future<void> initialized() async {
    //directory that we are saving it
    final dir = await getApplicationDocumentsDirectory();
    isar = await Isar.open([NoteSchema], directory: dir.path);
  }

  //list of notes
  final List<Note> currentNotes = [];
  //CREATE
  Future<void> addNote(String textFromUser) async {
    //create a new note object
    final newNote = Note()..text = textFromUser;

    //save to database
    await isar.writeTxn(() => isar.notes.put(newNote));

    //re-read from database
    await fetchNotes();
  }

  //READ
  Future<void>fetchNotes() async {
    List<Note> fetchedNotes = await isar.notes.where().findAll();
    //clearing out current notes
    currentNotes.clear();
    currentNotes.addAll(fetchedNotes);
    notifyListeners();
  }

  //UPDATE
Future<void> updateNote(int id, String newText) async {
    final existingNote = await isar.notes.get(id);
    if(existingNote != null) {
      existingNote.text = newText;
      await isar.writeTxn(()=> isar.notes.put(existingNote));
      await fetchNotes();
    }
}

  //DELETE
Future<void> deleteNote(int id) async{
    final noteToDelete = await isar.notes.get(id);
    if(noteToDelete != null) {
      await isar.writeTxn(() => isar.notes.delete(id));
      await fetchNotes();
    }
}
}
