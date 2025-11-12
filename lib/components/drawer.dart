import 'package:flutter/material.dart';
import 'package:note_with_offline_database_with_isar/components/drawer_tile.dart';
import 'package:note_with_offline_database_with_isar/pages/settings.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Theme.of(context).colorScheme.surface,
      child: Column(
        children: [
          DrawerHeader(child: Icon(Icons.note)),

          DrawerTile(
              title: "Notes", leading: Icon(Icons.home), onTap: () {
                Navigator.pop(context);
          }),
          DrawerTile(
              title: "Settings", leading: Icon(Icons.settings), onTap: () {
            Navigator.pop(context);
            Navigator.push(context, MaterialPageRoute(builder: (context) => SettingsPage()));
          }),
        ],
      ),
    );
  }
}
