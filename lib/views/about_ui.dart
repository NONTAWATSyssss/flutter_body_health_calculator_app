import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

class AboutUi extends StatelessWidget {
  const AboutUi({super.key, required this.onBmi, required this.onBmr});

  final VoidCallback onBmi;
  final VoidCallback onBmr;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return LayoutBuilder(builder: (context, viewport) {
      return SingleChildScrollView(
          child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: viewport.maxHeight),
        child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 900),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(28),
                              gradient: const LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  Color(0xff89381d),
                                  Color(0xffae4824),
                                  Color(0xffce6a36)
                                ],
                              ),
                            ),
                            child: LayoutBuilder(builder: (context, bounds) {
                              final wide = bounds.maxWidth >= 580;
                              final title = Text('เครื่องคำนวณ\nสุขภาพร่างกาย',
                                  textAlign:
                                      wide ? TextAlign.start : TextAlign.center,
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: wide ? 44 : 30,
                                      height: 1.25,
                                      fontWeight: FontWeight.w600));
                              final art = HealthArtwork(size: wide ? 198 : 110);
                              return Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: wide ? 44 : 20,
                                    vertical: wide ? 32 : 20),
                                child: wide
                                    ? Row(
                                        children: [Expanded(child: title), art])
                                    : Column(children: [
                                        art,
                                        const SizedBox(height: 12),
                                        title
                                      ]),
                              );
                            }),
                          ),
                          const SizedBox(height: 26),
                          Text('เลือกเครื่องคำนวณ',
                              style: theme.textTheme.titleLarge
                                  ?.copyWith(fontWeight: FontWeight.w600)),
                          const SizedBox(height: 12),
                          LayoutBuilder(builder: (context, bounds) {
                            final bmi = _ToolCard(
                                metric: 'BMI',
                                title: 'ดัชนีมวลกาย',
                                detail: 'ประเมินน้ำหนักเทียบกับส่วนสูง',
                                image: 'assets/images/bmi.png',
                                tint: const Color(0xffe5f1e9),
                                onTap: onBmi);
                            final bmr = _ToolCard(
                                metric: 'BMR',
                                title: 'พลังงานพื้นฐาน',
                                detail: 'ดูพลังงานที่ร่างกายใช้ขณะพัก',
                                image: 'assets/images/bmr.png',
                                tint: const Color(0xffffe9dc),
                                onTap: onBmr);
                            return bounds.maxWidth >= 700
                                ? Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                        Expanded(child: bmi),
                                        const SizedBox(width: 16),
                                        Expanded(child: bmr)
                                      ])
                                : Column(children: [
                                    bmi,
                                    const SizedBox(height: 10),
                                    bmr
                                  ]);
                          }),
                        ],
                      ),
                    ),
                  )),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    Image.network(
                        'https://upload.wikimedia.org/wikipedia/commons/4/47/Logosau-02.png',
                        width: 36,
                        height: 36,
                        fit: BoxFit.contain,
                        semanticLabel: 'มหาวิทยาลัยเอเชียอาคเนย์',
                        errorBuilder: (context, error, stackTrace) =>
                            const SizedBox.square(
                                dimension: 36,
                                child: Center(
                                    child: Text('SAU',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold))))),
                    const SizedBox(height: 6),
                    Text(
                        '© 2026 SAU. All rights reserved.\nCreated by SAU Software Dev Team',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant)),
                  ]),
                ),
              ),
            ]),
      ));
    });
  }
}

class _ToolCard extends StatelessWidget {
  const _ToolCard(
      {required this.metric,
      required this.title,
      required this.detail,
      required this.image,
      required this.tint,
      required this.onTap});
  final String metric, title, detail, image;
  final Color tint;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: theme.colorScheme.surface,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: theme.dividerColor)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(children: [
              Container(
                  width: 52,
                  height: 60,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      color: tint, borderRadius: BorderRadius.circular(14)),
                  child: Image.asset(image, excludeFromSemantics: true)),
              const SizedBox(width: 14),
              Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                    Text('$metric · $title',
                        style: theme.textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 3),
                    Text(detail,
                        style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant)),
                  ])),
              const SizedBox(width: 8),
              Icon(Icons.arrow_forward_rounded,
                  size: 20, color: theme.colorScheme.primary),
            ]),
          )),
    );
  }
}

class HealthArtwork extends StatelessWidget {
  const HealthArtwork({super.key, required this.size});
  final double size;
  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
        dimension: size,
        child: CustomPaint(
          painter: const _DialPainter(),
          child: Center(
              child: Image.asset('assets/images/logo.png',
                  width: size * .50, excludeFromSemantics: true)),
        ));
  }
}

class _DialPainter extends CustomPainter {
  const _DialPainter();
  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.shortestSide * .49;
    final line = Paint()
      ..color = const Color(0x75fff1dc)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    canvas.drawCircle(center, radius, line);
    for (int tick = 0; tick < 60; tick++) {
      final angle = math.pi * tick / 30;
      final direction = Offset(math.cos(angle), math.sin(angle));
      canvas.drawLine(
          center + direction * (radius * (tick % 5 == 0 ? .87 : .94)),
          center + direction * radius,
          line);
    }
    canvas.drawCircle(
        center, radius * .78, Paint()..color = const Color(0xffffe5be));
  }

  @override
  bool shouldRepaint(_DialPainter oldDelegate) => false;
}
