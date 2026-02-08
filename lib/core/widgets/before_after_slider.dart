import 'package:flutter/material.dart';

class BeforeAfterSlider extends StatefulWidget {
  final Widget before;
  final Widget after;

  const BeforeAfterSlider({
    super.key,
    required this.before,
    required this.after,
  });

  @override
  State<BeforeAfterSlider> createState() => _BeforeAfterSliderState();
}

class _BeforeAfterSliderState extends State<BeforeAfterSlider> {
  double _position = 0.5;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;

        return Stack(
          children: [
            // Before Image (Background)
            Positioned.fill(child: widget.before),

            // After Image (Foreground, clipped)
            Positioned.fill(
              child: ClipRect(
                clipper: _SliderClipper(_position),
                child: widget.after,
              ),
            ),

            // Slider Handle
            Positioned(
              left: width * _position - 20, // Center handle
              top: 0,
              bottom: 0,
              child: GestureDetector(
                onPanUpdate: (details) {
                  setState(() {
                    _position += details.delta.dx / width;
                    _position = _position.clamp(0.0, 1.0);
                  });
                },
                child: Container(
                  width: 40,
                  color: Colors.transparent, // Touch target
                  child: Center(
                    child: Container(
                      width: 2,
                      color: Colors.white,
                      child: Center(
                        child: Container(
                          width: 32,
                          height: 32,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(color: Colors.black45, blurRadius: 10),
                            ],
                          ),
                          child: const Icon(Icons.code, size: 16, color: Colors.black),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _SliderClipper extends CustomClipper<Rect> {
  final double fraction;

  _SliderClipper(this.fraction);

  @override
  Rect getClip(Size size) {
    return Rect.fromLTRB(0, 0, size.width * fraction, size.height);
  }

  @override
  bool shouldReclip(covariant _SliderClipper oldClipper) {
    return oldClipper.fraction != fraction;
  }
}
