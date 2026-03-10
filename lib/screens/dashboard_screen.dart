import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../constants/styles.dart';
import '../controllers/dashboard_controller.dart';
import '../utilities/parent_widget.dart';
import '../utilities/size_config.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dashboardController = context.read<DashboardController>();
    return ParentWidget(
      childWidget: Scaffold(
        appBar: AppBar(
          title: Text(
            "title",
            style: textStyleMontserratBold.copyWith(
              color: Colors.black,
              fontSize: SizeConfig.textMultiplier * 2.5,
            ),
          ),
          elevation: 0,
          backgroundColor: Colors.white,
        ),
        body: Column(
          children: [
          ],
        ),
      ),
    );
  }
}