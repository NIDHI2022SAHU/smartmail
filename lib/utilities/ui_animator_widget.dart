// ignore_for_file: constant_identifier_names

import 'package:flutter/material.dart';

enum AnimationDirection {
  TOP,
  BOTTOM,
  LEFT,
  RIGHT,
}

enum AnimationType {
  ALL,
  SCALE_ONLY,
  TRANSLATE_ONLY,
}

class UIAnimaterWidget extends StatefulWidget {
  const UIAnimaterWidget({
    Key? key,
    required this.child,
    this.delayBegin = 0.000,
    this.delayEnd = 1.000,
    this.animationDuration = const Duration(seconds: 1),
    this.animationDirection = AnimationDirection.BOTTOM,
    this.animationType = AnimationType.TRANSLATE_ONLY,
    this.scaleCurve = Curves.fastOutSlowIn,
  }) : super(key: key);

  final double delayBegin;
  final double delayEnd;
  final Duration animationDuration;
  final Widget child;
  final AnimationDirection animationDirection;
  final AnimationType animationType;
  final Curve scaleCurve;

  @override
  State<UIAnimaterWidget> createState() => _UIAnimaterWidgetState();
}

class _UIAnimaterWidgetState extends State<UIAnimaterWidget>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation scaleAnimation;
  late Animation translateAnimation;

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: widget.animationDuration,
    );

    scaleAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Interval(
          widget.delayBegin,
          widget.delayEnd,
          curve: widget.scaleCurve,
        ),
      ),
    );
    translateAnimation = Tween<double>(
      begin: 50,
      end: 0,
    ).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ),
    );

    _animationController.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AnimatedBuilder(
          animation: _animationController,
          builder: (context, child) {
            return Transform.scale(
              scale: getSizeScale(),
              child: Transform.translate(
                offset: getOffset(),
                child: AnimatedOpacity(
                  opacity: scaleAnimation.value,
                  duration: widget.animationDuration,
                  child: child!,
                ),
              ),
            );
          },
          child: mainView(),
        ),
      ],
    );
  }

  double getSizeScale() {
    if (widget.animationType == AnimationType.ALL ||
        widget.animationType == AnimationType.SCALE_ONLY) {
      return scaleAnimation.value;
    } else {
      return 1;
    }
  }

  Offset getOffset() {
    if (widget.animationType == AnimationType.ALL ||
        widget.animationType == AnimationType.TRANSLATE_ONLY) {
      switch (widget.animationDirection) {
        case AnimationDirection.BOTTOM:
          return Offset(0.0, translateAnimation.value);
        case AnimationDirection.TOP:
          return Offset(0.0, -(translateAnimation.value));
        case AnimationDirection.RIGHT:
          return Offset(translateAnimation.value, 0.0);
        case AnimationDirection.LEFT:
          return Offset(-(translateAnimation.value), 0.0);
        default:
          return Offset(0.0, translateAnimation.value);
      }
    } else {
      return const Offset(0.0, 0.0);
    }
  }

  Widget mainView() {
    return Container(
// height: SizeConfig.heightMultiplier * 21,
// width: SizeConfig.heightMultiplier * 21,
      child: widget.child,
    );
  }
}
