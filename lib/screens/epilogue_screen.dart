import 'package:flutter/material.dart';
import 'dart:async';
import '../engine/game_state.dart';

class EpilogueScreen extends StatefulWidget {
  const EpilogueScreen({super.key});

  @override
  State<EpilogueScreen> createState() => _EpilogueScreenState();
}

class _EpilogueScreenState extends State<EpilogueScreen>
    with TickerProviderStateMixin {
  late AnimationController _fadeCtrl;
  late AnimationController _textCtrl;
  int _visibleLines = 0;
  Timer? _lineTimer;

  final List<String> _epilogueLines = [
    '',
    'Maya identified his body at 4:17 PM.',
    '',
    'She held the ring for twenty-three minutes',
    'before she could move again.',
    '',
    'The calls — three of them —',
    "had been Metro City PD all along.",
    '',
    'She had thought they were bill collectors.',
    '',
    'Marcus had paid every bill before he left.',
    'He always did.',
    '',
    '—',
    '',
    'In his last text draft — unsent —',
    'he had written:',
    '',
    '"Coming home soon. Got something to ask you.',
    " Don't go anywhere. — M\"",
    '',
    '—',
    '',
    '            F I N',
  ];

  @override
  void initState() {
    super.initState();
    _fadeCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..forward();
    _textCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 600));
    _startReveal();
  }

  void _startReveal() {
    _lineTimer = Timer.periodic(const Duration(milliseconds: 700), (t) {
      if (_visibleLines < _epilogueLines.length) {
        setState(() => _visibleLines++);
      } else {
        t.cancel();
      }
    });
  }

  @override
  void dispose() {
    _fadeCtrl.dispose();
    _textCtrl.dispose();
    _lineTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: FadeTransition(
        opacity: _fadeCtrl,
        child: Column(
          children: [
            const Spacer(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: _epilogueLines
                    .take(_visibleLines)
                    .map(
                      (line) => Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Text(
                          line,
                          style: TextStyle(
                            color: line == '            F I N'
                                ? const Color(0xFF808090)
                                : line.startsWith('"')
                                    ? const Color(0xFFD4A017)
                                    : const Color(0xFF9090A0),
                            fontSize: line == '            F I N' ? 16 : 14,
                            fontFamily: 'Courier',
                            height: 1.6,
                            fontStyle: line.startsWith('"')
                                ? FontStyle.italic
                                : FontStyle.normal,
                            letterSpacing:
                                line == '            F I N' ? 4 : 0.5,
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
            const Spacer(),
            if (_visibleLines >= _epilogueLines.length)
              Padding(
                padding: const EdgeInsets.only(bottom: 40),
                child: GestureDetector(
                  onTap: () {
                    Navigator.of(context).popUntil((route) => route.isFirst);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 32, vertical: 14),
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xFF404060)),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Text(
                      '[ RETURN TO TITLE ]',
                      style: TextStyle(
                        color: Color(0xFF606080),
                        fontSize: 12,
                        fontFamily: 'Courier',
                        letterSpacing: 2,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
