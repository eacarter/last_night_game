import '../engine/dialog_engine.dart';
import 'package:flutter/material.dart';

class NpcDialogs {
  // ─── TYRONE (Act 2 - Gas Station) ───────────────────────────────────────────
  static DialogSequence tyroneInitial() => const DialogSequence(lines: [
        DialogLine(
          speaker: 'TYRONE',
          text:
              "Maya? Oh snap... I figured you might come by. You lookin' for Marcus, huh.",
          portrait: '⛽',
          speakerColor: Color(0xFF60D080),
        ),
        DialogLine(
          speaker: 'MAYA',
          text:
              "Ty, where is he? He borrowed my car last night and I haven't heard from him since.",
          portrait: '👩',
          speakerColor: Color(0xFFE060A0),
        ),
        DialogLine(
          speaker: 'TYRONE',
          text:
              "We linked up 'round ten. Me, Marcus, and a couple more. Started at Darius's spot. Marcus was hype — said it was gonna be a night to remember.",
          portrait: '⛽',
          speakerColor: Color(0xFF60D080),
        ),
        DialogLine(
          speaker: 'TYRONE',
          text:
              "We bounced from there around midnight. He was talkin' about heading to the Rennz Hotel — said somebody had a suite. I went home though. Work in the morning.",
          portrait: '⛽',
          speakerColor: Color(0xFF60D080),
        ),
        DialogLine(
          speaker: 'MAYA',
          text: "The Rennz? Who had a suite? What are you not telling me, Ty?",
          portrait: '👩',
          speakerColor: Color(0xFFE060A0),
        ),
        DialogLine(
          speaker: 'TYRONE',
          text:
              "Look... I don't know nothing for sure. Talk to Jasmine. She was still out when I left. Maybe she knows more.",
          portrait: '⛽',
          speakerColor: Color(0xFF60D080),
        ),
        DialogLine(
          speaker: 'TYRONE',
          text: "And Maya... answer your phone. Whatever that's about.",
          portrait: '⛽',
          speakerColor: Color(0xFF60D080),
        ),
      ]);

  // ─── JASMINE (Act 2 - Hair Salon) ────────────────────────────────────────────
  static DialogSequence jasmineInitial() => const DialogSequence(lines: [
        DialogLine(
          speaker: 'JASMINE',
          text: "Oh baby, I was wondering when you'd come find me. Sit down.",
          portrait: '💇',
          speakerColor: Color(0xFFFF80C0),
        ),
        DialogLine(
          speaker: 'MAYA',
          text: "Jasmine, please. Where was Marcus last night?",
          portrait: '👩',
          speakerColor: Color(0xFFE060A0),
        ),
        DialogLine(
          speaker: 'JASMINE',
          text:
              "I ran into him outside the Rennz around 1AM. He looked... different. Like something was weighing on him. But he laughed it off like always.",
          portrait: '💇',
          speakerColor: Color(0xFFFF80C0),
        ),
        DialogLine(
          speaker: 'JASMINE',
          text:
              "He kept checking his phone. I asked him if everything was cool — he said 'I just gotta handle something. Tell Maya I love her if you see her.'",
          portrait: '💇',
          speakerColor: Color(0xFFFF80C0),
        ),
        DialogLine(
          speaker: 'MAYA',
          text: "What? What did he mean by that? Handle what?",
          portrait: '👩',
          speakerColor: Color(0xFFE060A0),
        ),
        DialogLine(
          speaker: 'JASMINE',
          text:
              "I don't know, Maya. He got in the car and drove south on Grand Blvd. That was the last I saw him.",
          portrait: '💇',
          speakerColor: Color(0xFFFF80C0),
        ),
        DialogLine(
          speaker: 'JASMINE',
          text:
              "Talk to Darius. He knows what Marcus was 'handling.' Those two never keep secrets from each other.",
          portrait: '💇',
          speakerColor: Color(0xFFFF80C0),
        ),
      ]);

