import 'package:flutter/material.dart';

class CustomFromTextField extends StatelessWidget {
    CustomFromTextField({this.onChanged ,this.hintText,this.obscureText=false});
   Function(String)? onChanged;
  String? hintText;
  bool? obscureText;
  @override
  Widget build(BuildContext context) {
    return  TextFormField(
      obscureText: obscureText!,
      validator: (data){
        if(data!.isEmpty){
          return 'field is required';
        }
      },
      onChanged:onChanged ,
      decoration: InputDecoration(
        hintText:hintText,
          helperStyle: TextStyle(
            color: Colors.white
          ),
          enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                  color: Colors.white
              )
          ),
          border: OutlineInputBorder(
              borderSide: BorderSide(
                  color: Colors.white
              )
          )
      ),
    );
  }
}
