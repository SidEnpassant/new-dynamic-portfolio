import 'dart:ui';

import 'package:flutter/material.dart';

import 'responsive.dart';

class BuildingSection extends StatelessWidget {
  const BuildingSection({super.key});

  static const _mint = Color(0xFF3ED598);

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;

    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: context.maxContent),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: context.sidePad,
            vertical: isMobile ? 24 : 40,
          ),
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 40.0, end: 0.0),
            duration: const Duration(milliseconds: 900),
            curve: Curves.easeOutCubic,
            builder:
                (context, value, child) => Transform.translate(
                  offset: Offset(0, value),
                  child: Opacity(opacity: 1 - (value / 40), child: child),
                ),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(
                horizontal: context.isPhone ? 20 : (isMobile ? 32 : 64),
                vertical: isMobile ? 32 : 56,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFF10202B),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: _mint.withOpacity(0.18)),
                boxShadow: [
                  BoxShadow(
                    color: _mint.withOpacity(0.08),
                    blurRadius: 32,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _topRow(isMobile),
                  SizedBox(height: isMobile ? 28 : 36),
                  Text(
                    'Building tech for a million people.',
                    style: TextStyle(
                      fontFamily: 'Ravenna Serial ExtraBold',
                      fontWeight: FontWeight.w900,
                      fontSize: isMobile ? 30 : 48,
                      height: 1.15,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: isMobile ? 20 : 28),
                  _redactedName(isMobile),
                  SizedBox(height: isMobile ? 24 : 32),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 680),
                    child: Text(
                      'A product built for the masses of India — taking on one of '
                      'the most common problems people of every age face here, '
                      'every single day. The rest stays under wraps until launch.',
                      style: TextStyle(
                        fontFamily: 'Manrope',
                        fontWeight: FontWeight.w500,
                        fontSize: isMobile ? 15 : 18,
                        height: 1.6,
                        color: Colors.white.withOpacity(0.7),
                      ),
                    ),
                  ),
                  SizedBox(height: isMobile ? 36 : 48),
                  Text(
                    'BUILT WITH',
                    style: TextStyle(
                      fontFamily: 'Manrope',
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                      letterSpacing: 2,
                      color: Colors.white.withOpacity(0.45),
                    ),
                  ),
                  SizedBox(height: isMobile ? 18 : 24),
                  Wrap(
                    spacing: isMobile ? 14 : 20,
                    runSpacing: 16,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      _TechTile(
                        asset: 'assets/icons/Go-Logo_White.png',
                        isMobile: isMobile,
                      ),
                      _TechTile(
                        asset: 'assets/icons/python.png',
                        isMobile: isMobile,
                      ),
                      _TechTile(
                        asset: 'assets/icons/flutter.png',
                        isMobile: isMobile,
                      ),
                      _TechTile(
                        asset: 'assets/icons/kotlin.png',
                        isMobile: isMobile,
                      ),
                      _TechTile(
                        asset: 'assets/icons/swift.png',
                        isMobile: isMobile,
                      ),
                      _TechTile(
                        asset: 'assets/icons/aws.png',
                        isMobile: isMobile,
                      ),
                      _MoreTile(isMobile: isMobile),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _topRow(bool isMobile) {
    final label = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const _PulsingDot(),
        const SizedBox(width: 10),
        Text(
          'CURRENTLY BUILDING',
          style: TextStyle(
            fontFamily: 'Manrope',
            fontWeight: FontWeight.w700,
            fontSize: isMobile ? 11 : 13,
            letterSpacing: 2.5,
            color: _mint,
          ),
        ),
      ],
    );

    const badge = _StealthBadge();

    if (isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [label, const SizedBox(height: 14), badge],
      );
    }
    return Row(children: [label, const Spacer(), badge]);
  }

  // The name is blurred on purpose — it is the whole point of the section.
  Widget _redactedName(bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ImageFiltered(
          imageFilter: ImageFilter.blur(sigmaX: 9, sigmaY: 9),
          child: Text(
            'Project Everyday',
            style: TextStyle(
              fontFamily: 'Ravenna Serial ExtraBold',
              fontWeight: FontWeight.w900,
              fontSize: isMobile ? 26 : 36,
              color: _mint,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Icon(
              Icons.lock_outline_rounded,
              size: 14,
              color: Colors.white.withOpacity(0.45),
            ),
            const SizedBox(width: 6),
            Text(
              'name revealed at launch',
              style: TextStyle(
                fontFamily: 'Manrope',
                fontWeight: FontWeight.w500,
                fontSize: 13,
                color: Colors.white.withOpacity(0.45),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _StealthBadge extends StatelessWidget {
  const _StealthBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF3ED598).withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF3ED598).withOpacity(0.3)),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.visibility_off_rounded,
            size: 14,
            color: Color(0xFFC6FCA6),
          ),
          SizedBox(width: 8),
          Text(
            'STEALTH MODE',
            style: TextStyle(
              fontFamily: 'Manrope',
              fontWeight: FontWeight.w700,
              fontSize: 12,
              letterSpacing: 1.5,
              color: Color(0xFFC6FCA6),
            ),
          ),
        ],
      ),
    );
  }
}

class _PulsingDot extends StatelessWidget {
  const _PulsingDot();

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.9, end: 1.25),
      duration: const Duration(seconds: 2),
      curve: Curves.easeInOut,
      builder: (_, scale, child) => Transform.scale(scale: scale, child: child),
      child: const Icon(Icons.circle, color: Color(0xFFC6FCA6), size: 12),
    );
  }
}

class _TechTile extends StatefulWidget {
  final String asset;
  final bool isMobile;

  const _TechTile({required this.asset, required this.isMobile});

  @override
  State<_TechTile> createState() => _TechTileState();
}

class _TechTileState extends State<_TechTile> {
  bool hovering = false;

  @override
  Widget build(BuildContext context) {
    final size = widget.isMobile ? 54.0 : 72.0;

    return MouseRegion(
      onEnter: (_) => setState(() => hovering = true),
      onExit: (_) => setState(() => hovering = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: const Color(0xFF081B28),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color:
                hovering
                    ? const Color(0xFF3ED598)
                    : Colors.white.withOpacity(0.12),
            width: hovering ? 1.6 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color:
                  hovering
                      ? const Color(0xFF3ED598).withOpacity(0.35)
                      : Colors.black.withOpacity(0.1),
              blurRadius: hovering ? 24 : 10,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Center(
          child: Image.asset(
            widget.asset,
            width: size * 0.6,
            height: size * 0.6,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}

class _MoreTile extends StatelessWidget {
  final bool isMobile;

  const _MoreTile({required this.isMobile});

  @override
  Widget build(BuildContext context) {
    final size = isMobile ? 54.0 : 72.0;

    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF3ED598).withOpacity(0.35)),
      ),
      child: const Text(
        '+ more',
        style: TextStyle(
          fontFamily: 'Manrope',
          fontWeight: FontWeight.w700,
          fontSize: 12,
          color: Color(0xFF3ED598),
        ),
      ),
    );
  }
}
