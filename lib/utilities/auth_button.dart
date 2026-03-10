import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../constants/app_colors.dart';
import '../utilities/size_config.dart';
import 'empty_view.dart';

class AuthButton extends StatelessWidget {
  final bool isLoading;
  final VoidCallback onTap;
  final String title;
  final double width;
  final String? subTitle;

  const AuthButton({
    super.key,
    required this.isLoading,
    required this.onTap,
    required this.title,
    required this.width,
    this.subTitle,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 5,
      clipBehavior: Clip.antiAlias,
      color: Theme.of(context).primaryColor,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        splashColor: Theme.of(context).primaryColorDark,
        onTap: () {
          if (!isLoading) {
            onTap();
          }
        },
        child: Container(
          width: width,
          padding: const EdgeInsets.symmetric(
            vertical: 12,
            horizontal: 8,
          ),
          child: !isLoading
              ? Row(
                  children: [
                    const Spacer(),
                    Column(
                      children: [
                        Text(
                          title,
                          style: TextStyle(
                            fontSize: SizeConfig.textMultiplier * 1.8,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                        subTitle != null
                            ? Text(
                                subTitle!,
                                style: TextStyle(
                                  fontSize: SizeConfig.textMultiplier * 1.3,
                                  color: Colors.white,
                                ),
                              )
                            : EmptyView(),
                      ],
                    ),
                    const Spacer(),
                    CircleAvatar(
                      backgroundColor: AppColors.primaryDarkColor,
                      radius: SizeConfig.widthMultiplier * 3.5,
                      child: Icon(
                        Icons.arrow_forward,
                        color: Colors.white,
                        size: SizeConfig.widthMultiplier * 4,
                      ),
                    )
                  ],
                )
              : Padding(
                  padding: const EdgeInsets.symmetric(
                    // vertical: SizeConfig.widthMultiplier * 3,
                    vertical: 0,
                  ),
                  // child: const LinearProgressIndicator(
                  //   backgroundColor: Colors.white24,
                  //   color: Colors.white70,
                  // ),
                  child: Center(
                    child: LoadingAnimationWidget.progressiveDots(
                      color: Colors.white,
                      size: SizeConfig.widthMultiplier * 8,
                    ),
                  ),
                  // child: Center(
                  //   child: CircularProgressIndicator(
                  //     color: Colors.white,
                  //     // size: SizeConfig.widthMultiplier * 8,
                  //   ),
                  // ),
                ),
        ),
      ),
    );
  }
}
