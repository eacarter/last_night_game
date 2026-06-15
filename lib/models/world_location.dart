import 'package:flutter/material.dart';
import '../engine/game_state.dart';

enum LocationType {
  landmark,
  npc,
  interactive,
  locked,
}

class WorldLocation {
  final String id;
  final String name;
  final String description;
  final double mapX;
  final double mapY;
  final LocationType type;
  final PlayerFlag? requiredFlag;
  final PlayerFlag? unlockedBy;
  final String icon;
  final Color color;
  bool visited;

  WorldLocation({
    required this.id,
    required this.name,
    required this.description,
    required this.mapX,
    required this.mapY,
    required this.type,
    required this.icon,
    required this.color,
    this.requiredFlag,
    this.unlockedBy,
    this.visited = false,
  });

  bool isAccessible(Set<PlayerFlag> flags) {
    if (requiredFlag != null && !flags.contains(requiredFlag)) return false;
    return true;
  }

  Rect get interactionRect => Rect.fromCenter(
        center: Offset(mapX, mapY),
        width: 80,
        height: 80,
      );
}

final List<WorldLocation> worldLocations = [
  WorldLocation(
    id: 'maya_apartment',
    name: "Maya's Apartment",
    description: 'Your apartment. Marcus was supposed to be back by now.',
    mapX: 580,
    mapY: 2000,
    type: LocationType.landmark,
    icon: '🏠',
    color: const Color(0xFFE060A0),
  ),
  WorldLocation(
    id: 'tyrone',
    name: 'Tyrone — Gas Station',
    description: "Marcus's childhood friend. Works the morning shift.",
    mapX: 480,
    mapY: 1350,
    type: LocationType.npc,
    icon: '⛽',
    color: const Color(0xFF60D080),
  ),
  WorldLocation(
    id: 'jasmine',
    name: 'Jasmine — Hair Salon',
    description: "Marcus's cousin. She always knows the tea.",
    mapX: 1550,
    mapY: 1580,
    type: LocationType.npc,
    icon: '💇',
    color: const Color(0xFFFF80C0),
  ),
  WorldLocation(
    id: 'darius',
    name: 'Darius — Corner Store',
    description: "Marcus's boy from back in the day. Runs the bodega.",
    mapX: 2380,
    mapY: 870,
    type: LocationType.npc,
    icon: '🏪',
    color: const Color(0xFF80D0FF),
  ),
  WorldLocation(
    id: 'metro_station',
    name: 'Grand Blvd Metro',
    description: 'Maybe someone saw Marcus here last night.',
    mapX: 1160,
    mapY: 1140,
    type: LocationType.interactive,
    icon: '🚇',
    color: const Color(0xFFFF6090),
  ),
  WorldLocation(
    id: 'diner',
    name: '24/7 Diner',
    description: "Marcus loved this spot. Maybe he passed through.",
    mapX: 650,
    mapY: 1835,
    type: LocationType.interactive,
    icon: '🍳',
    color: const Color(0xFFFF8040),
  ),
  WorldLocation(
    id: 'barbershop',
    name: 'Eastside Cuts',
    description: "He was supposed to get fresh for the night out.",
    mapX: 2445,
    mapY: 1940,
    type: LocationType.interactive,
    icon: '✂',
    color: const Color(0xFFD080FF),
  ),
  WorldLocation(
    id: 'cityline_office',
    name: 'Cityline Offices',
    description: "Your workplace. You're already late.",
    mapX: 1590,
    mapY: 850,
    type: LocationType.landmark,
    icon: '🏢',
    color: const Color(0xFF60A8FF),
  ),
  WorldLocation(
    id: 'coroner',
    name: 'Metro City Coroner',
    description: 'County Medical Examiner. Why do you keep passing here?',
    mapX: 970,
    mapY: 2650,
    type: LocationType.locked,
    icon: '🏛',
    color: const Color(0xFF808080),
  ),
  WorldLocation(
    id: 'cadillac_square',
    name: 'Cadillac Square',
    description: 'City center plaza. Pigeons and all.',
    mapX: 1880,
    mapY: 1680,
    type: LocationType.interactive,
    icon: '⛲',
    color: const Color(0xFF80CFFF),
  ),
  WorldLocation(
    id: 'rennz_hotel',
    name: 'The Rennz Hotel',
    description: "Upscale spot. Did Marcus come here last night?",
    mapX: 2260,
    mapY: 640,
    type: LocationType.interactive,
    icon: '✨',
    color: const Color(0xFFD4A017),
  ),
];
