import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'dart:math';
import 'package:flame/components.dart';
import 'package:orbital_dodge/main.dart';
import 'package:flame/camera.dart';
import 'game.dart';

class Planet extends PositionComponent with HasGameRef<OrbitalDodgeGame>{
  late double angle;
  late double orbitRadius;
  late final double radius;
  late double targetOrbit;
  double orbitLerpSpeed = 6.5;

  Planet({required this.radius, required this.orbitRadius, this.angle = 0}): targetOrbit = orbitRadius;


  @override
  void update(double dt){
    if(gameRef.isGameOver) return;
    angle += dt * 1.8;
    orbitRadius = orbitRadius + (targetOrbit - orbitRadius) * (1 - exp(-orbitLerpSpeed * dt));

    super.update(dt);
  }

  Vector2 get worldPosition {
    final vw = gameRef.size.x;
    final vh = gameRef.size.y;
    final center = Vector2(vw / 2, vh / 2);

    return Vector2(
      cos(angle) * orbitRadius + center.x,
      sin(angle) * orbitRadius + center.y,
    );
  }


  void reset(){
    angle = 0;
    orbitRadius = 120;
    targetOrbit = orbitRadius;
  }

  void render(Canvas canvas){
    final vw = gameRef.size.x;
    final vh = gameRef.size.y;
    final center = Offset(vw / 2, vh / 2);


    final orbitPaint = Paint()..style = PaintingStyle.stroke..strokeWidth = 1.2..color = Colors.white.withOpacity(0.23);
    canvas.drawCircle(center, orbitRadius, orbitPaint);

    final px = cos(angle) * orbitRadius + center.dx;
    final py = sin(angle) * orbitRadius + center.dy;
    final planetOffset = Offset(px, py);

    final planetPaint = Paint()..color = Colors.cyanAccent;
    canvas.drawCircle(planetOffset, radius, planetPaint);

    final shine = Paint()..color = Colors.white.withOpacity(0.7);
    canvas.drawCircle(Offset(px- radius * 0.35, py - radius * 0.35), radius * 0.22, shine);
  }


}