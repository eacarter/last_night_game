import 'package:flutter/material.dart';

/// AdBannerWidget
///
/// In-world ad placement: styled as a "Metro City Transit Authority" banner
/// to seamlessly integrate into the game world. Replace the [_AdPlaceholder]
/// content with a real AdMob BannerAd widget when integrating:
///
/// 1. Add google_mobile_ads: ^4.0.0 to pubspec.yaml
/// 2. Initialize: await MobileAds.instance.initialize();
/// 3. Create a BannerAd with your AdUnitId and load it
/// 4. Replace _AdPlaceholder with AdWidget(ad: _bannerAd)
///
/// AdMob Unit IDs go here:
///   - Android: ca-app-pub-XXXXXXXXXXXXXXXX/XXXXXXXXXX
///   - iOS:     ca-app-pub-XXXXXXXXXXXXXXXX/XXXXXXXXXX
///
/// For taxi/billboard in-world ads: those are rendered directly in
/// WorldMapPainter as canvas draws. To connect real ads there, you would
/// use a Stack overlay with Positioned widgets at the billboard world
/// coordinates converted to screen coordinates.

class AdBannerWidget extends StatelessWidget {
  const AdBannerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 64,
      decoration: const BoxDecoration(
        color: Color(0xFF05050F),
        border: Border(
          top: BorderSide(color: Color(0xFF1A1A2E), width: 1),
        ),
      ),
      child: Row(
        children: [
          // Metro City Transit branding — in-world frame for the ad
          Container(
            width: 48,
            height: 64,
            color: const Color(0xFF0A0A1A),
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('🚇', style: TextStyle(fontSize: 18)),
                SizedBox(height: 2),
                Text(
                  'MTA',
                  style: TextStyle(
                    color: Color(0xFF4A9EFF),
                    fontSize: 8,
                    fontFamily: 'Courier',
                    letterSpacing: 1,
                  ),
                ),
              ],
            ),
          ),
          // Ad content area — swap this widget for AdWidget
          const Expanded(
            child: _AdPlaceholder(),
          ),
          // In-world right frame
          Container(
            width: 32,
            height: 64,
            color: const Color(0xFF0A0A1A),
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'AD',
                  style: TextStyle(
                    color: Color(0xFF2A2A4A),
                    fontSize: 9,
                    fontFamily: 'Courier',
                    letterSpacing: 1,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AdPlaceholder extends StatelessWidget {
  const _AdPlaceholder();

  @override
  Widget build(BuildContext context) {
    // ── REPLACE THIS WIDGET WITH YOUR AdMob BANNER ──────────────────────────
    // Example replacement:
    //   if (_bannerAd != null) return AdWidget(ad: _bannerAd!);
    // ─────────────────────────────────────────────────────────────────────────
    return Container(
      color: const Color(0xFF080818),
      child: const Center(
        child: Text(
          '[ METRO CITY AD SPACE — ADMOB BANNER ]\n320x50 or Adaptive Banner',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Color(0xFF303050),
            fontSize: 9,
            fontFamily: 'Courier',
            height: 1.4,
          ),
        ),
      ),
    );
  }
}

/// InWorldAdBillboardOverlay
///
/// Use this widget as a Positioned child over the WorldMapScreen Stack
/// to place a real ad at a billboard's screen position.
///
/// Calculate screen position from world position:
///   final screenX = worldBillboardX - cameraX;
///   final screenY = worldBillboardY - cameraY;
class InWorldAdBillboardOverlay extends StatelessWidget {
  final double screenX;
  final double screenY;

  const InWorldAdBillboardOverlay({
    super.key,
    required this.screenX,
    required this.screenY,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: screenX,
      top: screenY,
      child: Container(
        width: 120,
        height: 80,
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFFFFD700), width: 1),
          color: const Color(0xFF0D1020),
        ),
        child: const Center(
          // ── REPLACE WITH AdWidget ──
          child: Text(
            'BILLBOARD AD\n(AdMob)',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF303050),
              fontSize: 9,
              fontFamily: 'Courier',
            ),
          ),
        ),
      ),
    );
  }
}
