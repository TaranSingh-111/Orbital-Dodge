import 'dart:convert';

import 'package:flutter/material.dart';
import 'game.dart';

class GameOverMenu extends StatelessWidget{
  final OrbitalDodgeGame game;

  const GameOverMenu({super.key, required this.game});

  @override
  Widget build(BuildContext context){
    return Center(
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.7),
          borderRadius: BorderRadius.circular(16)
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Game Over',
              style: TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.bold
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Score: ${0}',
              style: const TextStyle(color: Colors.white70, fontSize: 18),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
                onPressed: () {
                  game.resetGame();
                  game.overlays.remove('GameOverMenu');
                },
                child: const Text('Restart')
            )
          ],
        ),
      ),
    );
  }
}