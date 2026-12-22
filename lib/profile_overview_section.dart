import 'package:flutter/material.dart';

import 'responsive.dart';

class ProfileOverviewSection extends StatelessWidget {
  const ProfileOverviewSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: context.maxContent),
        child: Padding(
          padding: EdgeInsets.only(
            top: isMobile ? 32 : 80,
            left: context.sidePad,
            right: context.sidePad,
            bottom: isMobile ? 24 : 40,
          ),
          child:
              isMobile
                  ? Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      _ChessCard(isMobile: true),
                      const SizedBox(height: 32),
                      _LinksAndLocation(isMobile: true),
                    ],
                  )
                  : Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 2, child: _ChessCard(isMobile: false)),
                      SizedBox(width: context.isLaptop ? 32 : 56),
                      Expanded(child: _LinksAndLocation(isMobile: false)),
                    ],
                  ),
        ),
      ),
    );
  }
}

class _ChessCard extends StatelessWidget {
  final bool isMobile;
  const _ChessCard({required this.isMobile});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 18 : 40,
        vertical: isMobile ? 20 : 40,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF10202B),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFF3ED598).withOpacity(0.18)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF3ED598).withOpacity(0.08),
            blurRadius: 32,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.star, color: Color(0xFFC6FCA6), size: 20),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Playing chess as a hobby',
                  style: TextStyle(
                    fontFamily: 'Ravenna Serial ExtraBold',
                    fontWeight: FontWeight.w900,
                    fontSize: isMobile ? 18 : 22,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            'FIDE rated , plays tournaments occasionally.',
            style: TextStyle(
              fontFamily: 'Manrope',
              fontWeight: FontWeight.w700,
              fontSize: isMobile ? 14 : 17,
              color: Colors.white.withOpacity(0.7),
            ),
          ),
          const SizedBox(height: 28),
          Center(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final w = constraints.maxWidth.clamp(0.0, 500.0);
                return Image.asset(
                  'assets/images/chess.png',
                  width: w,
                  height: w * 0.5,
                  fit: BoxFit.contain,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// Just the location now — the profile links moved up into the hero.
class _LinksAndLocation extends StatelessWidget {
  final bool isMobile;
  const _LinksAndLocation({required this.isMobile});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "I'm from",
              style: TextStyle(
                fontFamily: 'Ravenna Serial ExtraBold',
                fontWeight: FontWeight.w900,
                fontSize: isMobile ? 26 : 36,
                color: Colors.white,
                height: 1.1,
              ),
            ),
            const SizedBox(height: 2),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                'KOLKATA',
                style: TextStyle(
                  fontFamily: 'Ravenna Serial ExtraBold',
                  fontWeight: FontWeight.w900,
                  fontSize: isMobile ? 60 : 80,
                  color: const Color(0xFFC6FCA6),
                  height: 1.0,
                  letterSpacing: 2.5,
                ),
                maxLines: 1,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
