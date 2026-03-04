import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/widgets/Header.dart';

class ShareProgressPage extends StatelessWidget {
  const ShareProgressPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Header(
              title: "Share My Progress",
              subtitle: "",
              onBack: () => Navigator.pop(context),
            ),
            const SizedBox(height: 24),

            /// Section: Titre principal
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "My Learning Progress",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "This Week",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            /// ✅ Carte de progression (Progress Card)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey.withOpacity(0.2)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: const [
                    _ProgressDetailItem(
                      icon: Icons.savings,
                      iconColor: Colors.orange,
                      label: "Coins Earned",
                      value: "135",
                    ),
                    SizedBox(height: 20),
                    _ProgressDetailItem(
                      icon: Icons.menu_book,
                      iconColor: Colors.orangeAccent,
                      label: "Verses Read",
                      value: "35",
                    ),
                    SizedBox(height: 20),
                    _ProgressDetailItem(
                      icon: Icons.military_tech_outlined,
                      iconColor: Colors.orange,
                      label: "Badge Earned",
                      value: "2",
                    ),
                    SizedBox(height: 20),
                    _ProgressDetailItem(
                      icon: Icons.local_fire_department,
                      iconColor: Colors.orange,
                      label: "Current Streak",
                      value: "7",
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            /// ✅ Citation & Signature
            Center(
              child: Column(
                children: const [
                  Text(
                    "“Small steps, done consistently.”",
                    style: TextStyle(
                      fontSize: 14,
                      fontStyle: FontStyle.italic,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "Shared from Prophets’ Journey",
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.black38,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 48),

            /// ✅ Section: Quick Share
            const Divider(color: Colors.black12, thickness: 1),
            const Padding(
              padding: EdgeInsets.fromLTRB(24, 20, 24, 16),
              child: Text(
                "Quick Share",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  /// Première ligne de partage
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      _BrandShareItem(
                        label: "Instagram",
                        gradient: LinearGradient(
                          colors: [Color(0xFF833AB4), Color(0xFFFD1D1D), Color(0xFFFCB045)],
                          begin: Alignment.topRight,
                          end: Alignment.bottomLeft,
                        ),
                        icon: Icons.camera_alt,
                      ),
                      _BrandShareItem(
                        label: "Facebook",
                        color: Color(0xFF1877F2),
                        icon: Icons.facebook,
                      ),
                      _BrandShareItem(
                        label: "X",
                        color: Colors.black,
                        icon: Icons.close, // Approximating X logo if Icons.x not available
                      ),
                      _BrandShareItem(
                        label: "WhatsApp",
                        color: Color(0xFF25D366),
                        icon: Icons.chat_bubble,
                      ),
                      _BrandShareItem(
                        label: "MessageS",
                        color: Color(0xFF007AFF),
                        icon: Icons.question_answer,
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  /// Deuxième ligne: Save & More
                  Row(
                    children: const [
                      _BrandShareItem(
                        label: "Save Image",
                        color: Color(0xFFEFEFEF),
                        iconColor: Colors.black87,
                        icon: Icons.download,
                      ),
                      SizedBox(width: 24),
                      _BrandShareItem(
                        label: "More",
                        color: Color(0xFFEFEFEF),
                        iconColor: Colors.black87,
                        icon: Icons.more_horiz,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

/// ✅ Composant pour une ligne de métrique dans la carte
class _ProgressDetailItem extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;

  const _ProgressDetailItem({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: iconColor, size: 28),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.black87,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ],
    );
  }
}

/// ✅ Composant pour une icône de partage social
class _BrandShareItem extends StatelessWidget {
  final String label;
  final Color? color;
  final LinearGradient? gradient;
  final IconData icon;
  final Color iconColor;

  const _BrandShareItem({
    required this.label,
    this.color,
    this.gradient,
    required this.icon,
    this.iconColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 64,
      child: Column(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color,
              gradient: gradient,
              boxShadow: color == null && gradient == null
                  ? null
                  : [
                      BoxShadow(
                        color: (color ?? Colors.grey).withOpacity(0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
            ),
            child: Icon(icon, color: iconColor, size: 26),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(fontSize: 11, color: Colors.black54),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
