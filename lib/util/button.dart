import 'package:material_ui/material_ui.dart';

class Button extends StatelessWidget {
  final String text;
  VoidCallback onPressed;
  Button({super.key,required this.text ,required this.onPressed,});

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
    
      
      color: Colors.blue,
      
      onPressed: onPressed,
      
      child: Text(text , style: TextStyle(color: Colors.white),),
    );
  }
}