  // ─── DARIUS (Act 2 - Corner Store) ───────────────────────────────────────────
  static DialogSequence dariusInitial() => const DialogSequence(lines: [
        DialogLine(
          speaker: 'DARIUS',
          text:
              "Maya. I... yeah. Come in. Close the door behind you.",
          portrait: '🏪',
          speakerColor: Color(0xFF80D0FF),
        ),
        DialogLine(
          speaker: 'MAYA',
          text: "Darius, don't you dare hold back on me. WHERE — IS — MARCUS.",
          portrait: '👩',
          speakerColor: Color(0xFFE060A0),
        ),
        DialogLine(
          speaker: 'DARIUS',
          text:
              "We started the night here. Everything was good. Marcus was talking about finally getting right — getting the job downtown, proposing to you. He was focused.",
          portrait: '🏪',
          speakerColor: Color(0xFF80D0FF),
        ),
        DialogLine(
          speaker: 'DARIUS',
          text:
              "But around 11, he got a call. His whole energy changed. He stepped outside for like twenty minutes. Came back in quiet.",
          portrait: '🏪',
          speakerColor: Color(0xFF80D0FF),
        ),
        DialogLine(
          speaker: 'MAYA',
          text: "What was the call about?",
          portrait: '👩',
          speakerColor: Color(0xFFE060A0),
        ),
        DialogLine(
          speaker: 'DARIUS',
          text:
              "He said it was nothing. But Maya... I heard him on the phone. He said, 'I'll meet you. Just don't involve her.' I think he was protecting you from something.",
          portrait: '🏪',
          speakerColor: Color(0xFF80D0FF),
        ),
        DialogLine(
          speaker: 'DARIUS',
          text:
              "He drove toward the south side in your car. I called him twice after — straight to voicemail.",
          portrait: '🏪',
          speakerColor: Color(0xFF80D0FF),
        ),
        DialogLine(
          speaker: 'DARIUS',
          text: "Maya, I'm scared too. Go to your job. Maybe there's news.",
          portrait: '🏪',
          speakerColor: Color(0xFF80D0FF),
        ),
      ]);

  // ─── BOSS CONVERSATION (Act 4) ────────────────────────────────────────────────
  static DialogSequence bossReveal() => const DialogSequence(lines: [
        DialogLine(
          speaker: 'CELESTE — YOUR BOSS',
          text: "Maya. Close the door. Sit down. Please.",
          portrait: '👔',
          speakerColor: Color(0xFFFFD700),
        ),
        DialogLine(
          speaker: 'CELESTE — YOUR BOSS',
          text: "I've been trying to reach you all morning. We all have.",
          portrait: '👔',
          speakerColor: Color(0xFFFFD700),
        ),
        DialogLine(
          speaker: 'MAYA',
          text: "What's going on? You're scaring me, Celeste.",
          portrait: '👩',
          speakerColor: Color(0xFFE060A0),
        ),
        DialogLine(
          speaker: 'CELESTE — YOUR BOSS',
          text:
              "There's no easy way to say this. Metro City PD contacted the building this morning looking for your next of kin contact.",
          portrait: '👔',
          speakerColor: Color(0xFFFFD700),
        ),
        DialogLine(
          speaker: 'CELESTE — YOUR BOSS',
          text:
              "Maya... Marcus was in a car accident last night. On the south side overpass. Sweetheart, he didn't make it.",
          portrait: '👔',
          speakerColor: Color(0xFFFFD700),
        ),
        DialogLine(
          speaker: 'MAYA',
          text: "...",
          portrait: '👩',
          speakerColor: Color(0xFFE060A0),
        ),
        DialogLine(
          speaker: 'MAYA',
          text: "The calls. The calls were from the police. I thought they were bill collectors. I ignored them.",
          portrait: '👩',
          speakerColor: Color(0xFFE060A0),
        ),
        DialogLine(
          speaker: 'CELESTE — YOUR BOSS',
          text:
              "You couldn't have known, baby. You couldn't have known. The police need you to go to the Metro City Coroner's office. Whenever you're ready.",
          portrait: '👔',
          speakerColor: Color(0xFFFFD700),
        ),
      ]);

  // ─── CORONER EPILOGUE (Act 5) ─────────────────────────────────────────────────
  static DialogSequence coronerScene() => const DialogSequence(lines: [
        DialogLine(
          speaker: 'DETECTIVE OKAFOR',
          text:
              "Ms. Carter. I'm Detective Okafor. I'm so sorry for your loss. Thank you for coming.",
          portrait: '🕵',
          speakerColor: Color(0xFF808080),
        ),
        DialogLine(
          speaker: 'MAYA',
          text: "What happened to him? What was he trying to handle?",
          portrait: '👩',
          speakerColor: Color(0xFFE060A0),
        ),
        DialogLine(
          speaker: 'DETECTIVE OKAFOR',
          text:
              "Marcus received a call at 11PM from an individual he had an old debt with. He drove to meet them — we believe to settle it, to protect you from involvement.",
          portrait: '🕵',
          speakerColor: Color(0xFF808080),
        ),
        DialogLine(
          speaker: 'DETECTIVE OKAFOR',
          text:
              "The meeting went south. Marcus left in a hurry. The accident on the overpass was at 2:14 AM. He was alone. He wasn't hurt by anyone — it was weather, speed, and dark roads.",
          portrait: '🕵',
          speakerColor: Color(0xFF808080),
        ),
        DialogLine(
          speaker: 'MAYA',
          text: "He was protecting me. He was trying to get clean for me.",
          portrait: '👩',
          speakerColor: Color(0xFFE060A0),
        ),
        DialogLine(
          speaker: 'DETECTIVE OKAFOR',
          text:
              "In his pocket, we found this. It was still in his jacket.",
          portrait: '🕵',
          speakerColor: Color(0xFF808080),
        ),
        DialogLine(
          speaker: 'DETECTIVE OKAFOR',
          text:
              "[An engagement ring. And a note that reads: 'I'm gonna make it right. For you. All of it. — M']",
          portrait: '🕵',
          speakerColor: Color(0xFF808080),
        ),
        DialogLine(
          speaker: 'NARRATOR',
          text:
              "Maya stood there, in a fluorescent hallway that smelled of antiseptic, holding a ring that never got to ask its question.",
          portrait: '📖',
          speakerColor: Color(0xFFB0B0C0),
        ),
        DialogLine(
          speaker: 'NARRATOR',
          text:
              "Every missed call. Every voicemail she'd never heard. Every second she spent convinced it was just another bill collector.",
          portrait: '📖',
          speakerColor: Color(0xFFB0B0C0),
        ),
        DialogLine(
          speaker: 'NARRATOR',
          text:
              "Last night was supposed to be the beginning of something. Instead, it became the last night — and the first of everything after.",
          portrait: '📖',
          speakerColor: Color(0xFFB0B0C0),
        ),
      ]);

