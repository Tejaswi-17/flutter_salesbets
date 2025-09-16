import 'package:flutter/material.dart';


class AnimatedWinBanner extends StatefulWidget {
  final String message;
  AnimatedWinBanner({required this.message});


  @override
  _AnimatedWinBannerState createState() => _AnimatedWinBannerState();
}


class _AnimatedWinBannerState extends State<AnimatedWinBanner> with SingleTickerProviderStateMixin {
  late final AnimationController _c;
  late final Animation<double> _scale;


  @override
  void initState() {
    super.initState();
    _c = AnimationController(vsync: this, duration: Duration(milliseconds: 900));
    _scale = CurvedAnimation(parent: _c, curve: Curves.elasticOut);
    _c.forward();
  }


  @override
  void dispose() { _c.dispose(); super.dispose(); }


  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scale,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(color: Colors.greenAccent.shade700, borderRadius: BorderRadius.circular(24)),
        child: Text(widget.message, style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
      ),
    );
  }
}