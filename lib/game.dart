import 'package:flame/camera.dart';
import 'package:flame/input.dart';
import 'package:flutter/material.dart';
import 'package:flame/game.dart';
import 'package:flame/events.dart';
import 'package:orbital_dodge/asteroids.dart';
import 'dart:math';
import 'background_stars.dart';
import 'package:flame/components.dart';
import 'planet.dart';
import 'package:flutter/material.dart';

class OrbitalDodgeGame extends FlameGame with PanDetector{
  @override
  Color backgroundColor() => Colors.black;

  late final Planet planet;
  bool isPaused = false;
  bool isGameOver = false;
  double baseOrbit = 120;
  double currentDragOffset = 0;
  TimerComponent? revertTimer;

  @override
  Future<void> onLoad() async{
    final camera = CameraComponent.withFixedResolution(width: 360, height: 800);
    add(camera);

    add(BackgroundStars());

    planet = Planet(radius: 6, orbitRadius: baseOrbit, angle: 0);

    add(planet);
  }


  //---------Planet radius toggle

  @override
  void onPanStart(DragStartInfo info){
    revertTimer?.removeFromParent();
    revertTimer = null;
  }

  @override
  void onPanUpdate(DragUpdateInfo info){
    if(isGameOver) return;

    double dy =info.delta.global.y;
    double senstivity = 0.5;
    currentDragOffset -= dy * senstivity;
    planet.orbitRadius = (baseOrbit + currentDragOffset).clamp(60, 200);
  }

  @override
  void onPanEnd(DragEndInfo info){
    _startRevertOrbit();
  }

  void _startRevertOrbit(){
    revertTimer?.removeFromParent();

    revertTimer = TimerComponent(
        period: 0.016,
        repeat: true,
        onTick: (){
          final diff = baseOrbit - planet.orbitRadius;
          planet.orbitRadius += diff * 0.15;

          if(diff.abs() < 0.5){
            planet.orbitRadius = baseOrbit;
            currentDragOffset = 0;
            revertTimer?.removeFromParent();
            revertTimer = null;
          }
        }
    );
    add(revertTimer!);
  }

  //--------Asteriod spawn

  final Random rng = Random();
  double spawnTimer = 0;
  double spawnInterval = 0.2;
  int score = 0;


  @override
  void update(double dt){
    if(isPaused || isGameOver){
      super.update(dt);
      return;
    }
    spawnTimer += dt;
    if(spawnTimer >= spawnInterval){
      spawnTimer = 0;
      int count = 1 + rng.nextInt(2);
      for(int i = 0; i < count; i++){
        _spawnAsteroid();
      }
    }

    //collision
    final asteroids = children.whereType<Asteroid>();
    for(final a in asteroids){

      final planetPos = planet.worldPosition;
      final dist = a.position.distanceTo(planetPos);
      if(dist <= (a.radius + planet.radius)){
        debugPrint('⚠️ Collision detected! Asteroid: ${a.position}, Planet: ${planetPos}, dist=$dist');
        _onCollision();
        _onCollision();
        break;
      }
    }
    super.update(dt);
  }

  void _spawnAsteroid(){
    final vw = size.x;
    final vh = size.y;
    final edge = rng.nextInt(4);
    double x = 0;
    double y = 0;

    final fromCorner = rng.nextDouble() < 0.6;


    if(fromCorner){
      final corner = rng.nextInt(4);
      switch(corner){
        case 0: x = -20; y = -20; break;
        case 1: x = vw + 20; y = -20; break;
        case 2: x = -20; y = vh + 20; break;
        default: x = vw + 20; y = vh + 20; break;
      }
    }
    else{
      final edge = rng.nextInt(4);
      switch(edge){
        //top edge
        case 0:
          if(rng.nextBool()){
            x = rng.nextDouble() * (vw / 6);
          }
          else{
            x = vw - rng.nextDouble() * (vw / 6);
          }
          y = -20;
          break;
         // bottom edge
        case 1:
          if(rng.nextBool()){
            x = rng.nextDouble() * (vw / 6);
          }
          else{
            x = vw - rng.nextDouble() * (vw / 6);
          }
          y = vh + 20;
          break;
         // left edge
        case 2:
          x = -20;
          if(rng.nextBool()){
            y = rng.nextDouble() * (vh / 6);
          }
          else{
            y = vh - rng.nextDouble() * (vh / 6);
          }
          break;
          //right edge
        default:
          x = vw + 20;
          if(rng.nextBool()){
            y = rng.nextDouble() * (vh / 6);
          }
          else{
            y = vh - rng.nextDouble() * (vh / 6);
          }
          break;
      }
    }

    final center = Vector2(vw/2, vh/2);
    final dir = (center - Vector2(x,y)).normalized();
    final angleOffset = (rng.nextDouble() - 0.5) * 0.6;
    final cosA = cos(angleOffset);
    final sinA = sin(angleOffset);
    final dirX = dir.x * cosA - dir.y * sinA;
    final dirY = dir.x * sinA + dir.y * cosA;
    final d = Vector2(dirX, dirY).normalized();
    final baseSpeed = 80.0 + score * 2.0 + rng.nextDouble() * 60;
    final asteroid = Asteroid(position: Vector2(x, y), velocity: d * baseSpeed, radius: rng.nextDouble() * 10);
    add(asteroid);

  }

  void _onCollision() {
    isGameOver = true;
    overlays.add('GameOverMenu');
  }

  void resetGame(){
    isGameOver = false;
    spawnTimer = 0;
    children.whereType<Asteroid>().forEach((a) => a.removeFromParent());

    planet.orbitRadius = baseOrbit;
    currentDragOffset = 0;
  }

}