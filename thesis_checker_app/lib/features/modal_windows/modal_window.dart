import 'dart:math';
import 'package:flutter/material.dart';

/// A modal window to which content can be added
class ModalWindow extends StatefulWidget {
  final Widget child;

  const ModalWindow({
    super.key,
    required this.child
  });

  static ModalWindowState of(BuildContext context) {
    final state =
    context.findAncestorStateOfType<ModalWindowState>();
    assert(state != null, 'Analysis Options Dialog not found higher up the tree');
    return state!;
  }

  @override
  State<ModalWindow> createState() => ModalWindowState();
}

class ModalWindowState extends State<ModalWindow> with SingleTickerProviderStateMixin {
  double _scale = 0.0;

  late final AnimationController _animationController;
  late final Animation<double> _shakeAnim;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => setState(() => _scale = 1.0)
    );

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500)
    );

    _shakeAnim = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.elasticOut
      )
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void shake() {
    _animationController.forward(from: 0.0);
  }

  @override
  Widget build(BuildContext context) {
    final backgroundColor = Theme.of(context).canvasColor;
    final borderColor = Theme.of(context).inputDecorationTheme.border?.borderSide.color;
    final maxDialogHeight = MediaQuery.of(context).size.height * 0.9;

    return AnimatedBuilder(
      animation: _shakeAnim,
      builder: (context, child) {
        final offset = sin(_shakeAnim.value * pi * 4) * 12;
        return Transform.translate(
          offset: Offset(offset, 0),
          child: child,
        );
      },
      child: Dialog(
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(28.0),
        ),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: 580.0,
            maxHeight: maxDialogHeight,
          ),
          child: SingleChildScrollView(
            child: Center(
              child: AnimatedScale(
                scale: _scale,
                duration: const Duration(milliseconds: 250),
                curve: const Cubic(0.34, 1.56, 0.64, 1),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(28.0),
                  decoration: BoxDecoration(
                    color: backgroundColor,
                    border: Border.all(color: borderColor!),
                    borderRadius: BorderRadius.all(
                      Radius.circular(28.0)
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withAlpha(46),
                        blurRadius: 64,
                        offset: const Offset(0, 24),
                      ),
                    ],
                  ),
                  child: widget.child
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
