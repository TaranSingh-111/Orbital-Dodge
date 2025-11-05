import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'dart:math';
import 'package:flame/components.dart';
import 'game.dart';

import 'package:orbital_dodge/main.dart';

class BackgroundStars extends Component with HasGameRef<OrbitalDodgeGame>{
  final Random rng = Random();
  final List<Vector2> stars = [];

  BackgroundStars(){
    for(var i = 0; i < 120; i++)
      stars.add(Vector2(rng.nextDouble(), rng.nextDouble()));
  }

  @override
  void render(Canvas canvas){
    final vw = gameRef.size.x;
    final vh = gameRef.size.y;
    for(var i = 0; i < stars.length; i++){
      final p = stars[i];
      final x = p.x * vw;
      final y = p.y * vh;
      final r = (i % 4 == 0) ? 1.8 : 0.9;
      final paint = Paint()..color = Colors.white.withOpacity(0.8 - (i % 5) * 0.08);
      canvas.drawCircle(Offset(x, y), r, paint);
    }

    final centre = Offset(vw / 2, vh / 2);
    final rad = 10.0;
    final sun = Paint()..shader = RadialGradient(colors: [Colors.orangeAccent, Colors.deepOrange.withOpacity(0.5)]).createShader(Rect.fromCircle(center: centre, radius: rad));
    canvas.drawCircle(centre, rad, sun);
  }
}