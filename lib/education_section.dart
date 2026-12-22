import 'package:flutter/material.dart';

import 'responsive.dart';

class EducationSection extends StatelessWidget {
  const EducationSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;

    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: context.maxContent),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: context.sidePad,
            vertical: isMobile ? 40 : 80,
          ),
          child: Column(
            children: [
              Text(
                'My Education',
                style: TextStyle(
                  fontFamily: 'Ravenna Serial ExtraBold',
                  fontWeight: FontWeight.w900,
                  fontSize: isMobile ? 36 : 56,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: isMobile ? 40 : 56),
              _EducationItem(
                isMobile: isMobile,
                institution:
                    "St. Thomas' College of Engineering and Technology",
                degree: 'B.Tech, Computer Science and Engineering',
                year: 'Graduated 2026',
                location: 'Kolkata',
                description:
                    'Graduated with strong core CS fundamentals — OS, DBMS, Computer Networks and DSA.',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EducationItem extends StatelessWidget {
  final bool isMobile;
  final String institution;
  final String degree;
  final String year;
  final String location;
  final String description;

  const _EducationItem({
    required this.isMobile,
    required this.institution,
    required this.degree,
    required this.year,
    required this.location,
    required this.description,
  });

  Widget _chip(String text) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
    decoration: BoxDecoration(
      color: const Color(0xFF3ED598).withOpacity(0.12),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(
      text,
      style: const TextStyle(
        fontFamily: 'Manrope',
        fontWeight: FontWeight.w600,
        fontSize: 12,
        color: Color(0xFFC6FCA6),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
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
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF081B28),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.white.withOpacity(0.12)),
            ),
            child: Icon(
              Icons.school_rounded,
              color: const Color(0xFFC6FCA6),
              size: isMobile ? 22 : 26,
            ),
          ),
          SizedBox(width: isMobile ? 16 : 24),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  institution,
                  style: TextStyle(
                    fontFamily: 'Ravenna Serial ExtraBold',
                    fontWeight: FontWeight.w900,
                    fontSize: isMobile ? 20 : 26,
                    color: Colors.white,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  degree,
                  style: TextStyle(
                    fontFamily: 'Manrope',
                    fontWeight: FontWeight.w700,
                    fontSize: isMobile ? 14 : 16,
                    color: const Color(0xFF3ED598),
                  ),
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [_chip(year), _chip(location)],
                ),
                const SizedBox(height: 18),
                Text(
                  description,
                  style: TextStyle(
                    fontFamily: 'Manrope',
                    fontWeight: FontWeight.w400,
                    fontSize: isMobile ? 14 : 16,
                    color: Colors.white.withOpacity(0.7),
                    height: 1.6,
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
