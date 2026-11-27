import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/wayvora_logo.dart';

class TrackBusScreen extends StatelessWidget {
  const TrackBusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,

      appBar: AppBar(
        backgroundColor: AppTheme.background,
        elevation: 0,

        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(
            Icons.arrow_back_rounded,
            color: AppTheme.navy,
          ),
        ),

        title: const WayvoraLogo(
          fontSize: 25,
        ),
      ),

      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),

        padding: const EdgeInsets.fromLTRB(22, 10, 22, 30),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // --------------------------------------------------
            // PAGE TITLE
            // --------------------------------------------------

            const Text(
              'Track Your Bus',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w800,
                color: AppTheme.navy,
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              'Know where your bus is and when it will arrive.',
              style: TextStyle(
                fontSize: 14,
                color: AppTheme.grey,
              ),
            ),

            const SizedBox(height: 24),

            // --------------------------------------------------
            // BUS STATUS
            // --------------------------------------------------

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: AppTheme.navy,
                borderRadius: BorderRadius.circular(28),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Row(
                    children: [

                      Container(
                        width: 58,
                        height: 58,

                        decoration: BoxDecoration(
                          color: AppTheme.yellow,
                          borderRadius: BorderRadius.circular(18),
                        ),

                        child: const Icon(
                          Icons.directions_bus_rounded,
                          color: AppTheme.navy,
                          size: 31,
                        ),
                      ),

                      const SizedBox(width: 15),

                      const Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [

                            Text(
                              'Bus Route 01',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                              ),
                            ),

                            SizedBox(height: 4),

                            Text(
                              'Campus → Main Gate',
                              style: TextStyle(
                                color: Color(0xFFC8CFD9),
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),

                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 11,
                          vertical: 7,
                        ),

                        decoration: BoxDecoration(
                          color: const Color(0xFF5CC56B),
                          borderRadius: BorderRadius.circular(20),
                        ),

                        child: const Text(
                          'ON ROUTE',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 22),

                  // ETA
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),

                    decoration: BoxDecoration(
                      color: const Color(0xFF27364A),
                      borderRadius: BorderRadius.circular(19),
                    ),

                    child: Row(
                      children: [

                        const Icon(
                          Icons.schedule_rounded,
                          color: AppTheme.yellow,
                          size: 29,
                        ),

                        const SizedBox(width: 13),

                        const Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [

                            Text(
                              'Estimated arrival',
                              style: TextStyle(
                                color: Color(0xFFBFC7D3),
                                fontSize: 12,
                              ),
                            ),

                            SizedBox(height: 2),

                            Text(
                              '8 mins',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 21,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            // --------------------------------------------------
            // LIVE LOCATION
            // --------------------------------------------------

            const Text(
              'Live Location',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.w800,
                color: AppTheme.navy,
              ),
            ),

            const SizedBox(height: 14),

            Container(
              width: double.infinity,
              height: 240,

              decoration: BoxDecoration(
                color: AppTheme.lightYellow,
                borderRadius: BorderRadius.circular(28),
                border: Border.all(
                  color: AppTheme.border,
                  width: 1.5,
                ),
              ),

              child: Stack(
                children: [

                  // Simple map-like background
                  Positioned.fill(
                    child: CustomPaint(
                      painter: RoutePainter(),
                    ),
                  ),

                  // Map label
                  Positioned(
                    top: 18,
                    left: 18,

                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 13,
                        vertical: 8,
                      ),

                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                      ),

                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [

                          Icon(
                            Icons.location_on_rounded,
                            color: AppTheme.yellow,
                            size: 18,
                          ),

                          SizedBox(width: 5),

                          Text(
                            'Live bus location',
                            style: TextStyle(
                              color: AppTheme.navy,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Bus marker
                  Center(
                    child: Container(
                      width: 62,
                      height: 62,

                      decoration: BoxDecoration(
                        color: AppTheme.yellow,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.15),
                            blurRadius: 12,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),

                      child: const Icon(
                        Icons.directions_bus_rounded,
                        color: AppTheme.navy,
                        size: 32,
                      ),
                    ),
                  ),

                  // Temporary label
                  Positioned(
                    bottom: 16,
                    right: 16,

                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),

                      decoration: BoxDecoration(
                        color: AppTheme.navy,
                        borderRadius: BorderRadius.circular(14),
                      ),

                      child: const Text(
                        'GPS location',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            // --------------------------------------------------
            // ROUTE PROGRESS
            // --------------------------------------------------

            const Text(
              'Route Progress',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.w800,
                color: AppTheme.navy,
              ),
            ),

            const SizedBox(height: 16),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(26),
                border: Border.all(
                  color: AppTheme.border,
                  width: 1.3,
                ),
              ),

              child: Column(
                children: [

                  _routeStop(
                    icon: Icons.check_circle_rounded,
                    title: 'College Campus',
                    subtitle: 'Bus departed',
                    isCompleted: true,
                    isLast: false,
                  ),

                  _routeStop(
                    icon: Icons.location_on_rounded,
                    title: 'Main Gate',
                    subtitle: 'Next stop • 8 mins',
                    isCompleted: false,
                    isLast: false,
                  ),

                  _routeStop(
                    icon: Icons.radio_button_unchecked,
                    title: 'Hostel Road',
                    subtitle: 'After Main Gate',
                    isCompleted: false,
                    isLast: true,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // --------------------------------------------------
            // CURRENT STOP
            // --------------------------------------------------

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: AppTheme.lightYellow,
                borderRadius: BorderRadius.circular(25),
              ),

              child: Row(
                children: [

                  Container(
                    width: 55,
                    height: 55,

                    decoration: BoxDecoration(
                      color: AppTheme.yellow,
                      borderRadius: BorderRadius.circular(17),
                    ),

                    child: const Icon(
                      Icons.location_on_rounded,
                      color: AppTheme.navy,
                      size: 29,
                    ),
                  ),

                  const SizedBox(width: 14),

                  const Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [

                        Text(
                          'Next Stop',
                          style: TextStyle(
                            color: AppTheme.grey,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),

                        SizedBox(height: 3),

                        Text(
                          'Main Gate',
                          style: TextStyle(
                            color: AppTheme.navy,
                            fontSize: 19,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Text(
                    '8 min',
                    style: TextStyle(
                      color: AppTheme.navy,
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // --------------------------------------------------
            // INFO
            // --------------------------------------------------

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const Icon(
                  Icons.info_outline_rounded,
                  color: AppTheme.grey,
                  size: 19,
                ),

                const SizedBox(width: 8),

                const Expanded(
                  child: Text(
                    'Live location and arrival time will be connected to the driver and GPS system.',
                    style: TextStyle(
                      color: AppTheme.grey,
                      fontSize: 12,
                      height: 1.5,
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

  // ==========================================================
  // ROUTE STOP
  // ==========================================================

  static Widget _routeStop({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool isCompleted,
    required bool isLast,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Column(
          children: [

            Icon(
              icon,
              color: isCompleted
                  ? const Color(0xFF5CC56B)
                  : AppTheme.yellow,
              size: 27,
            ),

            if (!isLast)
              Container(
                width: 2,
                height: 42,
                color: AppTheme.border,
              ),
          ],
        ),

        const SizedBox(width: 14),

        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [

                Text(
                  title,
                  style: const TextStyle(
                    color: AppTheme.navy,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  subtitle,
                  style: const TextStyle(
                    color: AppTheme.grey,
                    fontSize: 12,
                  ),
                ),

                if (!isLast)
                  const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ============================================================
// SIMPLE ROUTE PAINTER
// ============================================================

class RoutePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final roadPaint = Paint()
      ..color = const Color(0xFFE4D5A7)
      ..strokeWidth = 18
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final routePaint = Paint()
      ..color = const Color(0xFFFFBF1F)
      ..strokeWidth = 5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final roadPath = Path();

    roadPath.moveTo(
      size.width * 0.05,
      size.height * 0.78,
    );

    roadPath.quadraticBezierTo(
      size.width * 0.25,
      size.height * 0.15,
      size.width * 0.52,
      size.height * 0.52,
    );

    roadPath.quadraticBezierTo(
      size.width * 0.75,
      size.height * 0.85,
      size.width * 0.95,
      size.height * 0.25,
    );

    canvas.drawPath(roadPath, roadPaint);
    canvas.drawPath(roadPath, routePaint);

    // Small location points
    final pointPaint = Paint()
      ..color = const Color(0xFF142235)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(
      Offset(
        size.width * 0.18,
        size.height * 0.48,
      ),
      7,
      pointPaint,
    );

    canvas.drawCircle(
      Offset(
        size.width * 0.78,
        size.height * 0.62,
      ),
      7,
      pointPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}