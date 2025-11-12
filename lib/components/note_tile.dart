import 'package:flutter/material.dart';
import 'package:popover/popover.dart';

import 'note_settings.dart';

class MyNoteTile extends StatelessWidget {
  final String text;
  final void Function()? onEditPressed;
  final void Function()? onDeletePressed;
  const MyNoteTile({super.key, required this.text, required this.onDeletePressed, required this.onEditPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Theme.of(context).colorScheme.primary,
      ),
      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 25),
      margin: EdgeInsets.only(left: 25, top: 10),
      child: ListTile(
        title: Text(text),
        trailing: Builder(
          builder: (context) {
            return IconButton(onPressed: () {
              showPopover(
                  width: 100,
                  height: 100,
                  backgroundColor: Theme.of(context).colorScheme.surface,
                  context: context, bodyBuilder: (context)=>NoteSettings(
                onDeleteTap: onDeletePressed,
                onEditTap: onEditPressed,
              ));
            }, icon: Icon(Icons.more_vert));
          }
        )
      ),
    );
  }
}
