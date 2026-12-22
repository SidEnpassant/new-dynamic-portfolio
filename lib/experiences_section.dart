import 'package:flutter/material.dart';

import 'responsive.dart';
import 'package:url_launcher/url_launcher.dart';

class ExperiencesSection extends StatelessWidget {
  const ExperiencesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;

    final items = [
      _ExperienceItem(
        isMobile: isMobile,
        role: 'Software Engineer',
        company: 'Plug-In Promotions, Inc.',
        companyNote: 'Current',
        companyLink: 'https://pluginpromotions.com/',
        dateLocation: 'Oct 2026 - Present / Remote, USA',
        points: const [
          'Multi-Device Kiosk & TV Stick Software: engineered the device-level software behind PluginOS for battery-powered table tent kiosks and Android TV Stick signage, handling real-time content rendering, scheduled promotions and remote fleet management across 150+ live venues with 1000+ devices.',
          'Admin Dashboard & Device Provisioning Platform: architected the cross-platform admin panel for venue onboarding, QR-based remote provisioning and real-time content sync across kiosk, TV Stick and mobile endpoints.',
          'Mobile App Architecture & UX Overhaul: re-engineered core architecture and UX flows in the business-facing PluginOS app, simplifying promotion scheduling and improving device-management performance.',
          'In-Venue Engagement Games Platform: built an interactive games and photo-booth system with moderated guest photos pushed to every screen in the venue.',
          'Customer-Facing Feature Suite: shipped a digital menu builder and a QR-driven Google review capture flow onto venue devices.',
        ],
      ),
      _ExperienceItem(
        isMobile: isMobile,
        role: 'App Developer (iOS / Android)',
        company: 'Nirvanta Technologies Inc.',
        companyLink: 'https://nirvanta.app/',
        dateLocation: 'Remote, Flexible',
        points: const [
          'Production App: leading Flutter development of Nirvanta AI, an AI affirmation and meditation app for iOS and Android.',
          'Scalable Architecture: built a Clean Architecture + BLoC + MVVM codebase with GetIt dependency injection across 26 feature modules.',
          'AI & Audio Systems: built AI affirmation generation, voice cloning, TTS, real-time WebSocket updates, ambient audio mixing and lock-screen media controls.',
          'Security & Reliability: implemented AES-256-CBC encrypted offline audio, secure token storage, authenticated WebSockets, idempotent API retries and global error handling.',
          'Production Infrastructure: integrated Google Play Billing, entitlement-based feature gating, Firebase Analytics/Crashlytics, FCM, Remote Config and Shorebird OTA updates.',
        ],
      ),
      _ExperienceItem(
        isMobile: isMobile,
        role: 'SDE Intern',
        company: 'HeyDoc AI',
        companyNote: 'Google for Startups Backed',
        companyLink: 'https://heydoc.co.in/',
        dateLocation: 'Sept 2025 - Mar 2026 / Remote',
        wide: !isMobile,
        points: const [
          'Optimized Production App Architecture: refactored legacy state management into modular Clean Architecture using Riverpod, cutting crash rates by 32% on a flagship app with 50k+ downloads and a 4.5+ rating.',
          'Diagnosed and Eliminated UI Jank: used Flutter DevTools to fix memory leaks, slow widget rebuilds and dropped frames, smoothing animations across production screens.',
          'Cross-Functional Feature Delivery: shipped 6+ production features with product and design teams using SOLID principles for clean, reusable, reactive code.',
          'Stealth Health Application: rebuilt a legacy health app from the ground up for a confidential company initiative.',
          'Integrated LLM Orchestration Layers: built LLM-backed AI agents in WhatsApp with JSON parsing workflows and automation pipelines, achieving 84% automated resolution accuracy.',
        ],
      ),
    ];

    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: context.maxContent),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: context.sidePad,
            vertical: isMobile ? 40 : 80,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'MY EXPERIENCES',
                style: TextStyle(
                  fontFamily: 'Manrope',
                  fontWeight: FontWeight.w700,
                  fontSize: isMobile ? 14 : 16,
                  color: const Color(0xFFC6FCA6),
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                "Where I've Been Employed",
                style: TextStyle(
                  fontFamily: 'Ravenna Serial ExtraBold',
                  fontWeight: FontWeight.w900,
                  fontSize: isMobile ? 32 : 48,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: isMobile ? 48 : 64),
              if (isMobile)
                for (final item in items)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 24),
                    child: item,
                  )
              else ...[
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(child: items[0]),
                      const SizedBox(width: 28),
                      Expanded(child: items[1]),
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                items[2],
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _ExperienceItem extends StatelessWidget {
  final bool isMobile;
  final String role;
  final String company;
  final String dateLocation;
  final List<String> points;
  final String companyLink;
  final String? companyNote;

  /// Full-width card: header and bullets sit side by side instead of stacked.
  final bool wide;

  String get faviconUrl =>
      'https://www.google.com/s2/favicons?sz=64&domain_url=$companyLink';

  const _ExperienceItem({
    required this.isMobile,
    required this.role,
    required this.company,
    required this.dateLocation,
    required this.points,
    required this.companyLink,
    this.companyNote,
    this.wide = false,
  });

  Future<void> _launchLink() async {
    final Uri url = Uri.parse(companyLink);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      debugPrint('Could not launch $companyLink');
    }
  }

  Widget _companyLine() {
    final double fontSize = isMobile ? 19 : (wide ? 24 : 20);
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: _launchLink,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              role,
              style: TextStyle(
                fontFamily: 'Ravenna Serial ExtraBold',
                fontWeight: FontWeight.w900,
                fontSize: fontSize,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 6),
            Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  company,
                  style: TextStyle(
                    fontFamily: 'Ravenna Serial ExtraBold',
                    fontWeight: FontWeight.w900,
                    fontSize: fontSize,
                    color: const Color(0xFF3ED598),
                    decoration: TextDecoration.underline,
                    decorationColor: const Color(0xFF3ED598),
                  ),
                ),
                const SizedBox(width: 10),
                Padding(
                  padding: const EdgeInsets.all(4),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: Image.network(
                      faviconUrl,
                      width: isMobile ? 18 : 22,
                      height: isMobile ? 18 : 22,
                      fit: BoxFit.cover,

                      /// VERY IMPORTANT
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: isMobile ? 18 : 22,
                          height: isMobile ? 18 : 22,
                          decoration: BoxDecoration(
                            color: const Color(0xFF3ED598).withOpacity(0.15),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Icon(
                            Icons.open_in_new_rounded,
                            size: 14,
                            color: Color(0xFF3ED598),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _note() {
    if (companyNote == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
        decoration: BoxDecoration(
          color: const Color(0xFF3ED598).withOpacity(0.12),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          companyNote!,
          style: const TextStyle(
            fontFamily: 'Manrope',
            fontWeight: FontWeight.w600,
            fontSize: 12,
            color: Color(0xFFC6FCA6),
          ),
        ),
      ),
    );
  }

  Widget _points() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children:
          points
              .map(
                (point) => Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(
                          top: isMobile ? 7 : 9,
                          right: 12,
                        ),
                        child: const Icon(
                          Icons.circle,
                          size: 6,
                          color: Color(0xFFC6FCA6),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          point,
                          style: TextStyle(
                            fontFamily: 'Manrope',
                            fontWeight: FontWeight.w400,
                            fontSize: isMobile ? 15 : (wide ? 16 : 14.5),
                            color: Colors.white.withOpacity(0.7),
                            height: 1.6,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
    );
  }

  Widget _dateText() => Text(
    dateLocation,
    style: TextStyle(
      fontFamily: 'Manrope',
      fontWeight: FontWeight.w700,
      fontSize: isMobile ? 14 : 16,
      color: Colors.white,
    ),
  );

  Widget _header({bool withNote = true}) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _companyLine(),
      if (withNote) _note(),
      const SizedBox(height: 10),
      _dateText(),
    ],
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(isMobile ? 22 : 32),
      decoration: BoxDecoration(
        color: const Color(0xFF10202B),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFF3ED598).withOpacity(0.18)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF3ED598).withOpacity(0.08),
            blurRadius: 32,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child:
          wide
              ? Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 4, child: _header()),
                  const SizedBox(width: 32),
                  Expanded(flex: 6, child: _points()),
                ],
              )
              : Stack(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _header(withNote: false),
                      const SizedBox(height: 22),
                      _points(),
                    ],
                  ),
                  // shortcut: assumes a short role line beside the chip; give the
                  // header right padding if a longer role ever gets a note.
                  Positioned(top: 0, right: 0, child: _note()),
                ],
              ),
    );
  }
}
