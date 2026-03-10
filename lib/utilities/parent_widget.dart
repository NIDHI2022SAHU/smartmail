import 'package:flutter/material.dart';

class ParentWidget extends StatelessWidget {
  const ParentWidget({
    super.key,
    required this.childWidget,
  });
  final Widget childWidget;

  @override
  Widget build(BuildContext context) {
    return SafeArea(child: childWidget);
  }
}
