import 'package:flame/components.dart';
import 'package:orbital_dodge/game.dart';
import 'package:flutter/material.dart';

class Asteroid extends PositionComponent with HasGameRef<OrbitalDodgeGame> {
  Vector2 velocity;
  final double radius;

  Asteroid({required Vector2 position, required this.velocity, required this.radius}){
    this.position = position;
    size = Vector2.all(radius * 2);
    anchor = Anchor.center;
  }

  @override
  void update(double dt){
    if(gameRef.isGameOver) return;
    position += velocity * dt;
    final vw = gameRef.size.x;
    final vh = gameRef.size.y;

    if(position.x < -100 || position.x > vw + 100 || position.y < -100 || position.y > vh + 100) removeFromParent();

    super.update(dt);
  }

  @override
  void render(Canvas canvas){
    final paint = Paint()..color = Colors.grey.shade300.withOpacity(0.9);
    canvas.drawCircle(Offset(position.x, position.y), radius, paint);
    final crater = Paint()..color = Colors.grey.shade700.withOpacity(0.6);
    canvas.drawCircle(Offset(position.x - radius * 0.3, position.y - radius * 0.3), radius * 0.3, crater);
  }
}