import 'package:flutter/material.dart';
import '../engine/game_state.dart';

class HudOverlay extends StatelessWidget {
  final GameState gameState;

  const HudOverlay({super.key, required this.gameState});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildActBadge(),
            const SizedBox(height: 8),
            _buildObjectiveCard(),
            if (gameState.clues.isNotEmpty) ...[
              const SizedBox(height: 8),
              _buildClueIndicator(),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildActBadge() {
    final actLabels = {
      GameAct.act2_streetSearch: 'ACT II — THE SEARCH',
      GameAct.act3_phoneCalls: 'ACT III — THE CALLS',
      GameAct.act4_workplace: 'ACT IV — THE TRUTH',
      GameAct.act5_truth: 'ACT V — THE RECKONING',
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xFF0A0A1A).withOpacity(0.9),
        border: Border.all(color: const Color(0xFF4A9EFF).withOpacity(0.5)),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        actLabels[gameState.currentAct] ?? 'METRO CITY',
        style: const TextStyle(
          color: Color(0xFF4A9EFF),
          fontSize: 10,
          letterSpacing: 2,
          fontFamily: 'Courier',
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildObjectiveCard() {
    String objective = _getObjective();

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFF0A0A1A).withOpacity(0.85),
        border: Border.all(color: const Color(0xFF2A2A4A)),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            '▶ OBJECTIVE',
            style: TextStyle(
              color: Color(0xFFFFD700),
              fontSize: 9,
              letterSpacing: 2,
              fontFamily: 'Courier',
            ),
          ),
          const SizedBox(height: 4),
          Text(
            objective,
            style: const TextStyle(
              color: Color(0xFFE8E8F0),
              fontSize: 11,
              fontFamily: 'Courier',
              height: 1.4,
            ),
          ),
          const SizedBox(height: 6),
          _buildProgress(),
        ],
      ),
    );
  }

  String _getObjective() {
    if (!gameState.hasFlag(PlayerFlag.heardFromTyrone)) {
      return 'Find Tyrone at the gas station.\nHe was with Marcus last night.';
    }
    if (!gameState.hasFlag(PlayerFlag.heardFromJasmine)) {
      return 'Track down Jasmine at the salon.\nTyrone mentioned she was still out.';
    }
    if (!gameState.hasFlag(PlayerFlag.heardFromDarius)) {
      return 'Go to Darius at the corner store.\nHe knows what Marcus was hiding.';
    }
    if (!gameState.hasFlag(PlayerFlag.bossConversationDone)) {
      return 'You\'re late for work. Get to\nCityline Offices. Something is wrong.';
    }
    if (!gameState.hasFlag(PlayerFlag.answeredThirdCall)) {
      return 'The calls won\'t stop. You need\nto answer. Answer the phone.';
    }
    return 'Go to the Metro City Coroner\'s Office.\nThey\'ve been waiting for you.';
  }

  Widget _buildProgress() {
    final steps = [
      ('Tyrone', gameState.hasFlag(PlayerFlag.heardFromTyrone)),
      ('Jasmine', gameState.hasFlag(PlayerFlag.heardFromJasmine)),
      ('Darius', gameState.hasFlag(PlayerFlag.heardFromDarius)),
      ('Work', gameState.hasFlag(PlayerFlag.bossConversationDone)),
    ];

    return Row(
      children: steps.map((step) {
        return Expanded(
          child: Container(
            margin: const EdgeInsets.only(right: 3),
            height: 4,
            decoration: BoxDecoration(
              color: step.$2
                  ? const Color(0xFF4A9EFF)
                  : const Color(0xFF2A2A4A),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildClueIndicator() {
    return GestureDetector(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: const Color(0xFF0A0A1A).withOpacity(0.85),
          border: Border.all(color: const Color(0xFFD4A017).withOpacity(0.5)),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('🔍', style: TextStyle(fontSize: 12)),
            const SizedBox(width: 6),
            Text(
              '${gameState.clues.length} CLUE${gameState.clues.length > 1 ? 'S' : ''} COLLECTED',
              style: const TextStyle(
                color: Color(0xFFD4A017),
                fontSize: 10,
                letterSpacing: 1,
                fontFamily: 'Courier',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
