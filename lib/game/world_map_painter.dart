import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../models/world_location.dart';

class WorldMapPainter extends CustomPainter {
  final double playerX;
  final double playerY;
  final double cameraX;
  final double cameraY;
  final List<WorldLocation> locations;
  final double animTick;

  static const double tileSize = 48.0;
  static const double mapWidth = 3000;
  static const double mapHeight = 3000;

  WorldMapPainter({
    required this.playerX,
    required this.playerY,
    required this.cameraX,
    required this.cameraY,
    required this.locations,
    required this.animTick,
  });

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.translate(-cameraX, -cameraY);

    _drawSky(canvas, size);
    _drawRoadGrid(canvas, size);
    _drawCityBlocks(canvas);
    _drawLandmarks(canvas);
    _drawStreetDetails(canvas);
    _drawAdBillboards(canvas);
    _drawAdTaxi(canvas);
    _drawPlayer(canvas);

    canvas.restore();
  }

  void _drawSky(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0xFF0A0A1F);
    canvas.drawRect(
      Rect.fromLTWH(cameraX, cameraY, mapWidth + 400, mapHeight + 400),
      paint,
    );
  }

  void _drawRoadGrid(Canvas canvas, Size size) {
    final roadPaint = Paint()..color = const Color(0xFF1C1C2E);
    final linePaint = Paint()
      ..color = const Color(0xFF2A2A3E)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;
    final centerLinePaint = Paint()
      ..color = const Color(0xFFFFD700).withOpacity(0.3)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    // Main avenues (vertical)
    for (int i = 0; i < 8; i++) {
      final x = 100.0 + i * 380.0;
      canvas.drawRect(Rect.fromLTWH(x, 0, 60, mapHeight), roadPaint);
      canvas.drawLine(Offset(x + 30, 0), Offset(x + 30, mapHeight), centerLinePaint);
    }

    // Main streets (horizontal)
    for (int i = 0; i < 8; i++) {
      final y = 100.0 + i * 380.0;
      canvas.drawRect(Rect.fromLTWH(0, y, mapWidth, 60), roadPaint);
      canvas.drawLine(Offset(0, y + 30), Offset(mapWidth, y + 30), centerLinePaint);
    }

    // Sidewalk edges
    final sidewalkPaint = Paint()..color = const Color(0xFF252535);
    for (int i = 0; i < 8; i++) {
      final x = 100.0 + i * 380.0;
      canvas.drawRect(Rect.fromLTWH(x - 8, 0, 8, mapHeight), sidewalkPaint);
      canvas.drawRect(Rect.fromLTWH(x + 60, 0, 8, mapHeight), sidewalkPaint);
    }
    for (int i = 0; i < 8; i++) {
      final y = 100.0 + i * 380.0;
      canvas.drawRect(Rect.fromLTWH(0, y - 8, mapWidth, 8), sidewalkPaint);
      canvas.drawRect(Rect.fromLTWH(0, y + 60, mapWidth, 8), sidewalkPaint);
    }
  }

  void _drawCityBlocks(Canvas canvas) {
    final rng = math.Random(42);
    final buildingColors = [
      const Color(0xFF1E2A3A),
      const Color(0xFF1A2230),
      const Color(0xFF222838),
      const Color(0xFF1C2838),
      const Color(0xFF18243A),
    ];
    final windowGlow = [
      const Color(0xFFFFEA80).withOpacity(0.6),
      const Color(0xFFB0D4FF).withOpacity(0.5),
      const Color(0xFFFF9050).withOpacity(0.4),
    ];

    for (int bx = 0; bx < 7; bx++) {
      for (int by = 0; by < 7; by++) {
        final blockX = 168.0 + bx * 380.0;
        final blockY = 168.0 + by * 380.0;
        final blockW = 312.0;
        final blockH = 312.0;

        // Multiple buildings per block
        int numBuildings = 2 + rng.nextInt(3);
        double bldX = blockX + 4;
        for (int b = 0; b < numBuildings; b++) {
          final bldW = (blockW - 8) / numBuildings - 4;
          final bldH = 60.0 + rng.nextDouble() * 200;
          final bldY = blockY + blockH - bldH;

          final bColor = buildingColors[rng.nextInt(buildingColors.length)];
          final bPaint = Paint()..color = bColor;
          final rect = Rect.fromLTWH(bldX, bldY, bldW, bldH);
          canvas.drawRect(rect, bPaint);

          // Outline
          canvas.drawRect(
            rect,
            Paint()
              ..color = const Color(0xFF3A4060)
              ..style = PaintingStyle.stroke
              ..strokeWidth = 1,
          );

          // Windows
          if (bldH > 60) {
            final wColor = windowGlow[rng.nextInt(windowGlow.length)];
            final wPaint = Paint()..color = wColor;
            for (double wy = bldY + 10; wy < bldY + bldH - 10; wy += 18) {
              for (double wx = bldX + 6; wx < bldX + bldW - 6; wx += 14) {
                if (rng.nextDouble() > 0.35) {
                  canvas.drawRect(
                    Rect.fromLTWH(wx, wy, 8, 10),
                    wPaint,
                  );
                }
              }
            }
          }

          // Rooftop details
          final rooftopPaint = Paint()..color = const Color(0xFF2A3050);
          canvas.drawRect(
            Rect.fromLTWH(bldX + bldW * 0.1, bldY - 8, bldW * 0.8, 8),
            rooftopPaint,
          );

          bldX += bldW + 4;
        }
      }
    }
  }

  void _drawLandmarks(Canvas canvas) {
    // Landmark 1: "Empyr Tower" (Empire State spoof) - top center
    _drawEmpyrTower(canvas, 800, 200);

    // Landmark 2: "Bellfort Arena" (sports venue) - left side
    _drawBellfortArena(canvas, 200, 900);

    // Landmark 3: "RiverWalk Plaza" (riverwalk/waterfront) - bottom
    _drawRiverWalkPlaza(canvas, 1200, 2400);

    // Landmark 4: "Metro Station - Grand Blvd" - center
    _drawMetroStation(canvas, 1100, 1100);

    // Landmark 5: "Cadillac Square" (Hart Plaza spoof) - center east
    _drawCadillacSquare(canvas, 1800, 1600);

    // Landmark 6: "The Rennz Hotel" (Ritz spoof) - upscale district
    _drawRennzHotel(canvas, 2200, 500);

    // Landmark 7: "24/7 Diner" - lower area
    _drawDiner(canvas, 600, 1800);

    // Landmark 8: "Eastside Barbershop" - Marcus's last known spot
    _drawBarbershop(canvas, 2400, 1900);

    // Landmark 9: "Cityline Office Complex" - workplace
    _drawOfficeComplex(canvas, 1500, 700);

    // Landmark 10: "Metro City Coroner" - far bottom
    _drawCoronerOffice(canvas, 900, 2600);
  }

  void _drawEmpyrTower(Canvas canvas, double x, double y) {
    final p = Paint()..color = const Color(0xFF2A4060);
    canvas.drawRect(Rect.fromLTWH(x + 30, y + 100, 60, 200), p);
    canvas.drawRect(Rect.fromLTWH(x + 40, y + 60, 40, 50), p..color = const Color(0xFF334466));
    canvas.drawRect(Rect.fromLTWH(x + 48, y + 20, 24, 50), p..color = const Color(0xFF3A5070));
    canvas.drawRect(Rect.fromLTWH(x + 56, y, 8, 28), p..color = const Color(0xFF4A6090));

    // Antenna glow
    final glowPaint = Paint()
      ..color = const Color(0xFFFF4444).withOpacity(0.6 + 0.4 * math.sin(animTick * 2));
    canvas.drawCircle(Offset(x + 60, y), 4, glowPaint);

    // Label
    _drawLabel(canvas, x + 60, y + 320, '🏙 EMPYR TOWER', const Color(0xFF80B0FF));
  }

  void _drawBellfortArena(Canvas canvas, double x, double y) {
    final p = Paint()..color = const Color(0xFF1A3A2A);
    // Oval arena
    canvas.drawOval(Rect.fromLTWH(x, y, 200, 120), p);
    canvas.drawOval(
      Rect.fromLTWH(x + 20, y + 20, 160, 80),
      Paint()..color = const Color(0xFF0D2A1A),
    );
    // Lights
    for (int i = 0; i < 8; i++) {
      final angle = i * math.pi / 4;
      final lx = x + 100 + 90 * math.cos(angle);
      final ly = y + 60 + 50 * math.sin(angle);
      canvas.drawCircle(
        Offset(lx, ly),
        4,
        Paint()..color = const Color(0xFFFFEA80).withOpacity(0.8),
      );
    }
    _drawLabel(canvas, x + 100, y + 140, '🏟 BELLFORT ARENA', const Color(0xFF60D0A0));
  }

  void _drawRiverWalkPlaza(Canvas canvas, double x, double y) {
    final waterPaint = Paint()..color = const Color(0xFF0A1A3A);
    canvas.drawRect(Rect.fromLTWH(x - 100, y + 60, 400, 80), waterPaint);

    // Water shimmer
    for (int i = 0; i < 8; i++) {
      final wx = x - 80 + i * 48.0;
      final wy = y + 80 + 10 * math.sin(animTick + i);
      canvas.drawLine(
        Offset(wx, wy),
        Offset(wx + 20, wy),
        Paint()
          ..color = const Color(0xFF4080FF).withOpacity(0.4)
          ..strokeWidth = 2,
      );
    }
    // Promenade
    canvas.drawRect(
      Rect.fromLTWH(x - 100, y + 40, 400, 20),
      Paint()..color = const Color(0xFF2A2A40),
    );
    _drawLabel(canvas, x + 100, y + 160, '🌊 RIVERWALK PLAZA', const Color(0xFF60A8FF));
  }

  void _drawMetroStation(Canvas canvas, double x, double y) {
    final p = Paint()..color = const Color(0xFF3A1A2A);
    canvas.drawRect(Rect.fromLTWH(x, y, 120, 80), p);
    canvas.drawRect(
      Rect.fromLTWH(x, y, 120, 80),
      Paint()
        ..color = const Color(0xFFFF4080)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
    // M logo
    final textSpan = TextSpan(
      text: 'M',
      style: TextStyle(
        color: const Color(0xFFFF4080),
        fontSize: 36,
        fontWeight: FontWeight.bold,
        shadows: [
          Shadow(
            color: const Color(0xFFFF4080).withOpacity(0.6),
            blurRadius: 8,
          ),
        ],
      ),
    );
    final tp = TextPainter(text: textSpan, textDirection: TextDirection.ltr);
    tp.layout();
    tp.paint(canvas, Offset(x + 42, y + 18));

    _drawLabel(canvas, x + 60, y + 100, '🚇 GRAND BLVD METRO', const Color(0xFFFF6090));
  }

  void _drawCadillacSquare(Canvas canvas, double x, double y) {
    // Plaza with fountain
    final p = Paint()..color = const Color(0xFF1E1E2A);
    canvas.drawRect(Rect.fromLTWH(x, y, 160, 160), p);
    canvas.drawCircle(
      Offset(x + 80, y + 80),
      50,
      Paint()..color = const Color(0xFF0A1A3A),
    );
    // Fountain jets
    for (int i = 0; i < 6; i++) {
      final angle = i * math.pi / 3 + animTick;
      final fx = x + 80 + 30 * math.cos(angle);
      final fy = y + 80 + 30 * math.sin(angle);
      canvas.drawLine(
        Offset(x + 80, y + 80),
        Offset(fx, fy),
        Paint()
          ..color = const Color(0xFF4080FF).withOpacity(0.5)
          ..strokeWidth = 2,
      );
    }
    _drawLabel(canvas, x + 80, y + 175, '⛲ CADILLAC SQUARE', const Color(0xFF80CFFF));
  }

  void _drawRennzHotel(Canvas canvas, double x, double y) {
    final p = Paint()..color = const Color(0xFF2A1A10);
    canvas.drawRect(Rect.fromLTWH(x, y + 40, 120, 180), p);
    // Canopy
    canvas.drawRect(
      Rect.fromLTWH(x - 10, y + 100, 140, 16),
      Paint()..color = const Color(0xFF3A2010),
    );
    // Gold trim
    canvas.drawRect(
      Rect.fromLTWH(x, y + 40, 120, 180),
      Paint()
        ..color = const Color(0xFFD4A017)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );
    // Windows with warm glow
    for (int wy = 0; wy < 4; wy++) {
      for (int wx = 0; wx < 3; wx++) {
        canvas.drawRect(
          Rect.fromLTWH(x + 10 + wx * 38, y + 55 + wy * 38, 22, 26),
          Paint()..color = const Color(0xFFFFEA80).withOpacity(0.5),
        );
      }
    }
    _drawLabel(canvas, x + 60, y + 240, '✨ THE RENNZ HOTEL', const Color(0xFFD4A017));
  }

  void _drawDiner(Canvas canvas, double x, double y) {
    final p = Paint()..color = const Color(0xFF2A1A00);
    canvas.drawRect(Rect.fromLTWH(x, y, 100, 70), p);
    // Neon sign glow
    final neonGlow = const Color(0xFFFF6020).withOpacity(0.7 + 0.3 * math.sin(animTick * 3));
    canvas.drawRect(
      Rect.fromLTWH(x + 10, y + 8, 80, 20),
      Paint()..color = neonGlow,
    );
    _drawLabel(canvas, x + 50, y + 85, '🍳 24/7 DINER', const Color(0xFFFF8040));
  }

  void _drawBarbershop(Canvas canvas, double x, double y) {
    final p = Paint()..color = const Color(0xFF1A0A20);
    canvas.drawRect(Rect.fromLTWH(x, y, 90, 80), p);
    // Barber pole
    for (int i = 0; i < 6; i++) {
      final c = i % 2 == 0 ? const Color(0xFFFF2020) : const Color(0xFF2020FF);
      canvas.drawRect(
        Rect.fromLTWH(x + 78, y + 5 + i * 12.0, 10, 12),
        Paint()..color = c,
      );
    }
    _drawLabel(canvas, x + 45, y + 98, '✂ EASTSIDE CUTS', const Color(0xFFD080FF));
  }

  void _drawOfficeComplex(Canvas canvas, double x, double y) {
    // Glass tower office building
    final p = Paint()..color = const Color(0xFF0D2040);
    canvas.drawRect(Rect.fromLTWH(x, y, 180, 300), p);
    // Glass panels
    for (int wy = 0; wy < 10; wy++) {
      for (int wx = 0; wx < 4; wx++) {
        canvas.drawRect(
          Rect.fromLTWH(x + 8 + wx * 42.0, y + 20 + wy * 26.0, 34, 20),
          Paint()
            ..color = const Color(0xFF1A4080).withOpacity(0.6 + 0.2 * math.sin(animTick + wx + wy)),
        );
      }
    }
    canvas.drawRect(
      Rect.fromLTWH(x, y, 180, 300),
      Paint()
        ..color = const Color(0xFF2060A0)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );
    _drawLabel(canvas, x + 90, y + 316, '🏢 CITYLINE OFFICES', const Color(0xFF60A8FF));
  }

  void _drawCoronerOffice(Canvas canvas, double x, double y) {
    final p = Paint()..color = const Color(0xFF0A0A0F);
    canvas.drawRect(Rect.fromLTWH(x, y, 140, 100), p);
    canvas.drawRect(
      Rect.fromLTWH(x, y, 140, 100),
      Paint()
        ..color = const Color(0xFF404040)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
    // Dim lights
    canvas.drawRect(
      Rect.fromLTWH(x + 20, y + 20, 30, 20),
      Paint()..color = const Color(0xFF606060).withOpacity(0.5),
    );
    canvas.drawRect(
      Rect.fromLTWH(x + 90, y + 20, 30, 20),
      Paint()..color = const Color(0xFF606060).withOpacity(0.5),
    );
    _drawLabel(canvas, x + 70, y + 120, '🏛 METRO CORONER', const Color(0xFF808080));
  }

  void _drawStreetDetails(Canvas canvas) {
    // Street lamps
    final lampGlow = Paint()..color = const Color(0xFFFFEA80).withOpacity(0.3);
    final lampPost = Paint()..color = const Color(0xFF404050);

    for (int i = 0; i < 7; i++) {
      for (int j = 0; j < 7; j++) {
        final lx = 168.0 + i * 380.0 - 20;
        final ly = 168.0 + j * 380.0 - 20;
        canvas.drawLine(Offset(lx, ly), Offset(lx, ly - 30), lampPost);
        canvas.drawCircle(Offset(lx, ly - 30), 12, lampGlow);
      }
    }

    // Crosswalk stripes
    for (int i = 0; i < 7; i++) {
      final roadX = 100.0 + i * 380.0;
      for (int j = 0; j < 7; j++) {
        final crossY = 100.0 + j * 380.0;
        for (int s = 0; s < 4; s++) {
          canvas.drawRect(
            Rect.fromLTWH(roadX + 5 + s * 14, crossY - 18, 10, 18),
            Paint()..color = const Color(0xFFFFFFFF).withOpacity(0.15),
          );
        }
      }
    }
  }

  void _drawAdBillboards(Canvas canvas) {
    // Billboard 1 — near Empyr Tower
    _drawBillboard(canvas, 700, 140, 'METRO ADS — YOUR BANNER HERE', 0);
    // Billboard 2 — downtown
    _drawBillboard(canvas, 1600, 1050, 'ADVERTISE IN METRO CITY', 1);
    // Billboard 3 — commercial district
    _drawBillboard(canvas, 2100, 1400, 'PREMIUM AD SPACE', 2);
  }

  void _drawBillboard(Canvas canvas, double x, double y, String text, int adSlot) {
    // Post
    canvas.drawRect(
      Rect.fromLTWH(x + 55, y + 80, 10, 50),
      Paint()..color = const Color(0xFF404050),
    );
    // Board
    final boardRect = Rect.fromLTWH(x, y, 120, 80);
    canvas.drawRect(boardRect, Paint()..color = const Color(0xFF1A1A2E));
    canvas.drawRect(
      boardRect,
      Paint()
        ..color = const Color(0xFFFFD700)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
    // Ad content area — AdMob banner placeholder
    canvas.drawRect(
      Rect.fromLTWH(x + 4, y + 4, 112, 72),
      Paint()..color = const Color(0xFF0D1020),
    );

    // Slot indicator text (in real app, AdMob widget overlays here)
    final textSpan = TextSpan(
      text: '📢 AD SPACE\n#${adSlot + 1}',
      style: const TextStyle(
        color: Color(0xFFFFD700),
        fontSize: 10,
        fontFamily: 'Courier',
        height: 1.4,
      ),
    );
    final tp = TextPainter(
      text: textSpan,
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.center,
    );
    tp.layout(maxWidth: 110);
    tp.paint(canvas, Offset(x + (120 - tp.width) / 2, y + (80 - tp.height) / 2));
  }

  void _drawAdTaxi(Canvas canvas) {
    // Parked taxi with ad on roof — near 24/7 diner
    _drawTaxiCab(canvas, 700, 1760);
    // Second taxi — downtown
    _drawTaxiCab(canvas, 1750, 1050);
  }

  void _drawTaxiCab(Canvas canvas, double x, double y) {
    // Car body
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(x, y, 70, 32),
        const Radius.circular(4),
      ),
      Paint()..color = const Color(0xFFD4A000),
    );
    // Roof cab
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(x + 10, y - 16, 45, 18),
        const Radius.circular(3),
      ),
      Paint()..color = const Color(0xFFB89000),
    );
    // Ad sign on roof
    final adRect = Rect.fromLTWH(x + 14, y - 30, 38, 16);
    canvas.drawRect(adRect, Paint()..color = const Color(0xFF0D1020));
    canvas.drawRect(
      adRect,
      Paint()
        ..color = const Color(0xFFFFD700)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );
    final ts = TextSpan(
      text: 'AD',
      style: const TextStyle(
        color: Color(0xFFFFD700),
        fontSize: 9,
        fontFamily: 'Courier',
        fontWeight: FontWeight.bold,
      ),
    );
    final tp = TextPainter(text: ts, textDirection: TextDirection.ltr);
    tp.layout();
    tp.paint(canvas, Offset(x + 14 + (38 - tp.width) / 2, y - 27));

    // Wheels
    canvas.drawCircle(
      Offset(x + 14, y + 32),
      7,
      Paint()..color = const Color(0xFF202020),
    );
    canvas.drawCircle(
      Offset(x + 56, y + 32),
      7,
      Paint()..color = const Color(0xFF202020),
    );
    // Taxi stripe
    canvas.drawRect(
      Rect.fromLTWH(x + 4, y + 10, 62, 6),
      Paint()..color = const Color(0xFF000000).withOpacity(0.3),
    );
  }

  void _drawPlayer(Canvas canvas) {
    // Player character (Maya)
    final bodyPaint = Paint()..color = const Color(0xFFE060A0);
    final shadowPaint = Paint()..color = Colors.black.withOpacity(0.3);

    // Shadow
    canvas.drawOval(
      Rect.fromLTWH(playerX - 12, playerY + 14, 24, 8),
      shadowPaint,
    );

    // Body
    canvas.drawRect(
      Rect.fromLTWH(playerX - 8, playerY, 16, 18),
      bodyPaint,
    );

    // Head
    canvas.drawCircle(
      Offset(playerX, playerY - 6),
      10,
      Paint()..color = const Color(0xFFC87840),
    );

    // Highlight
    canvas.drawCircle(
      Offset(playerX, playerY - 10),
      3,
      Paint()..color = Colors.white.withOpacity(0.3),
    );

    // Name tag
    final textSpan = TextSpan(
      text: 'MAYA',
      style: const TextStyle(
        color: Color(0xFFFFFFFF),
        fontSize: 9,
        fontFamily: 'Courier',
        fontWeight: FontWeight.bold,
      ),
    );
    final tp = TextPainter(text: textSpan, textDirection: TextDirection.ltr);
    tp.layout();
    tp.paint(canvas, Offset(playerX - tp.width / 2, playerY - 26));
  }

  void _drawLabel(Canvas canvas, double x, double y, String text, Color color) {
    final textSpan = TextSpan(
      text: text,
      style: TextStyle(
        color: color,
        fontSize: 9,
        fontFamily: 'Courier',
        fontWeight: FontWeight.bold,
        shadows: [
          Shadow(color: color.withOpacity(0.6), blurRadius: 6),
        ],
      ),
    );
    final tp = TextPainter(
      text: textSpan,
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.center,
    );
    tp.layout();
    tp.paint(canvas, Offset(x - tp.width / 2, y));
  }

  @override
  bool shouldRepaint(WorldMapPainter oldDelegate) {
    return oldDelegate.playerX != playerX ||
        oldDelegate.playerY != playerY ||
        oldDelegate.cameraX != cameraX ||
        oldDelegate.cameraY != cameraY ||
        oldDelegate.animTick != animTick;
  }
}
