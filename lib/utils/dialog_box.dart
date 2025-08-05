import 'package:flutter/material.dart';
import 'package:to_do_practice/utils/my_buttons.dart';

class DialogBox extends StatelessWidget {
  final controller;
  VoidCallback onSave;
  VoidCallback onCancel;
  DialogBox({
    super.key,
    required this.controller,
    required this.onSave,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.yellow,
      content: Container(
        height: 120,
        child: Column(
          children: [
            //textfield
            TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: "Add Tasks...",
                hintStyle: TextStyle(color: Colors.blueGrey),
              ),
            ),
            //buttons ->
            SizedBox(height: 20),
            Row(
              children: [
                //save-button
                MyButtons(text: "Save", onPressed: onSave),
                SizedBox(width: 60),
                MyButtons(text: "Cancel", onPressed: onCancel),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
