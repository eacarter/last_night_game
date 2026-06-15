import 'package:flutter/material.dart';
import '../models/world_location.dart';

class LocationPopup extends StatelessWidget {
  final WorldLocation location;
  final VoidCallback onInteract;
  final bool accessible;

  const LocationPopup({
    super.key,
    required this.location,
    required this.onInteract,
    required this.accessible,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      constraints: const BoxConstraints(maxWidth: 220),
      decoration: BoxDecoration(
        color: const Color(0xFF0D0D1A).withOpacity(0.95),
        border: Border.all(
          color: accessible ? location.color : const Color(0xFF404040),
          width: 1.5,
        ),
        borderRadius: BorderRadius.circular(8),
        boxShadow: accessible
            ? [
                BoxShadow(
                  color: location.color.withOpacity(0.2),
                  blurRadius: 12,
                )
              ]
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Text(location.icon, style: const TextStyle(fontSize: 18)),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  location.name,
                  style: TextStyle(
                    color: accessible ? location.color : const Color(0xFF606060),
                    fontSize: 11,
                    fontFamily: 'Courier',
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            location.description,
            style: const TextStyle(
              color: Color(0xFF9090A0),
              fontSize: 10,
              fontFamily: 'Courier',
              height: 1.4,
            ),
          ),
          const SizedBox(height: 10),
          GestureDetector(
            onTap: accessible ? onInteract : null,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                color: accessible
                    ? location.color.withOpacity(0.15)
                    : const Color(0xFF1A1A1A),
                border: Border.all(
                  color: accessible ? location.color : const Color(0xFF404040),
                ),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                accessible ? '[ ENTER ]' : '[ LOCKED ]',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: accessible ? location.color : const Color(0xFF505050),
                  fontSize: 10,
                  fontFamily: 'Courier',
                  letterSpacing: 2,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
