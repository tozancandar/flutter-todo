import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key, this.title});

  final String? title;

  static const double _toolbarHeight = 72.0;
  static const Color _backgroundColor = Color(0xFFD9D9D9);
  static const TextStyle _titleTextStyle = TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 24,
    height: 1,
    color: Colors.black,
  );

  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: true,
      backgroundColor: _backgroundColor,
      toolbarHeight: _toolbarHeight,
      title: Text(title ?? "", style: _titleTextStyle),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(_toolbarHeight);
}
