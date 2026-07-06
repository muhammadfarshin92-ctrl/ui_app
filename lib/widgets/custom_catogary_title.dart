import 'package:flutter/material.dart';

class CustomCatogaryTitle extends StatelessWidget {

  final int color;
  final String titleText;
  const CustomCatogaryTitle({super.key,required this.color,required this.titleText});

  @override
  Widget build(BuildContext context) {
    return  Container(
      padding: EdgeInsets.symmetric(vertical: 4,horizontal: 7),
      margin:EdgeInsets.symmetric(vertical: 4,horizontal: 7),
      decoration: BoxDecoration(
        border:Border.all(
          color: Color(color)

        ),
        borderRadius: BorderRadius.circular(20)
      ),
      child: Text(titleText),
    );
  }
}
