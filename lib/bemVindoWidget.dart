import 'package:flutter/material.dart';

class BemVindoWidget extends StatelessWidget {
  const BemVindoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Bem-vindo',
      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
    );
  }
}
