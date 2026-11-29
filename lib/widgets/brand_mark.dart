import 'package:flutter/material.dart';

/// The ReemGym mark: an R whose crossbar is a loaded barbell, with a
/// leaf-shaped counter as a nod to nutrition.
///
/// The outline is the same artwork as the launcher icon
/// (assets/brand/icon.svg), drawn on a 1024 grid, so the two always match.
class ReemMark extends StatelessWidget {
  const ReemMark({super.key, this.size = 40, this.color, this.gradient});

  final double size;

  /// Solid fill. Defaults to the current icon colour.
  final Color? color;

  /// Gradient fill; takes precedence over [color].
  final Gradient? gradient;

  /// The launcher icon's fill: bright lime on the forest tile.
  static const brandGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFD8FF73), Color(0xFFB5F25C)],
  );

  @override
  Widget build(BuildContext context) {
    final c = color ?? IconTheme.of(context).color ?? Colors.black;
    return Semantics(
      label: 'ReemGym',
      image: true,
      child: SizedBox.square(
        dimension: size,
        child: CustomPaint(painter: _ReemMarkPainter(c, gradient)),
      ),
    );
  }
}

/// Outline on the 1024 grid: the glyph, then its counter (even-odd fill).
const _outline =
    'M328.7 430.6 L327.5 421.0 L325.0 411.7 L322.5 405.8 L320.3 401.5 L314.9 '
    '393.5 L308.5 386.4 L301.0 380.2 L297.0 377.6 L291.3 374.6 L282.3 371.1 '
    'L272.9 369.0 L266.5 368.4 L261.7 368.3 L252.1 369.3 L242.8 371.6 L233.9 '
    '375.3 L225.6 380.2 L220.5 384.2 L217.0 387.5 L210.7 394.8 L206.3 401.5 '
    'L202.8 408.7 L200.2 416.3 L198.5 424.2 L197.8 432.2 L197.8 476.2 L193.5 '
    '478.7 L189.1 482.2 L185.7 485.6 L182.6 489.6 L180.2 493.8 L178.0 499.0 '
    'L176.7 503.9 L176.1 509.5 L176.1 515.5 L177.0 521.2 L178.7 526.8 L181.2 '
    '532.0 L184.4 536.9 L188.4 541.2 L192.9 544.9 L197.8 547.8 L197.9 593.4 '
    'L198.5 599.8 L200.2 607.7 L202.2 613.8 L204.8 619.7 L208.0 625.2 L211.7 '
    '630.5 L215.9 635.4 L220.5 639.8 L225.6 643.8 L231.0 647.2 L236.8 650.1 '
    'L244.3 652.9 L250.5 654.4 L256.9 655.4 L263.3 655.7 L269.7 655.4 L276.1 '
    '654.4 L282.3 652.9 L289.8 650.1 L295.6 647.2 L301.0 643.8 L306.1 639.8 '
    'L310.7 635.4 L315.9 629.2 L319.5 623.9 L322.5 618.2 L325.0 612.3 L326.4 '
    '607.7 L327.5 603.0 L328.5 596.6 L328.8 590.2 L328.8 552.0 L362.3 552.0 '
    'L366.3 552.7 L370.0 554.3 L373.1 556.8 L375.6 560.0 L377.2 563.6 L377.9 '
    '567.6 L377.9 694.4 L378.2 699.1 L378.9 703.1 L380.6 708.7 L383.1 713.9 '
    'L386.3 718.8 L390.3 723.1 L394.8 726.8 L399.8 729.7 L405.2 731.9 L410.8 '
    '733.3 L418.3 733.9 L425.2 733.3 L432.5 731.3 L438.8 728.2 L444.9 723.7 '
    'L449.5 718.8 L453.3 712.9 L456.2 705.9 L457.5 700.3 L457.9 695.2 L458.0 '
    '567.2 L458.9 562.9 L460.7 559.3 L463.3 556.3 L467.0 553.8 L470.3 552.5 '
    'L473.5 552.0 L500.1 552.1 L503.3 552.7 L506.3 554.0 L508.6 555.5 L511.0 '
    '557.7 L513.4 561.4 L583.5 710.7 L586.2 715.6 L589.2 719.6 L593.2 723.8 '
    'L597.2 726.9 L602.2 729.8 L606.8 731.7 L612.4 733.2 L618.2 733.9 L623.2 '
    '733.8 L630.9 732.4 L638.2 729.5 L644.8 725.2 L650.3 719.8 L654.8 713.3 '
    'L657.7 707.0 L659.5 699.4 L659.8 691.5 L658.8 684.7 L656.3 677.4 L607.7 '
    '573.9 L606.8 569.6 L607.2 564.8 L608.9 560.3 L611.9 556.5 L614.1 554.8 '
    'L616.9 553.3 L619.6 552.4 L622.3 552.0 L695.2 552.0 L695.2 591.8 L696.2 '
    '601.4 L697.6 607.7 L700.2 615.3 L703.7 622.5 L708.1 629.2 L713.3 635.4 '
    'L720.4 641.8 L728.4 647.2 L735.6 650.7 L743.2 653.3 L752.7 655.2 L760.7 '
    '655.7 L770.3 655.0 L778.2 653.3 L784.3 651.3 L791.6 648.0 L797.1 644.7 '
    'L803.5 639.8 L808.1 635.4 L813.3 629.2 L817.7 622.5 L820.6 616.8 L822.9 '
    '610.8 L824.6 604.6 L825.7 598.2 L826.2 590.2 L826.2 547.8 L830.3 545.4 '
    'L834.2 542.5 L837.2 539.7 L840.3 535.9 L842.8 532.0 L844.9 527.7 L846.3 '
    '523.8 L847.4 519.1 L848.0 512.5 L847.6 505.8 L846.3 500.0 L843.8 493.8 '
    'L840.7 488.7 L836.5 483.6 L831.9 479.7 L826.2 476.2 L826.1 430.6 L824.9 '
    '421.0 L822.3 411.7 L818.4 402.9 L816.0 398.8 L812.3 393.5 L808.1 388.6 '
    'L804.7 385.3 L797.1 379.3 L788.7 374.6 L781.2 371.6 L771.9 369.3 L762.3 '
    '368.3 L752.7 368.8 L743.2 370.7 L734.2 373.9 L725.7 378.5 L720.4 382.2 '
    'L716.7 385.3 L712.2 389.8 L709.1 393.5 L706.2 397.4 L702.9 402.9 L700.2 '
    '408.7 L698.5 413.2 L696.5 421.0 L695.3 430.6 L695.2 472.0 L659.4 472.0 '
    'L655.1 471.3 L651.4 469.7 L648.3 467.2 L645.8 464.0 L644.1 460.0 L643.5 '
    '456.4 L643.1 435.5 L641.7 423.1 L638.7 408.1 L634.1 393.3 L629.8 382.6 '
    'L623.4 369.9 L616.9 359.2 L610.0 349.9 L600.6 339.0 L589.6 328.4 L579.8 '
    '320.6 L567.1 312.1 L554.3 305.3 L540.2 299.4 L528.2 295.6 L513.4 292.3 '
    'L501.9 290.8 L490.4 290.1 L415.6 290.1 L409.8 290.8 L404.2 292.4 L398.9 '
    '294.7 L393.8 297.9 L388.1 303.2 L385.6 306.2 L383.1 310.1 L379.9 317.1 '
    'L378.8 321.1 L378.2 324.9 L377.9 329.7 L377.9 456.0 L377.6 458.8 L376.9 '
    '461.1 L376.0 463.3 L374.4 465.7 L372.2 468.0 L369.6 469.9 L366.7 471.2 '
    'L363.9 471.8 L328.8 472.0Z M458.0 385.7 L458.8 381.4 L460.5 377.7 L463.3 '
    '374.4 L466.6 372.1 L469.6 370.8 L472.7 370.2 L487.1 370.1 L493.0 370.4 '
    'L500.0 371.2 L505.9 372.5 L512.5 374.5 L518.1 376.7 L523.4 379.3 L529.2 '
    '382.8 L534.2 386.4 L538.5 390.0 L542.5 393.9 L546.2 398.2 L549.6 402.6 '
    'L552.6 407.4 L555.3 412.3 L557.7 417.4 L559.6 422.7 L561.2 428.3 L562.6 '
    '435.0 L563.2 440.8 L563.4 446.4 L563.2 458.4 L562.0 462.2 L560.0 465.7 '
    'L557.8 468.0 L555.5 469.7 L552.6 471.0 L549.5 471.8 L532.6 472.0 L523.5 '
    '471.2 L514.1 469.3 L504.8 466.0 L495.4 461.3 L487.2 455.7 L480.1 449.4 '
    'L473.2 441.4 L467.9 433.4 L463.8 425.0 L460.7 416.1 L458.8 406.9 L458.0 '
    '399.0Z ';

