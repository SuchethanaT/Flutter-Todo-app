import 'package:material_ui/material_ui.dart';

class TodoTitle extends StatelessWidget {
  final String taskName;
  final bool taskCompleted;
  final Function(bool?)? onChanged;

TodoTitle({
    super.key,
    required this.taskName,
    required  this.taskCompleted,
    required this.onChanged,
    });

  @override
  Widget build(BuildContext context) {

    

    return Padding(
      padding: const EdgeInsets.only(left:25.0,right: 25,top: 25),
      child: Container(
        padding: EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            //check box

            Checkbox(value: taskCompleted, onChanged: onChanged,activeColor: const Color.fromARGB(255, 255, 0, 0),),
            Text(
            taskName,
            style: TextStyle(decoration: taskCompleted? TextDecoration.lineThrough : TextDecoration.none  ) ,),
          ],
        ),
      ),
    );
  }
}
