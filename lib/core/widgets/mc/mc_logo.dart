import 'package:flutter/material.dart';
import 'package:image_multi_type/image_multi_type.dart';
import 'package:mms/core/theme/mc_colors.dart';
import 'package:mms/generated/assets.dart';

/// Where a logo sits, which picks its colours.
enum McLogoOn { surface, hero }

/// The full MeetCore logo (mark + wordmark) for the current theme.
class McLogo extends StatelessWidget {
  const McLogo({super.key, this.width = 160, this.on = McLogoOn.surface});

  final double width;
  final McLogoOn on;

  @override
  Widget build(BuildContext context) {
    final asset = on == McLogoOn.hero
        ? Assets.iconsMeetcoreLogoHero
        : context.mc.isDark
            ? Assets.iconsMeetcoreLogoDark
            : Assets.iconsMeetcoreLogoLight;
    return ImageMultiType(url: asset, width: width, height: width * 205.11 / 211.23);
  }
}

enum _Tone { t, d, s }

/// The 14 triangles of the mark, in the design's viewBox (28 6 158 144), with
/// the wave order: the core first, then the wings from top to bottom.
const _triangles = <(_Tone, int, List<double>)>[
  (_Tone.t, 0, [71.3, 97.68, 104.78, 78.35, 71.3, 59.03]),
  (_Tone.t, 3, [71.3, 102.6, 104.78, 121.93, 104.78, 83.27]),
  (_Tone.t, 2, [109.24, 83.27, 109.24, 121.93, 142.71, 102.6]),
  (_Tone.t, 1, [142.71, 59.03, 109.24, 78.35, 142.71, 97.68]),
  (_Tone.t, 5, [147.2, 54.47, 180.68, 35.14, 180.68, 73.8]),
  (_Tone.d, 7, [147.2, 102.24, 180.68, 82.91, 180.68, 121.57]),
  (_Tone.t, 6, [180.68, 78.35, 147.2, 97.68, 147.2, 59.03]),
  (_Tone.s, 4, [180.68, 30.58, 147.2, 49.91, 147.2, 11.26]),
  (_Tone.d, 8, [180.68, 126.4, 147.2, 145.73, 147.2, 107.07]),
  (_Tone.t, 5, [66.85, 54.47, 33.37, 35.14, 33.37, 73.8]),
  (_Tone.d, 7, [66.85, 102.24, 33.37, 82.91, 33.37, 121.57]),
  (_Tone.t, 6, [33.37, 78.35, 66.85, 97.68, 66.85, 59.03]),
  (_Tone.s, 4, [33.37, 30.58, 66.85, 49.91, 66.85, 11.26]),
  (_Tone.d, 8, [33.37, 126.4, 66.85, 107.07, 66.85, 145.73]),
];

const _viewLeft = 28.0, _viewTop = 6.0, _viewWidth = 158.0, _viewHeight = 144.0;

/// The logo mark. Still by default; [animate] runs the loading wave: each
/// triangle grows from 55 % and lights up, 90 ms after the one before it,
/// in a 1.8 s loop. It is the only animation in the app that repeats.
class McLogoMark extends StatefulWidget {
  const McLogoMark({
    super.key,
    this.size = 48,
    this.animate = false,
    this.on = McLogoOn.surface,
    this.color,
  });

  /// Width; the height follows the mark's ratio.
  final double size;
  final bool animate;
  final McLogoOn on;

  /// One colour for every triangle (inside buttons).
  final Color? color;

  @override
  State<McLogoMark> createState() => _McLogoMarkState();
}

class _McLogoMarkState extends State<McLogoMark> with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 1800));

  @override
  void initState() {
    super.initState();
    if (widget.animate) _controller.repeat();
  }

  @override
  void didUpdateWidget(covariant McLogoMark oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.animate && !_controller.isAnimating) {
      _controller.repeat();
    } else if (!widget.animate && _controller.isAnimating) {
      _controller.stop();
      _controller.value = 0;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final hero = widget.on == McLogoOn.hero;
    final colors = {
      _Tone.t: widget.color ?? (hero ? McColors.heroLogoT : c.logoT),
      _Tone.d: widget.color ?? (hero ? McColors.heroLogoD : c.logoD),
      _Tone.s: widget.color ?? (hero ? McColors.heroLogoS : c.logoS),
    };
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    return RepaintBoundary(
      child: SizedBox(
        width: widget.size,
        height: widget.size * _viewHeight / _viewWidth,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (_, _) => CustomPaint(
            painter: _MarkPainter(
              colors: colors,
              time: widget.animate && !reduceMotion ? _controller.value : null,
            ),
          ),
        ),
      ),
    );
  }
}

class _MarkPainter extends CustomPainter {
  _MarkPainter({required this.colors, required this.time});

  final Map<_Tone, Color> colors;

  /// Loop position 0..1, or null when still.
  final double? time;

  static const _curve = Cubic(.4, 0, .2, 1);

  /// The design's `mcTri` keyframes: dim and small at 0 %/100 %, full from
  /// 28 % to 62 %.
  static double _wave(double p) {
    if (p < .28) return _curve.transform(p / .28);
    if (p <= .62) return 1;
    return 1 - _curve.transform((p - .62) / .38);
  }

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / _viewWidth;
    for (final (tone, order, pts) in _triangles) {
      var opacity = 1.0, grow = 1.0;
      if (time != null) {
        final delay = order * 90 / 1800;
        final w = _wave((time! - delay) % 1.0);
        opacity = .16 + .84 * w;
        grow = .55 + .45 * w;
      }
      final points = [
        for (var i = 0; i < 6; i += 2) Offset((pts[i] - _viewLeft) * scale, (pts[i + 1] - _viewTop) * scale),
      ];
      final center = points.reduce((a, b) => a + b) / 3;
      final path = Path()..addPolygon([for (final p in points) center + (p - center) * grow], true);
      canvas.drawPath(path, Paint()..color = colors[tone]!.withValues(alpha: colors[tone]!.a * opacity));
    }
  }

  @override
  bool shouldRepaint(covariant _MarkPainter old) => old.time != time || old.colors != colors;
}

/// The app's loader: the logo wave. Use it wherever something loads.
class McLogoLoader extends StatelessWidget {
  const McLogoLoader({super.key, this.size = 40, this.on = McLogoOn.surface, this.color});

  final double size;
  final McLogoOn on;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: MaterialLocalizations.of(context).refreshIndicatorSemanticLabel,
      child: McLogoMark(size: size, animate: true, on: on, color: color),
    );
  }
}

/// A full-page loader: the mark in a raised rounded tile, centred.
class McPageLoader extends StatelessWidget {
  const McPageLoader({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return Center(
      child: Container(
        width: 104,
        height: 104,
        decoration: BoxDecoration(
          color: c.surf,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: c.line),
          boxShadow: c.shadowLg,
        ),
        alignment: Alignment.center,
        child: const McLogoLoader(size: 56),
      ),
    );
  }
}