/// Artwork bounds on the 1024 grid.
const _artLeft = 176.1, _artRight = 848.0, _artTop = 290.1, _artBottom = 733.9;

final Path _markPath = _parse(_outline);

Path _parse(String d) {
  final path = Path()..fillType = PathFillType.evenOdd;
  final tokens = RegExp(r'[MLZ]|-?\d+(?:\.\d+)?').allMatches(d).toList();
  var cmd = 'M';
  for (var i = 0; i < tokens.length; i++) {
    final t = tokens[i].group(0)!;
    if (t == 'M' || t == 'L') {
      cmd = t;
      continue;
    }
    if (t == 'Z') {
      path.close();
      continue;
    }
    final x = double.parse(t);
    final y = double.parse(tokens[++i].group(0)!);
    cmd == 'M' ? path.moveTo(x, y) : path.lineTo(x, y);
    cmd = 'L';
  }
  return path;
}

class _ReemMarkPainter extends CustomPainter {
  _ReemMarkPainter(this.color, this.gradient);

  final Color color;
  final Gradient? gradient;

  @override
  void paint(Canvas canvas, Size size) {
    // The artwork spans 88% of the box width, centred.
    const w = _artRight - _artLeft;
    final s = size.shortestSide * 0.88 / w;
    canvas.save();
    canvas.translate(size.width / 2, size.height / 2);
    canvas.scale(s);
    canvas.translate(-(_artLeft + _artRight) / 2, -(_artTop + _artBottom) / 2);
    final paint = Paint()..color = color;
    if (gradient != null) {
      paint.shader = gradient!.createShader(
        const Rect.fromLTRB(_artLeft, _artTop, _artRight, _artBottom),
      );
    }
    canvas.drawPath(_markPath, paint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(_ReemMarkPainter old) =>
      old.color != color || old.gradient != gradient;
}
