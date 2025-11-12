import 'package:flutter/material.dart';
import 'package:note_with_offline_database_with_isar/models/note_database.dart';
import 'package:note_with_offline_database_with_isar/models/themes/theme_provider.dart';
import 'package:note_with_offline_database_with_isar/pages/note_page.dart';
import 'package:provider/provider.dart';

void main() async {
  //initialize note Isar database

  WidgetsFlutterBinding.ensureInitialized();
  await NoteDatabase.initialized();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => NoteDatabase()),
        ChangeNotifierProvider(create: (context) => ThemeProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Note App',
      theme: Provider.of<ThemeProvider>(context).themeData,
      home: NotePage(),
    );
  }
}
