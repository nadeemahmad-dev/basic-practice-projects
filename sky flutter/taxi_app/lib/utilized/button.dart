
import 'package:flutter/material.dart';

class ButtonStyle1 extends StatelessWidget {
  String title;
  Color txtcolor;
  Color bgcolor;
  VoidCallback callback;
  ButtonStyle1({super.key, required this.title, required this.callback, required this.txtcolor, required this.bgcolor});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
                  onPressed: callback,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: bgcolor,
                    side: BorderSide(color: txtcolor),
                    padding: const EdgeInsets.symmetric(vertical: 16.0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    
                    ),
                    
                  ),
                  child: Center(
                    child: Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: txtcolor,
                      ),
                    ),
                  ),
                );
  }
}