  // ─── PHONE CALL DIALOGS ────────────────────────────────────────────────────────
  static DialogSequence phoneCall1() => const DialogSequence(lines: [
        DialogLine(
          speaker: 'UNKNOWN NUMBER — (313) 555-0197',
          text: '[RING RING RING]',
          portrait: '📱',
          speakerColor: Color(0xFF808080),
        ),
        DialogLine(
          speaker: 'MAYA',
          text:
              "Ugh. Another unknown number. Probably wants to talk about my car's extended warranty. I'll let it go to voicemail.",
          portrait: '👩',
          speakerColor: Color(0xFFE060A0),
        ),
      ]);

  static DialogSequence phoneCall2() => const DialogSequence(lines: [
        DialogLine(
          speaker: 'UNKNOWN NUMBER — (313) 555-0197',
          text: '[Same number. Again.]',
          portrait: '📱',
          speakerColor: Color(0xFF808080),
        ),
        DialogLine(
          speaker: 'MAYA',
          text:
              "They keep calling back. I really need to settle this phone bill... or maybe I should just answer.",
          portrait: '👩',
          speakerColor: Color(0xFFE060A0),
        ),
      ]);

  static DialogSequence phoneCall3Answered() => const DialogSequence(lines: [
        DialogLine(
          speaker: 'UNKNOWN VOICE',
          text: "Hello? Is this Maya Carter?",
          portrait: '📱',
          speakerColor: Color(0xFF808080),
        ),
        DialogLine(
          speaker: 'MAYA',
          text: "...Yes? Who is this?",
          portrait: '👩',
          speakerColor: Color(0xFFE060A0),
        ),
        DialogLine(
          speaker: 'UNKNOWN VOICE',
          text:
              "Ms. Carter, this is Sergeant Willis with Metro City PD. We've been trying to reach you. There's been an incident involving someone close to you. We need you to come to—",
          portrait: '📱',
          speakerColor: Color(0xFF808080),
        ),
        DialogLine(
          speaker: 'MAYA',
          text: "[Call drops. Signal lost. Just static.]",
          portrait: '👩',
          speakerColor: Color(0xFFE060A0),
        ),
        DialogLine(
          speaker: 'MAYA',
          text:
              "The police? What incident? Marcus... where are you?",
          portrait: '👩',
          speakerColor: Color(0xFFE060A0),
        ),
      ]);

  // ─── RENNZ HOTEL (optional clue) ──────────────────────────────────────────────
  static DialogSequence rennzHotelClerk() => const DialogSequence(lines: [
        DialogLine(
          speaker: 'HOTEL FRONT DESK',
          text:
              "Good morning. Can I help you?",
          portrait: '🏨',
          speakerColor: Color(0xFFD4A017),
        ),
        DialogLine(
          speaker: 'MAYA',
          text:
              "My boyfriend may have been here last night. Marcus Reed. Tall, brown jacket.",
          portrait: '👩',
          speakerColor: Color(0xFFE060A0),
        ),
        DialogLine(
          speaker: 'HOTEL FRONT DESK',
          text:
              "I'm sorry, ma'am. We can't share guest information. But... I do remember a group of young men in the lobby around midnight. One of them left in a hurry around 1AM.",
          portrait: '🏨',
          speakerColor: Color(0xFFD4A017),
        ),
        DialogLine(
          speaker: 'HOTEL FRONT DESK',
          text:
              "He looked like he was on the phone. Something was bothering him. He stopped at the door and looked back — like he was deciding something.",
          portrait: '🏨',
          speakerColor: Color(0xFFD4A017),
        ),
        DialogLine(
          speaker: 'MAYA',
          text: "Which direction did he go?",
          portrait: '👩',
          speakerColor: Color(0xFFE060A0),
        ),
        DialogLine(
          speaker: 'HOTEL FRONT DESK',
          text: "South. Toward the overpass.",
          portrait: '🏨',
          speakerColor: Color(0xFFD4A017),
        ),
      ]);
}
