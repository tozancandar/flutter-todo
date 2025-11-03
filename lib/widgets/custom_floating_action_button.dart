import 'package:flutter/material.dart';

class CustomFloatingActionButton extends StatelessWidget {
  const CustomFloatingActionButton({super.key, this.onPress});

  final void Function()? onPress;

  static final _buttonStyle = ElevatedButton.styleFrom(
    backgroundColor: const Color(0xFFC7C7C7),
    fixedSize: const Size(150, 35),
  );

  static const _textStyle = TextStyle(
    color: Colors.black,
    fontSize: 12,
    height: 1,
    fontWeight: FontWeight.w400,
  );

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPress,
      style: _buttonStyle,
      child: const Text("TODO Ekle", style: _textStyle),
    );
  }
}
