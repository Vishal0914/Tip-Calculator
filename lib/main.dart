import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:tip_calculator/Home.dart';
void main()
{
  runApp(const Calculator());
}

class Calculator extends StatelessWidget
{
  const Calculator({super.key});
  Widget build(BuildContext context)
  {
    return MaterialApp(
      title: "Calculator",
      home: Home(),
    );
  }
}