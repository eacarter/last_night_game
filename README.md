# 🌃 LAST NIGHT — A Metro City Story
### A JRPG-Style Narrative Mystery Game Built in Flutter

---

## Synopsis

*A woman wakes up the morning after lending her boyfriend her car for a night out with friends. He never came home. As she walks Metro City searching for answers, mutual friends each reveal fragments of his last night — and all day, anonymous calls keep coming in that she dismisses as bill collectors. When she finally reaches work, her boss delivers news that shatters everything — and the calls were never from bill collectors at all.*

---

## Game Structure

| Act | Location | Objective |
|-----|----------|-----------|
| **Prologue** | Title Screen / Cutscene | Opening cinematic — Maya wakes up |
| **Act I** | Maya's Apartment | Realize Marcus is missing |
| **Act II** | Metro City World Map | Find Tyrone → Jasmine → Darius |
| **Act III** | Phone Call Puzzle | 3 unknown calls — ignore or answer? |
| **Act IV** | Cityline Offices | Boss reveals the truth |
| **Act V** | Metro City Coroner | Final identification, ring found |
| **Epilogue** | Black screen | Typewriter-style ending narrative |

---

## Metro City Landmarks (Spoofed)

| In-Game Name | Real-World Inspiration |
|---|---|
| **Empyr Tower** | Empire State Building (NYC) |
| **Bellfort Arena** | Ford Field / Little Caesars Arena (Detroit) |
| **RiverWalk Plaza** | Detroit RiverWalk / Chicago Riverwalk |
| **Grand Blvd Metro Station** | Grand Circus Park / NYC Penn Station |
| **Cadillac Square** | Cadillac Square / Hart Plaza (Detroit) |
| **The Rennz Hotel** | The Ritz-Carlton |
| **24/7 Diner** | Any late-night Detroit diner |
| **Eastside Cuts** | Eastside Detroit barbershop culture |
| **Cityline Offices** | Renaissance Center (Detroit) |
| **Metro City Coroner** | Wayne County Medical Examiner |

---

## Architecture

```
lib/
├── main.dart                    # App entry point + routing
├── engine/
│   ├── game_state.dart          # Global state (acts, flags, clues)
│   └── dialog_engine.dart       # JRPG typewriter dialog + choice boxes
├── game/
│   ├── world_map_painter.dart   # CustomPainter — entire city drawn in code
│   └── phone_call_puzzle.dart   # Act III mini-game
├── screens/
│   ├── title_screen.dart        # Animated title + rain + opening cutscene
│   ├── world_map_screen.dart    # Main exploration hub (drag-to-move)
│   └── epilogue_screen.dart     # Typewriter finale
├── models/
│   └── world_location.dart      # WorldLocation model + all location data
├── data/
│   └── npc_dialogs.dart         # All story dialog sequences
└── widgets/
    ├── hud_overlay.dart          # Act badge + objective + progress bar
    ├── location_popup.dart       # Proximity interaction popup
    └── ad_banner_widget.dart     # AdMob integration point (bottom bar)
```

---

## AdMob Integration Guide

### Current State
Ads are **architecturally integrated** but use placeholder rendering:
- **Bottom banner bar** — Styled as "Metro City Transit Authority" ticker
- **Billboard ads** — 3 painted billboards in WorldMapPainter at world positions
- **Taxi cab signs** — 2 taxi cabs with roof ad panels in the world map

### To Activate Real AdMob

**1. Add dependency to `pubspec.yaml`:**
```yaml
dependencies:
  google_mobile_ads: ^4.0.0
```

**2. Initialize in `main.dart`:**
```dart
import 'package:google_mobile_ads/google_mobile_ads.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await MobileAds.instance.initialize();
  runApp(const LastNightApp());
}
```

**3. Replace `_AdPlaceholder` in `ad_banner_widget.dart`:**
```dart
// In _AdPlaceholder build():
return AdWidget(ad: _bannerAd);  // Your loaded BannerAd
```

**4. Billboard world-to-screen overlay** (in `world_map_screen.dart`):
```dart
// Add to Stack in build():
InWorldAdBillboardOverlay(
  screenX: 700 - _camX,  // billboard world pos - camera
  screenY: 140 - _camY,
)
```

**5. Ad Unit IDs** (replace test IDs before release):
```dart
// Android: ca-app-pub-3940256099942544/6300978111 (test)
// iOS:     ca-app-pub-3940256099942544/2934735716 (test)
```

---

## Game Controls

| Input | Action |
|---|---|
| **Drag anywhere on map** | Move Maya through Metro City |
| **Tap location icon (🏪)** | Interact with location (if accessible) |
| **Tap dialog box** | Advance / skip typewriter text |
| **Tap [NEXT ▶]** | Move to next dialog line |
| **Phone ringing overlay** | Answer or decline incoming calls |

---

## Narrative Design Notes

### The Phone Call Mechanic
The game's emotional gut-punch hinges on the player *choosing* to ignore calls:
- Call 1 arrives early → player likely declines (unknown number)
- Call 2 comes back → player might start to wonder
- Call 3 → If answered, partial truth glimpsed (static/dropped call)
- All three calls are from Metro City PD

The irony: Marcus was protecting Maya, she was protecting herself from "bill collectors."

### Puzzle Design Philosophy
Per the brief, all "boss" encounters are **puzzle-based**, not combat:
- **The Order Lock** (Act II): Friends can only be visited in unlock order — Tyrone → Jasmine → Darius
- **The Phone Puzzle** (Act III): Three calls, each with choice UI. The "puzzle" is emotional: recognizing the weight of what you're ignoring
- **The Gate Puzzle** (Act IV): Cannot enter the office until all three friends are found (objective gate)
- **The Final Door** (Act V): The coroner is locked until you've heard the truth from your boss

### Clue Journal
Every NPC and interactive location populates `gameState.clues[]`. In a future update, a dedicated Journal screen can display these as evidence board entries.

---

## Extending the Game

### Adding New Acts
1. Add a value to `GameAct` enum in `game_state.dart`
2. Add a new `WorldLocation` to `worldLocations` in `world_location.dart`
3. Add dialog in `npc_dialogs.dart`
4. Handle the interaction in `world_map_screen.dart`'s `_triggerLocationInteraction`

### Adding Sound
```yaml
# pubspec.yaml
dependencies:
  audioplayers: ^6.0.0
```
Play ambient rain loop on title, footstep SFX on movement, JRPG-style music sting on dialog open.

### Adding Save State
```yaml
dependencies:
  shared_preferences: ^2.0.0
```
Serialize `GameState` flags + clues to JSON on each flag set.

---

## Visual Design

The game uses a **neo-noir night city palette**:
- `#0A0A0F` — Deep void black (backgrounds)
- `#4A9EFF` — Cold blue neon (UI, Maya, police)  
- `#FFD700` — Warm gold (choices, billboards, boss)
- `#E060A0` — Maya's signature magenta-rose
- `#D4A017` — Hotel / luxury amber
- `#FF6090` — Metro station warning red-pink

Typography: `Courier` monospace throughout — evoking both retro JRPG terminals and police report documents.

---

*"Last Night" was designed for a 15–25 minute play session with high emotional replayability — players who ignore all three calls experience maximum gut-punch; players who answer the third get a fragment of forewarning that makes the reveal land differently.*
