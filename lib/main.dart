import 'package:flutter/material.dart';
import 'package:projeto_mobile_1/primeiraTela.dart';
import 'package:projeto_mobile_1/BemVindoWidget.dart';

void main() {
  runApp(MaterialApp(
    home: Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          SizedBox(height: 40),
          BemVindoWidget(),
          Expanded(child: PrimeiraTelaState()),
        ],
      ),
    ),
    theme: ThemeData(useMaterial3: false),
  ));
}
