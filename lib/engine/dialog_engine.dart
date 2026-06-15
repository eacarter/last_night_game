import 'package:flutter/material.dart';
import 'dart:async';

class DialogLine {
  final String speaker;
  final String text;
  final String? portrait; // emoji or icon identifier
  final Color? speakerColor;

  const DialogLine({
    required this.speaker,
    required this.text,
    this.portrait,
    this.speakerColor,
  });
}

class DialogSequence {
  final List<DialogLine> lines;
  final VoidCallback? onComplete;

  const DialogSequence({required this.lines, this.onComplete});
}

class DialogEngine extends StatefulWidget {
  final DialogSequence sequence;
  final VoidCallback onDismiss;

  const DialogEngine({
    super.key,
    required this.sequence,
    required this.onDismiss,
  });

  @override
  State<DialogEngine> createState() => _DialogEngineState();
}

class _DialogEngineState extends State<DialogEngine>
    with SingleTickerProviderStateMixin {
  int _lineIndex = 0;
  int _charIndex = 0;
  String _displayedText = '';
  Timer? _typeTimer;
  late AnimationController _boxController;
  late Animation<double> _boxAnimation;
  bool _lineComplete = false;

  @override
  void initState() {
    super.initState();
    _boxController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    );
    _boxAnimation = CurvedAnimation(
      parent: _boxController,
      curve: Curves.easeOut,
    );
    _boxController.forward();
    _startTyping();
  }

  void _startTyping() {
    _displayedText = '';
    _charIndex = 0;
    _lineComplete = false;
    final fullText = widget.sequence.lines[_lineIndex].text;
    _typeTimer = Timer.periodic(const Duration(milliseconds: 28), (t) {
      if (_charIndex < fullText.length) {
        setState(() {
          _displayedText = fullText.substring(0, _charIndex + 1);
          _charIndex++;
        });
      } else {
        t.cancel();
        setState(() => _lineComplete = true);
      }
    });
  }

  void _skipOrAdvance() {
    if (!_lineComplete) {
      _typeTimer?.cancel();
      setState(() {
        _displayedText = widget.sequence.lines[_lineIndex].text;
        _lineComplete = true;
      });
      return;
    }

    if (_lineIndex < widget.sequence.lines.length - 1) {
      setState(() => _lineIndex++);
      _startTyping();
    } else {
      widget.sequence.onComplete?.call();
      widget.onDismiss();
    }
  }

  @override
  void dispose() {
    _typeTimer?.cancel();
    _boxController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final line = widget.sequence.lines[_lineIndex];
    final isLast = _lineIndex == widget.sequence.lines.length - 1;
    final size = MediaQuery.of(context).size;

    return GestureDetector(
      onTap: _skipOrAdvance,
      behavior: HitTestBehavior.opaque,
      child: Align(
        alignment: Alignment.bottomCenter,
        child: ScaleTransition(
          scale: _boxAnimation,
          child: Container(
            width: size.width,
            margin: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF0D0D1A),
              border: Border.all(color: const Color(0xFF4A9EFF), width: 2),
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF4A9EFF).withOpacity(0.3),
                  blurRadius: 16,
                  spreadRadius: 2,
                ),
              ],
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    if (line.portrait != null) ...[
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: line.speakerColor ?? const Color(0xFF4A9EFF),
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(6),
                          color: const Color(0xFF1A1A2E),
                        ),
                        child: Center(
                          child: Text(
                            line.portrait!,
                            style: const TextStyle(fontSize: 24),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                    ],
                    Expanded(
                      child: Text(
                        line.speaker,
                        style: TextStyle(
                          color: line.speakerColor ?? const Color(0xFF4A9EFF),
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 2,
                          fontFamily: 'Courier',
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                const Divider(color: Color(0xFF2A2A4A), height: 1),
                const SizedBox(height: 10),
                Text(
                  _displayedText,
                  style: const TextStyle(
                    color: Color(0xFFE8E8F0),
                    fontSize: 14,
                    height: 1.6,
                    fontFamily: 'Courier',
                  ),
                ),
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerRight,
                  child: _lineComplete
                      ? _BlinkWidget(
                          child: Text(
                            isLast ? '[ END ]' : '[ NEXT ▶ ]',
                            style: TextStyle(
                              color: line.speakerColor ?? const Color(0xFF4A9EFF),
                              fontSize: 11,
                              letterSpacing: 2,
                            ),
                          ),
                        )
                      : const SizedBox(height: 16),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BlinkWidget extends StatefulWidget {
  final Widget child;
  const _BlinkWidget({required this.child});

  @override
  State<_BlinkWidget> createState() => _BlinkWidgetState();
}

class _BlinkWidgetState extends State<_BlinkWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(opacity: _ctrl, child: widget.child);
  }
}

// Choice dialog for branching conversations
class ChoiceDialog extends StatelessWidget {
  final String prompt;
  final List<String> choices;
  final void Function(int index) onChoice;

  const ChoiceDialog({
    super.key,
    required this.prompt,
    required this.choices,
    required this.onChoice,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        margin: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFF0D0D1A),
          border: Border.all(color: const Color(0xFFFFD700), width: 2),
          borderRadius: BorderRadius.circular(8),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              prompt,
              style: const TextStyle(
                color: Color(0xFFE8E8F0),
                fontSize: 13,
                fontFamily: 'Courier',
              ),
            ),
            const SizedBox(height: 12),
            ...choices.asMap().entries.map(
              (e) => GestureDetector(
                onTap: () => onChoice(e.key),
                child: Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: const Color(0xFFFFD700)),
                    borderRadius: BorderRadius.circular(4),
                    color: const Color(0xFF1A1A0D),
                  ),
                  child: Text(
                    '▶  ${e.value}',
                    style: const TextStyle(
                      color: Color(0xFFFFD700),
                      fontSize: 13,
                      fontFamily: 'Courier',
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
