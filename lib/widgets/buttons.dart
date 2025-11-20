import 'package:flutter/material.dart';



class my_button extends StatelessWidget {
  const my_button({super.key, 
    //required this.color,
    required this.title ,
    required this.onPressed
  });
  //final Color color;
  final String title;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: ElevatedButton(onPressed: onPressed
      , child: Text(title,
      style: TextStyle(
                fontFamily: 'Pacifico',
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color:Colors.black)
      )),
    );
  }
}
