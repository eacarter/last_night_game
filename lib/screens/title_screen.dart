import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math' as math;
import '../engine/game_state.dart';
import '../engine/dialog_engine.dart';
import 'world_map_screen.dart';

class TitleScreen extends StatefulWidget {
  const TitleScreen({super.key});

  @override
  State<TitleScreen> createState() => _TitleScreenState();
}

class _TitleScreenState extends State<TitleScreen>
    with TickerProviderStateMixin {
  late AnimationController _rainCtrl;
  late AnimationController _fadeCtrl;
  late AnimationController _titleCtrl;
  bool _showMenu = false;
  bool _showCutscene = false;
  List<_RainDrop> _rainDrops = [];

  @override
  void initState() {
    super.initState();
    _rainDrops = List.generate(
      60,
      (i) => _RainDrop(math.Random()),
    );

    _rainCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();

    _fadeCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _titleCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    Future.delayed(const Duration(milliseconds: 600), () {
      if (mounted) {
        _fadeCtrl.forward();
        Future.delayed(const Duration(milliseconds: 1200), () {
          if (mounted) {
            _titleCtrl.forward();
            Future.delayed(const Duration(milliseconds: 800), () {
              if (mounted) setState(() => _showMenu = true);
            });
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _rainCtrl.dispose();
    _fadeCtrl.dispose();
    _titleCtrl.dispose();
    super.dispose();
  }

  void _startGame() {
    final gameState = GameStateProvider.of(context);
    gameState.advanceAct(GameAct.act1_wakeUp);
    setState(() => _showCutscene = true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Rain background
          AnimatedBuilder(
            animation: _rainCtrl,
            builder: (context, _) {
              for (var drop in _rainDrops) {
                drop.update(_rainCtrl.value);
              }
              return CustomPaint(
                size: MediaQuery.of(context).size,
                painter: _RainPainter(_rainDrops, _rainCtrl.value),
              );
            },
          ),

          // City silhouette
          _buildCitySilhouette(),

          // Title content
          FadeTransition(
            opacity: _fadeCtrl,
            child: SafeArea(
              child: Column(
                children: [
                  const Spacer(flex: 2),
                  SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0, 0.3),
                      end: Offset.zero,
                    ).animate(CurvedAnimation(
                      parent: _titleCtrl,
                      curve: Curves.easeOut,
                    )),
                    child: _buildTitleText(),
                  ),
                  const Spacer(),
                  if (_showMenu) _buildMenu(),
                  const Spacer(flex: 2),
                  _buildBottomCredits(),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),

          // Opening cutscene
          if (_showCutscene)
            _OpeningCutscene(
              onComplete: () {
                Navigator.of(context).pushReplacement(
                  PageRouteBuilder(
                    transitionDuration: const Duration(milliseconds: 1000),
                    pageBuilder: (_, __, ___) => const WorldMapScreen(),
                    transitionsBuilder: (_, anim, __, child) =>
                        FadeTransition(opacity: anim, child: child),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }

  Widget _buildCitySilhouette() {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: CustomPaint(
        size: Size(MediaQuery.of(context).size.width, 280),
        painter: _SilhouettePainter(),
      ),
    );
  }

  Widget _buildTitleText() {
    return Column(
      children: [
        const Text(
          'LAST NIGHT',
          style: TextStyle(
            color: Color(0xFFFFFFFF),
            fontSize: 48,
            fontWeight: FontWeight.w900,
            fontFamily: 'Courier',
            letterSpacing: 8,
            shadows: [
              Shadow(
                color: Color(0xFF4A9EFF),
                blurRadius: 30,
              ),
              Shadow(
                color: Color(0xFF4A9EFF),
                blurRadius: 60,
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: 200,
          height: 1,
          color: const Color(0xFF4A9EFF).withOpacity(0.4),
        ),
        const SizedBox(height: 12),
        const Text(
          'A METRO CITY STORY',
          style: TextStyle(
            color: Color(0xFF6080B0),
            fontSize: 12,
            letterSpacing: 5,
            fontFamily: 'Courier',
          ),
        ),
      ],
    );
  }

  Widget _buildMenu() {
    return Column(
      children: [
        _buildMenuButton('▶  NEW GAME', _startGame,
            primary: true),
        const SizedBox(height: 12),
        _buildMenuButton('⚙  OPTIONS', () {}, primary: false),
        const SizedBox(height: 12),
        _buildMenuButton('📖  CREDITS', () {}, primary: false),
      ],
    );
  }

  Widget _buildMenuButton(
    String label,
    VoidCallback onTap, {
    required bool primary,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
        decoration: BoxDecoration(
          color: primary
              ? const Color(0xFF4A9EFF).withOpacity(0.15)
              : Colors.transparent,
          border: Border.all(
            color: primary
                ? const Color(0xFF4A9EFF)
                : const Color(0xFF2A2A4A),
            width: primary ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(4),
          boxShadow: primary
              ? [
                  BoxShadow(
                    color: const Color(0xFF4A9EFF).withOpacity(0.2),
                    blurRadius: 20,
                  )
                ]
              : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            color: primary ? const Color(0xFF4A9EFF) : const Color(0xFF606080),
            fontSize: 14,
            fontFamily: 'Courier',
            letterSpacing: 2,
            fontWeight: primary ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _buildBottomCredits() {
    return const Text(
      'A STORY ABOUT LOVE, LOSS & MISSED CALLS',
      style: TextStyle(
        color: Color(0xFF303050),
        fontSize: 10,
        fontFamily: 'Courier',
        letterSpacing: 2,
      ),
    );
  }
}

class _OpeningCutscene extends StatefulWidget {
  final VoidCallback onComplete;
  const _OpeningCutscene({required this.onComplete});

  @override
  State<_OpeningCutscene> createState() => _OpeningCutsceneState();
}

class _OpeningCutsceneState extends State<_OpeningCutscene>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  int _panelIndex = 0;
  bool _showDialog = false;

  final _panels = [
    _CutscenePanel(
      background: Color(0xFF050510),
      text: 'Metro City. 7:43 AM.',
      textColor: Color(0xFF808090),
      emoji: '🌧',
    ),
    _CutscenePanel(
      background: Color(0xFF0A0510),
      text: 'Maya Carter wakes up alone.',
      textColor: Color(0xFF9090A0),
      emoji: '🛏',
    ),
    _CutscenePanel(
      background: Color(0xFF050A10),
      text: "Marcus borrowed her car last night.\nHe never came home.",
      textColor: Color(0xFFE8E8F0),
      emoji: '🚗',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..forward();

    _advancePanelAfterDelay();
  }

  void _advancePanelAfterDelay() {
    Timer(const Duration(seconds: 3), () {
      if (!mounted) return;
      if (_panelIndex < _panels.length - 1) {
        _ctrl.reverse().then((_) {
          if (mounted) {
            setState(() => _panelIndex++);
            _ctrl.forward();
            _advancePanelAfterDelay();
          }
        });
      } else {
        setState(() => _showDialog = true);
      }
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final panel = _panels[_panelIndex];
    return Stack(
      children: [
        FadeTransition(
          opacity: _ctrl,
          child: Container(
            color: panel.background,
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(panel.emoji, style: const TextStyle(fontSize: 72)),
                  const SizedBox(height: 24),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Text(
                      panel.text,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: panel.textColor,
                        fontSize: 18,
                        fontFamily: 'Courier',
                        height: 1.6,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (_showDialog)
          DialogEngine(
            sequence: const DialogSequence(lines: [
              DialogLine(
                speaker: 'MAYA',
                text:
                    "Marcus... where are you? You said you'd be back before sunrise.",
                portrait: '👩',
                speakerColor: Color(0xFFE060A0),
              ),
              DialogLine(
                speaker: 'MAYA',
                text:
                    "His phone goes straight to voicemail. That's... not like him.",
                portrait: '👩',
                speakerColor: Color(0xFFE060A0),
              ),
              DialogLine(
                speaker: 'MAYA',
                text:
                    "Something is off. I can feel it. I need to find him.",
                portrait: '👩',
                speakerColor: Color(0xFFE060A0),
              ),
              DialogLine(
                speaker: 'NARRATOR',
                text:
                    "Maya grabs her jacket and steps out into Metro City's gray morning. She doesn't know yet that today will change her life forever.",
                portrait: '📖',
                speakerColor: Color(0xFFB0B0C0),
              ),
            ]),
            onDismiss: widget.onComplete,
          ),
      ],
    );
  }
}

class _CutscenePanel {
  final Color background;
  final String text;
  final Color textColor;
  final String emoji;

  const _CutscenePanel({
    required this.background,
    required this.text,
    required this.textColor,
    required this.emoji,
  });
}

class _RainDrop {
  double x, y, speed, length, opacity;

  _RainDrop(math.Random rng)
      : x = rng.nextDouble(),
        y = rng.nextDouble(),
        speed = 0.3 + rng.nextDouble() * 0.5,
        length = 0.02 + rng.nextDouble() * 0.03,
        opacity = 0.1 + rng.nextDouble() * 0.3;

  void update(double tick) {
    y += speed * 0.008;
    if (y > 1.0 + length) {
      y = -length;
      x = math.Random().nextDouble();
    }
  }
}

class _RainPainter extends CustomPainter {
  final List<_RainDrop> drops;
  final double tick;

  _RainPainter(this.drops, this.tick);

  @override
  void paint(Canvas canvas, Size size) {
    for (final drop in drops) {
      final paint = Paint()
        ..color = const Color(0xFF4A9EFF).withOpacity(drop.opacity * 0.3)
        ..strokeWidth = 1.0;
      canvas.drawLine(
        Offset(drop.x * size.width, drop.y * size.height),
        Offset(
          drop.x * size.width - 2,
          (drop.y + drop.length) * size.height,
        ),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_RainPainter old) => true;
}

class _SilhouettePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0xFF080812);
    final rng = math.Random(99);

    double x = 0;
    while (x < size.width) {
      final w = 20.0 + rng.nextDouble() * 40;
      final h = 40.0 + rng.nextDouble() * 200;
      canvas.drawRect(
        Rect.fromLTWH(x, size.height - h, w, h),
        paint,
      );
      x += w + 2 + rng.nextDouble() * 8;
    }
  }

  @override
  bool shouldRepaint(_SilhouettePainter _) => false;
}
