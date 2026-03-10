import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controllers/dummy_controller.dart';
import '../utilities/parent_widget.dart';

class DummyScreen extends StatelessWidget {
  const DummyScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final dummyController = context.read<DummyController>();
    return const ParentWidget(
      childWidget: Scaffold(
        body: Center(
          child: Text("login"),
        ),
      ),
    );
  }
}
