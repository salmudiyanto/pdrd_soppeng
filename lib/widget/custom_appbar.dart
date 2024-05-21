import 'package:flutter/material.dart';
import 'package:pdrd_soppeng/const.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget child;
  final double height;

  CustomAppBar({
    required this.child,
    this.height = kToolbarHeight,
  });

  @override
  Size get preferredSize => Size.fromHeight(height);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: preferredSize.height,
      color: VariableAPK.backgroundColor,
      alignment: Alignment.center,
      child: child,
    );
  }
}
