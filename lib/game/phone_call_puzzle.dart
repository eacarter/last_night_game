import 'package:flutter/material.dart';
import 'dart:async';
import '../engine/game_state.dart';
import '../engine/dialog_engine.dart';
import '../data/npc_dialogs.dart';

class PhoneCallPuzzle extends StatefulWidget {
  final GameState gameState;
  final VoidCallback onComplete;

  const PhoneCallPuzzle({
    super.key,
    required this.gameState,
    required this.onComplete,
  });

  @override
  State<PhoneCallPuzzle> createState() => _PhoneCallPuzzleState();
}

class _PhoneCallPuzzleState extends State<PhoneCallPuzzle>
    with TickerProviderStateMixin {
  int _callsReceived = 0;
  bool _phoneRinging = false;
  bool _showDialog = false;
  DialogSequence? _currentDialog;
  late AnimationController _ringController;
  late Animation<double> _ringAnim;
  late AnimationController _screenFlash;
  Timer? _callTimer;
  bool _puzzleComplete = false;
  String _statusText = 'Searching the city for clues about Marcus...';

  final List<String> _missedCallLog = [];

  @override
  void initState() {
    super.initState();
    _ringController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    )..repeat(reverse: true);

    _screenFlash = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _scheduleNextCall();
  }

  void _scheduleNextCall() {
    final delays = [3000, 5000, 4000];
    if (_callsReceived >= delays.length) return;

    _callTimer = Timer(Duration(milliseconds: delays[_callsReceived]), () {
      if (mounted) {
        setState(() {
          _phoneRinging = true;
          _callsReceived++;
        });
        widget.gameState.incrementPhoneCall();

        // Auto-decline first two calls after 5 seconds
        if (_callsReceived < 3) {
          Timer(const Duration(seconds: 5), () {
            if (mounted && _phoneRinging) {
              _declineCall();
            }
          });
        }
      }
    });
  }

  void _answerCall() {
    setState(() {
      _phoneRinging = false;
    });

    DialogSequence? dialog;
    if (_callsReceived == 1) {
      dialog = NpcDialogs.phoneCall1();
    } else if (_callsReceived == 2) {
      dialog = NpcDialogs.phoneCall2();
    } else {
      dialog = NpcDialogs.phoneCall3Answered();
      widget.gameState.setFlag(PlayerFlag.answeredThirdCall);
    }

    setState(() {
      _currentDialog = dialog;
      _showDialog = true;
    });
  }

  void _declineCall() {
    setState(() {
      _phoneRinging = false;
    });

    final logEntry = 'Call ${_callsReceived}: (313) 555-0197 — Missed';
    _missedCallLog.add(logEntry);

    if (_callsReceived == 1) {
      widget.gameState.setFlag(PlayerFlag.ignoredFirstCall);
      setState(() => _statusText = 'That number again... probably nothing.');
    } else if (_callsReceived == 2) {
      widget.gameState.setFlag(PlayerFlag.answeredSecondCall);
      setState(() => _statusText = "Three times? They're persistent...");
    }

    if (_callsReceived < 3) {
      _scheduleNextCall();
    } else {
      _checkPuzzleComplete();
    }
  }

  void _checkPuzzleComplete() {
    if (_callsReceived >= 3) {
      setState(() => _puzzleComplete = true);
      Future.delayed(const Duration(milliseconds: 800), () {
        if (mounted) widget.onComplete();
      });
    }
  }

  @override
  void dispose() {
    _ringController.dispose();
    _screenFlash.dispose();
    _callTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Stack(
      children: [
        // Background — phone lock screen aesthetic
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF050510), Color(0xFF0A0A20)],
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _buildStatusBar(),
                  const SizedBox(height: 20),
                  _buildCallLog(),
                  const Spacer(),
                  _buildPhoneDisplay(size),
                  const Spacer(),
                  _buildProgressIndicator(),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),

        // Ringing overlay
        if (_phoneRinging) _buildRingingOverlay(),

        // Dialog overlay
        if (_showDialog && _currentDialog != null)
          _buildDialogOverlay(),
      ],
    );
  }

  Widget _buildStatusBar() {
    return Row(
      children: [
        const Text(
          '📱 MAYA\'S PHONE',
          style: TextStyle(
            color: Color(0xFF4A9EFF),
            fontSize: 12,
            letterSpacing: 2,
            fontFamily: 'Courier',
            fontWeight: FontWeight.bold,
          ),
        ),
        const Spacer(),
        Text(
          '${_callsReceived}/3 calls',
          style: const TextStyle(
            color: Color(0xFF606080),
            fontSize: 11,
            fontFamily: 'Courier',
          ),
        ),
      ],
    );
  }

  Widget _buildCallLog() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF0D0D1A),
        border: Border.all(color: const Color(0xFF2A2A4A)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'RECENT CALLS',
            style: TextStyle(
              color: Color(0xFF4A9EFF),
              fontSize: 10,
              letterSpacing: 2,
              fontFamily: 'Courier',
            ),
          ),
          const SizedBox(height: 8),
          if (_missedCallLog.isEmpty)
            const Text(
              'No recent calls',
              style: TextStyle(
                color: Color(0xFF404060),
                fontSize: 11,
                fontFamily: 'Courier',
              ),
            )
          else
            ..._missedCallLog.map(
              (log) => Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(
                  log,
                  style: const TextStyle(
                    color: Color(0xFFFF4444),
                    fontSize: 11,
                    fontFamily: 'Courier',
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildPhoneDisplay(Size size) {
    return Column(
      children: [
        // Phone screen
        Container(
          width: size.width * 0.55,
          height: size.width * 0.9,
          decoration: BoxDecoration(
            color: const Color(0xFF0D0D1A),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: const Color(0xFF2A2A4A), width: 2),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('📵', style: TextStyle(fontSize: 48)),
              const SizedBox(height: 16),
              Text(
                _statusText,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Color(0xFF8080A0),
                  fontSize: 11,
                  fontFamily: 'Courier',
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 20),
              // Marcus's contact
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFF2A2A4A)),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: const Color(0xFF2A1A3A),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Center(
                        child: Text('💙', style: TextStyle(fontSize: 16)),
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Marcus 💙',
                            style: TextStyle(
                              color: Color(0xFFE8E8F0),
                              fontSize: 12,
                              fontFamily: 'Courier',
                            ),
                          ),
                          Text(
                            'No answer',
                            style: TextStyle(
                              color: Color(0xFFFF4444),
                              fontSize: 10,
                              fontFamily: 'Courier',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text(
          _callsReceived < 3
              ? 'An unknown number keeps calling...'
              : 'The truth is at work. Get there.',
          style: TextStyle(
            color: _callsReceived < 3
                ? const Color(0xFF808090)
                : const Color(0xFFFFD700),
            fontSize: 12,
            fontFamily: 'Courier',
            fontStyle: FontStyle.italic,
          ),
        ),
      ],
    );
  }

  Widget _buildProgressIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        3,
        (i) => Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: i < _callsReceived
                ? const Color(0xFF4A9EFF)
                : const Color(0xFF2A2A4A),
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFF4A9EFF), width: 1),
          ),
        ),
      ),
    );
  }

  Widget _buildRingingOverlay() {
    return Container(
      color: Colors.black.withOpacity(0.85),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedBuilder(
              animation: _ringController,
              builder: (context, child) {
                return Transform.scale(
                  scale: 1.0 + _ringController.value * 0.15,
                  child: child,
                );
              },
              child: const Text('📲', style: TextStyle(fontSize: 72)),
            ),
            const SizedBox(height: 20),
            const Text(
              '(313) 555-0197',
              style: TextStyle(
                color: Color(0xFFFFFFFF),
                fontSize: 20,
                fontFamily: 'Courier',
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Unknown Number',
              style: TextStyle(
                color: Color(0xFF808090),
                fontSize: 14,
                fontFamily: 'Courier',
              ),
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildCallButton(
                  icon: '📵',
                  label: 'DECLINE',
                  color: const Color(0xFFFF4444),
                  onTap: _declineCall,
                ),
                const SizedBox(width: 60),
                _buildCallButton(
                  icon: '📞',
                  label: 'ANSWER',
                  color: const Color(0xFF44CC44),
                  onTap: _answerCall,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCallButton({
    required String icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(color: color.withOpacity(0.4), blurRadius: 16),
              ],
            ),
            child: Center(
              child: Text(icon, style: const TextStyle(fontSize: 28)),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 10,
              fontFamily: 'Courier',
              letterSpacing: 1,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDialogOverlay() {
    return DialogEngine(
      sequence: _currentDialog!,
      onDismiss: () {
        setState(() {
          _showDialog = false;
          _currentDialog = null;
        });
        if (_callsReceived < 3) {
          _scheduleNextCall();
        } else {
          _checkPuzzleComplete();
        }
      },
    );
  }
}
