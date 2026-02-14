import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [
          const _Bg(),
          Positioned.fill(child: CustomPaint(painter: _Waves())),
          SafeArea(
            child: Column(
              children: [
                const Spacer(flex: 2),

                // Logo
                Transform.translate(
                  offset: const Offset(0, 6),
                  child: SizedBox(
                    height: size.height * 0.70,
                    child: FittedBox(
                      fit: BoxFit.contain,
                      child: Image.asset("assets/logo.jfif"),
                    ),
                  ),
                ),

                // Title + Subtitle
                Transform.translate(
                  offset: const Offset(0, -100),
                  child: Column(
                    children: [
                      RichText(
                        text: const TextSpan(
                          style: TextStyle(
                            fontSize: 44,
                            fontWeight: FontWeight.w900,
                            letterSpacing: -0.8,
                            height: 0.95,
                          ),
                          children: [
                            TextSpan(
                              text: "Smart",
                              style: TextStyle(
                                color: Color.fromARGB(255, 5, 45, 156),
                              ),
                            ),
                            TextSpan(
                              text: "Stay",
                              style: TextStyle(
                                color: Color.fromARGB(255, 220, 22, 22),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 46),
                        child: Text(
                          "Trouver un logement étudiant en Tunisie",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            height: 1.25,
                            color: Color(0xFF64748B),
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const Spacer(flex: 3),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 46),
                  child: SizedBox(
                    width: double.infinity,
                    height: 58,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(40),
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Color.fromARGB(255, 0, 46, 146),
                            Color(0xFF3B82F6),
                          ],
                        ),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x332563EB),
                            blurRadius: 22,
                            offset: Offset(0, 10),
                          ),
                        ],
                      ),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(40),
                          ),
                        ),
                        onPressed: () {
                          // Navigator.pushNamed(context, '/login');
                        },
                        child: const Text(
                          "Commencer",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                            letterSpacing: 0.4,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 80),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Bg extends StatelessWidget {
  const _Bg();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFF8FAFF), Color(0xFFEEF4FF), Color(0xFFE6EEFF)],
        ),
      ),
    );
  }
}

class _Waves extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p1 = Paint()..color = const Color(0xFF2563EB).withOpacity(0.05);
    final p2 = Paint()..color = const Color(0xFF3B82F6).withOpacity(0.08);
    final p3 = Paint()..color = const Color(0xFF93C5FD).withOpacity(0.12);

    final pathTop = Path()
      ..moveTo(0, size.height * 0.18)
      ..cubicTo(
        size.width * 0.28,
        size.height * 0.12,
        size.width * 0.60,
        size.height * 0.24,
        size.width,
        size.height * 0.16,
      )
      ..lineTo(size.width, 0)
      ..lineTo(0, 0)
      ..close();
    canvas.drawPath(pathTop, p1);

    final pathMid = Path()
      ..moveTo(0, size.height * 0.55)
      ..cubicTo(
        size.width * 0.28,
        size.height * 0.48,
        size.width * 0.62,
        size.height * 0.62,
        size.width,
        size.height * 0.54,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(pathMid, p2);

    final pathBottom = Path()
      ..moveTo(0, size.height * 0.78)
      ..cubicTo(
        size.width * 0.30,
        size.height * 0.92,
        size.width * 0.72,
        size.height * 0.70,
        size.width,
        size.height * 0.86,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(pathBottom, p3);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
