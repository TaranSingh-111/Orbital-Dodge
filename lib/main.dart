import 'package:flame/camera.dart';
import 'package:flutter/material.dart';
import 'package:flame/game.dart';
import 'dart:math';
import 'background_stars.dart';
import 'package:flame/components.dart';
import 'game.dart';
import 'planet.dart';
import 'package:flutter/material.dart';
import 'game_over_menu.dart';

void main(){
  final game = OrbitalDodgeGame();

  runApp(
    GameWidget(
        game: game,
      overlayBuilderMap: {
          'GameOverMenu': (context, game) => GameOverMenu(game: game as OrbitalDodgeGame)
      },
    )
  );
}

