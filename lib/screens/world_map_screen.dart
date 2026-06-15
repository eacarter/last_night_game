import 'package:flutter/material.dart';
import 'dart:async';
import '../engine/game_state.dart';
import '../engine/dialog_engine.dart';
import '../game/world_map_painter.dart';
import '../models/world_location.dart';
import '../data/npc_dialogs.dart';
import '../widgets/hud_overlay.dart';
import '../widgets/location_popup.dart';
import '../widgets/ad_banner_widget.dart';

class WorldMapScreen extends StatefulWidget {
  const WorldMapScreen({super.key});

  @override
  State<WorldMapScreen> createState() => _WorldMapScreenState();
}

class _WorldMapScreenState extends State<WorldMapScreen>
    with TickerProviderStateMixin {
  // Player world position
  double _playerX = 580;
  double _playerY = 2000;

  // Camera offset
  double _camX = 0;
  double _camY = 0;

  // Animation tick for world ambiance
  late AnimationController _ambientCtrl;
  late AnimationController _playerCtrl;

  // Joystick / drag input
  Offset? _joystickOrigin;
  Offset? _joystickCurrent;
  static const double _moveSpeed = 3.0;
  Timer? _moveTimer;

  // Dialog
  bool _showDialog = false;
  DialogSequence? _activeDialog;
  VoidCallback? _onDialogDone;

  // Nearby location popup
  WorldLocation? _nearbyLocation;
  bool _showLocationPopup = false;

  late GameState _gameState;

  @override
  void initState() {
    super.initState();
    _ambientCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();

    _playerCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    )..repeat(reverse: true);

    _startMovementLoop();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _gameState = GameStateProvider.of(context);
    _updateCamera(MediaQuery.of(context).size);
  }

  void _startMovementLoop() {
    _moveTimer = Timer.periodic(const Duration(milliseconds: 16), (_) {
      if (_joystickOrigin != null && _joystickCurrent != null) {
        final dx = _joystickCurrent!.dx - _joystickOrigin!.dx;
        final dy = _joystickCurrent!.dy - _joystickOrigin!.dy;
        final dist = (dx * dx + dy * dy);
        if (dist > 100) {
          final norm = dist > 0 ? dist.clamp(100.0, 4000.0) : 1.0;
          final speed = _moveSpeed * (norm / 4000.0).clamp(0.5, 1.0) * 5;
          setState(() {
            _playerX = (_playerX + dx / norm.clamp(50.0, 100.0) * speed * 60)
                .clamp(50.0, 2980.0);
            _playerY = (_playerY + dy / norm.clamp(50.0, 100.0) * speed * 60)
                .clamp(50.0, 2980.0);
          });
          final size = MediaQuery.of(context).size;
          _updateCamera(size);
          _checkProximity();
        }
      }
    });
  }

  void _updateCamera(Size size) {
    final targetCamX = (_playerX - size.width / 2).clamp(0.0, 2600.0);
    final targetCamY = (_playerY - size.height / 2).clamp(0.0, 2600.0);
    _camX += (targetCamX - _camX) * 0.12;
    _camY += (targetCamY - _camY) * 0.12;
  }

  void _checkProximity() {
    WorldLocation? closest;
    double closestDist = 80;

    for (final loc in worldLocations) {
      final dx = loc.mapX - _playerX;
      final dy = loc.mapY - _playerY;
      final dist = (dx * dx + dy * dy);
      if (dist < closestDist * closestDist) {
        closestDist = dist;
        closest = loc;
      }
    }

    if (closest != _nearbyLocation) {
      setState(() {
        _nearbyLocation = closest;
        _showLocationPopup = closest != null;
      });
    }
  }

  void _interactWithNearby() {
    if (_nearbyLocation == null || _showDialog) return;
    _triggerLocationInteraction(_nearbyLocation!);
  }

  void _triggerLocationInteraction(WorldLocation loc) {
    if (!loc.isAccessible(_gameState.flags)) {
      _showSystemMessage('This area is not yet accessible.');
      return;
    }

    DialogSequence? dialog;
    VoidCallback? onDone;

    switch (loc.id) {
      case 'tyrone':
        if (!_gameState.hasFlag(PlayerFlag.heardFromTyrone)) {
          dialog = NpcDialogs.tyroneInitial();
          onDone = () {
            _gameState.setFlag(PlayerFlag.heardFromTyrone);
            _gameState.addClue(Clue(
              id: 'tyrone_clue',
              title: "Tyrone's Account",
              description:
                  "Started at Darius's. Marcus talked about going to the Rennz Hotel suite. Tyrone went home at midnight.",
            ));
          };
        } else {
          _showSystemMessage("Tyrone: 'Just answer your phone, Maya.'");
        }
        break;

      case 'jasmine':
        if (!_gameState.hasFlag(PlayerFlag.heardFromJasmine)) {
          if (!_gameState.hasFlag(PlayerFlag.heardFromTyrone)) {
            _showSystemMessage("Talk to Tyrone first — he mentioned Jasmine.");
            return;
          }
          dialog = NpcDialogs.jasmineInitial();
          onDone = () {
            _gameState.setFlag(PlayerFlag.heardFromJasmine);
            _gameState.addClue(Clue(
              id: 'jasmine_clue',
              title: "Jasmine's Account",
              description:
                  "Saw Marcus outside the Rennz at 1AM. He said 'Tell Maya I love her.' Drove south on Grand Blvd.",
            ));
          };
        } else {
          _showSystemMessage("Jasmine: 'Baby, I told you everything I know.'");
        }
        break;

      case 'darius':
        if (!_gameState.hasFlag(PlayerFlag.heardFromDarius)) {
          if (!_gameState.hasFlag(PlayerFlag.heardFromJasmine)) {
            _showSystemMessage("Talk to Jasmine first — she mentioned Darius.");
            return;
          }
          dialog = NpcDialogs.dariusInitial();
          onDone = () {
            _gameState.setFlag(PlayerFlag.heardFromDarius);
            _gameState.addClue(Clue(
              id: 'darius_clue',
              title: "Darius's Account",
              description:
                  "Marcus got a mysterious call at 11PM. Said 'Don't involve her.' Left south in Maya's car. Phone went to voicemail.",
            ));
          };
        } else {
          _showSystemMessage("Darius: 'Go to work, Maya. Something ain't right.'");
        }
        break;

      case 'rennz_hotel':
        dialog = NpcDialogs.rennzHotelClerk();
        onDone = () {
          _gameState.addClue(Clue(
            id: 'rennz_clue',
            title: "Hotel Clerk's Account",
            description:
                "A man matching Marcus's description left the Rennz around 1AM in a hurry. Drove south toward the overpass.",
          ));
        };
        break;

      case 'cityline_office':
        if (!_gameState.canEnterWorkplace) {
          _showSystemMessage(
              "You can't face your boss until you've talked to everyone who saw Marcus.");
          return;
        }
        dialog = NpcDialogs.bossReveal();
        onDone = () {
          _gameState.setFlag(PlayerFlag.bossConversationDone);
        };
        break;

      case 'coroner':
        if (!_gameState.canReachCoroner) {
          _showSystemMessage(
              "You're not ready. Find out everything first.");
          return;
        }
        dialog = NpcDialogs.coronerScene();
        onDone = () {
          _gameState.advanceAct(GameAct.epilogue);
          Navigator.of(context).pushReplacementNamed('/epilogue');
        };
        break;

      default:
        _showSystemMessage('${loc.name}\n${loc.description}');
        return;
    }

    if (dialog != null) {
      setState(() {
        _activeDialog = dialog;
        _showDialog = true;
        _onDialogDone = onDone;
        _showLocationPopup = false;
      });
    }
  }

  void _showSystemMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: const TextStyle(
            fontFamily: 'Courier',
            color: Color(0xFFE8E8F0),
            fontSize: 12,
          ),
        ),
        backgroundColor: const Color(0xFF0D0D1A),
        shape: RoundedRectangleBorder(
          side: const BorderSide(color: Color(0xFF4A9EFF)),
          borderRadius: BorderRadius.circular(8),
        ),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  void dispose() {
    _ambientCtrl.dispose();
    _playerCtrl.dispose();
    _moveTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // World map
          AnimatedBuilder(
            animation: _ambientCtrl,
            builder: (context, _) {
              return GestureDetector(
                onPanStart: (d) =>
                    setState(() => _joystickOrigin = d.globalPosition),
                onPanUpdate: (d) =>
                    setState(() => _joystickCurrent = d.globalPosition),
                onPanEnd: (_) => setState(() {
                  _joystickOrigin = null;
                  _joystickCurrent = null;
                }),
                child: CustomPaint(
                  size: size,
                  painter: WorldMapPainter(
                    playerX: _playerX - _camX,
                    playerY: _playerY - _camY,
                    cameraX: _camX,
                    cameraY: _camY,
                    locations: worldLocations,
                    animTick: _ambientCtrl.value * 2 * 3.14159,
                  ),
                ),
              );
            },
          ),

          // Location icons on map (tappable)
          ..._buildLocationMarkers(size),

          // HUD overlay (top)
          HudOverlay(gameState: _gameState),

          // Location popup (bottom left)
          if (_showLocationPopup && _nearbyLocation != null)
            Positioned(
              left: 16,
              bottom: 120,
              child: LocationPopup(
                location: _nearbyLocation!,
                onInteract: _interactWithNearby,
                accessible: _nearbyLocation!.isAccessible(_gameState.flags),
              ),
            ),

          // Joystick visual hint
          if (_joystickOrigin != null)
            _buildJoystickVisual(),

          // Ad banner (seamlessly in world UI frame)
          const Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: AdBannerWidget(),
          ),

          // Dialog overlay
          if (_showDialog && _activeDialog != null)
            DialogEngine(
              sequence: _activeDialog!,
              onDismiss: () {
                _onDialogDone?.call();
                setState(() {
                  _showDialog = false;
                  _activeDialog = null;
                  _onDialogDone = null;
                });
              },
            ),
        ],
      ),
    );
  }

  List<Widget> _buildLocationMarkers(Size size) {
    return worldLocations.map((loc) {
      final screenX = loc.mapX - _camX;
      final screenY = loc.mapY - _camY;

      if (screenX < -40 ||
          screenX > size.width + 40 ||
          screenY < -40 ||
          screenY > size.height + 40) {
        return const SizedBox.shrink();
      }

      final accessible = loc.isAccessible(_gameState.flags);
      final visited = _gameState.flags.contains(PlayerFlag.heardFromTyrone) &&
          loc.id == 'tyrone';

      return Positioned(
        left: screenX - 16,
        top: screenY - 40,
        child: GestureDetector(
          onTap: () => _triggerLocationInteraction(loc),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: accessible
                      ? loc.color.withOpacity(0.15)
                      : const Color(0xFF1A1A1A),
                  border: Border.all(
                    color: accessible ? loc.color : const Color(0xFF404040),
                    width: 1,
                  ),
                  borderRadius: BorderRadius.circular(4),
                  boxShadow: accessible
                      ? [
                          BoxShadow(
                            color: loc.color.withOpacity(0.3),
                            blurRadius: 8,
                          )
                        ]
                      : null,
                ),
                child: Text(
                  loc.icon,
                  style: TextStyle(
                    fontSize: 16,
                    color: accessible ? null : Colors.grey,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }).toList();
  }

  Widget _buildJoystickVisual() {
    if (_joystickOrigin == null) return const SizedBox.shrink();
    return Positioned(
      left: _joystickOrigin!.dx - 32,
      top: _joystickOrigin!.dy - 32,
      child: Container(
        width: 64,
        height: 64,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: const Color(0xFF4A9EFF).withOpacity(0.4),
            width: 2,
          ),
        ),
        child: Center(
          child: Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF4A9EFF).withOpacity(0.3),
            ),
          ),
        ),
      ),
    );
  }
}
