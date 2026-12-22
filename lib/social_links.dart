import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'responsive.dart';

/// The three profile links, as a compact pill row for the hero.
class SocialLinks extends StatelessWidget {
  const SocialLinks({super.key});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: const [
        _LinkPill(
          asset: 'assets/icons/linkedin.png',
          label: 'LinkedIn',
          url: 'https://www.linkedin.com/in/siddhesdas/',
        ),
        _LinkPill(
          asset: 'assets/icons/github.png',
          label: 'GitHub',
          url: 'https://github.com/SidEnpassant',
        ),
        _LinkPill(
          asset: 'assets/icons/leetcode.png',
          label: 'LeetCode',
          url: 'https://leetcode.com/u/Siddhes_2022/',
        ),
      ],
    );
  }
}

class _LinkPill extends StatefulWidget {
  final String asset;
  final String label;
  final String url;

  const _LinkPill({
    required this.asset,
    required this.label,
    required this.url,
  });

  @override
  State<_LinkPill> createState() => _LinkPillState();
}

class _LinkPillState extends State<_LinkPill> {
  bool hovering = false;

  Future<void> _open() async {
    final uri = Uri.parse(widget.url);
    try {
      if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
        debugPrint('Could not launch $uri');
      }
    } catch (e) {
      debugPrint('Error launching URL: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final isPhone = context.isPhone;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => hovering = true),
      onExit: (_) => setState(() => hovering = false),
      child: GestureDetector(
        onTap: _open,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
          padding: EdgeInsets.symmetric(
            horizontal: isPhone ? 12 : 16,
            vertical: isPhone ? 9 : 11,
          ),
          decoration: BoxDecoration(
            color:
                hovering
                    ? const Color(0xFF3ED598).withOpacity(0.10)
                    : Colors.white.withOpacity(0.04),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color:
                  hovering
                      ? const Color(0xFF3ED598)
                      : Colors.white.withOpacity(0.18),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                widget.asset,
                width: isPhone ? 16 : 18,
                height: isPhone ? 16 : 18,
                fit: BoxFit.contain,
              ),
              const SizedBox(width: 9),
              Text(
                widget.label,
                style: TextStyle(
                  fontFamily: 'Manrope',
                  fontWeight: FontWeight.w600,
                  fontSize: isPhone ? 13 : 14,
                  color: hovering ? const Color(0xFFC6FCA6) : Colors.white,
                ),
              ),
              const SizedBox(width: 6),
              Icon(
                Icons.north_east_rounded,
                size: isPhone ? 13 : 14,
                color:
                    hovering
                        ? const Color(0xFFC6FCA6)
                        : Colors.white.withOpacity(0.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
