import 'dart:ffi';

import 'package:first_app/util/button.dart';
import 'package:material_ui/material_ui.dart';

class DialogBox extends StatelessWidget {
  final controller;
  final VoidCallback onSave;
  final VoidCallback onCancle;

  DialogBox({super.key, required this.controller,required this.onCancle,required this.onSave,});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      content: Container(
        height: 120,
        child: Column(
          children: [
            TextField(
              
              controller: controller,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blue),borderRadius: BorderRadius.circular(15),
                ),
                hintText: "Add a Task",
              ),
            ),
            const SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Button(onPressed: onSave, text: "Save"),
                const SizedBox(width: 5),
                Button(onPressed: onCancle, text: "Cancel"),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
