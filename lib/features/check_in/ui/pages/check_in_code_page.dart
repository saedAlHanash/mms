import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_cubit/m_cubit.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/check_in/bloc/check_in_code_cubit/check_in_code_cubit.dart';
import 'package:mms/generated/l10n.dart';
import 'package:qr_flutter/qr_flutter.dart';

/// Full-screen hall QR for the secretary's tablet ("Show QR" on the
/// meeting). Attendees scan it to check in, or type its six digits.
class CheckInCodePage extends StatelessWidget {
  const CheckInCodePage({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    return Scaffold(
      backgroundColor: c.surface,
      appBar: DsTopBar(title: s.ciCodeTitleQr, background: c.surface),
      body: BlocBuilder<CheckInCodeCubit, CheckInCodeInitial>(
        builder: (context, state) {
          final code = state.result;

          if (code.isEmpty) {
            if (state.statuses == CubitStatuses.error) {
              return Center(
                child: DsEmptyState(
                  icon: Symbols.qr_code_2_rounded,
                  neutral: true,
                  title: s.checkInCodeUnavailable,
                  message: state.error.isEmpty ? null : state.error,
                  action: DsButton.secondary(
                    label: s.retry,
                    small: true,
                    expand: false,
                    onPressed: context.read<CheckInCodeCubit>().getData,
                  ),
                ),
              );
            }
            return const Center(child: DsSkeleton(width: 260, height: 260, radius: 24));
          }

          return LayoutBuilder(
            builder: (context, constraints) {
              // As large as fits, leaving room for the digits and the timer.
              final side =
                  (constraints.maxWidth < constraints.maxHeight - 220
                          ? constraints.maxWidth
                          : constraints.maxHeight - 220)
                      .clamp(180.0, 640.0) *
                  0.8;

              return Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        s.checkInCodeHint,
                        textAlign: TextAlign.center,
                        style: DsText.body.copyWith(color: c.muted),
                      ),
                      const SizedBox(height: 20),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: c.surface,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: c.line),
                        ),
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 250),
                          child: QrImageView(
                            key: ValueKey(code.code),
                            data: code.qrData,
                            size: side,
                            padding: EdgeInsets.zero,
                            backgroundColor: c.surface,
                            eyeStyle: QrEyeStyle(eyeShape: QrEyeShape.square, color: c.ink),
                            dataModuleStyle: QrDataModuleStyle(dataModuleShape: QrDataModuleShape.square, color: c.ink),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        code.code.length == 6 ? '${code.code.substring(0, 3)} ${code.code.substring(3)}' : code.code,
                        textDirection: TextDirection.ltr,
                        style: DsText.big.copyWith(color: c.ink, fontFeatures: DsText.tabular),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: side,
                        child: _Countdown(
                          key: ValueKey(state.fetchedAt),
                          secondsLeft: code.secondsLeft,
                          period: code.periodSeconds,
                          since: state.fetchedAt,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

/// Bar and "New code in 12 s", ticking locally until the next fetch.
class _Countdown extends StatefulWidget {
  const _Countdown({super.key, required this.secondsLeft, required this.period, required this.since});

  final int secondsLeft;
  final int period;
  final DateTime since;

  @override
  State<_Countdown> createState() => _CountdownState();
}

class _CountdownState extends State<_Countdown> {
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(milliseconds: 250), (_) => setState(() {}));
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final passed = DateTime.now().difference(widget.since).inMilliseconds / 1000;
    final left = (widget.secondsLeft - passed).clamp(0.0, widget.period.toDouble());
    final period = widget.period <= 0 ? 20 : widget.period;

    return Column(
      children: [
        DsProgressTrack(value: left / period),
        const SizedBox(height: 8),
        Text(S.of(context).checkInCodeNext(left.ceil()), style: DsText.sub.copyWith(color: c.muted)),
      ],
    );
  }
}
