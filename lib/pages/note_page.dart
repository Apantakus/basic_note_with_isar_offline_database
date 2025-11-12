import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:note_with_offline_database_with_isar/components/drawer.dart';
import 'package:note_with_offline_database_with_isar/models/note.dart';
import 'package:note_with_offline_database_with_isar/models/note_database.dart';
import 'package:provider/provider.dart';

import '../components/note_tile.dart';

class NotePage extends StatefulWidget {
  const NotePage({super.key});

  @override
  State<NotePage> createState() => _NotePageState();
}

class _NotePageState extends State<NotePage> {
  //text controller to access what the user typed
  final textController = TextEditingController();

  //This will make the existing notes show up when we just enter the app
  @override
  void initState() {
    super.initState();

    readNotes();
  }

  //create a note
  void createNote () {
    showDialog(context: context, builder: (context)=> AlertDialog(
      backgroundColor: Theme.of(context).colorScheme.surface,
      content: TextField(
        controller: textController,
      ),
      actions: [
        //create Button

        MaterialButton(onPressed: () {
          if(textController.text.isNotEmpty){
            context.read<NoteDatabase>().addNote(textController.text);
            textController.clear();
            Navigator.of(context).pop();
          }else {
            Navigator.of(context).pop();
          }
        }, child: Text("Create"),)

      ],
    ));
  }

  //read notes
  void readNotes () {
    context.read<NoteDatabase>().fetchNotes();
  }

  //update a note
  void updateNote(Note note) {
    //prefill the current note controller
    textController.text = note.text;
    showDialog(context: context, builder: (context) => AlertDialog(
      backgroundColor: Theme.of(context).colorScheme.surface,
      title: Text("Update Note"),
      content: TextField(controller: textController,),
      actions: [
        MaterialButton(onPressed: () {
          context.read<NoteDatabase>().updateNote(note.id, textController.text);
          textController.clear();
          Navigator.pop(context);
        }, child: Text("Update"),)
      ],
    ));
  }


  //delete a note
  void deleteNote (int id) {
    context.read<NoteDatabase>().deleteNote(id);
  }

  @override
  Widget build(BuildContext context) {
    //access database here
    final noteDatabase = context.watch<NoteDatabase>();
    
    List<Note> currentNotes = noteDatabase.currentNotes; 
    
    return Scaffold(
      appBar: AppBar(
        elevation:  0,
        backgroundColor: Colors.transparent,
        foregroundColor:  Theme.of(context).colorScheme.inversePrimary,
        // title: Text("NOTES"),
        // centerTitle: true,
      ),
      backgroundColor: Theme.of(context).colorScheme.surface,
      floatingActionButton: FloatingActionButton(
        backgroundColor: Theme.of(context).colorScheme.surface,
          foregroundColor:Theme.of(context).colorScheme.inversePrimary ,
          onPressed: () {
            createNote();
          }, child: Icon(Icons.add),),
      drawer: MyDrawer(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //HEADING
          Padding(
            padding: const EdgeInsets.only(left: 25.0),
            child: Text("NOTES", style: GoogleFonts.dmSerifText(
              fontSize: 40,
              color: Theme.of(context).colorScheme.inversePrimary
            ),),
          ),

          //list of notes
          Expanded(
            child: ListView.builder(
                itemCount: currentNotes.length,
                itemBuilder: (context, index) {
                  //get individual note
                  final individualNote = currentNotes[index];

                  return MyNoteTile(text: individualNote.text,
                    onDeletePressed: () => deleteNote(individualNote.id),
                    onEditPressed: ()=> updateNote(individualNote),

                  );

                }),
          ),
        ],
      ),
    );
    
  }
}
