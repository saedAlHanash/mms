import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:m_cubit/m_cubit.dart';
import 'package:mms/core/app/app_provider.dart';
import 'package:mms/core/util/snack_bar_message.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/check_in/bloc/check_in_cubit/check_in_cubit.dart';
import 'package:mms/features/check_in/data/response/check_in_response.dart';
import 'package:mms/features/home/ui/widgets/home_data.dart';
import 'package:mms/features/meetings/ui/widgets/meeting_view.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

/// Hall check-in (N19): scan the QR on the room's screen, or type its six
/// digits; then "You're checked in". Pops `true` once the arrival is recorded.
class CheckInPage extends StatefulWidget {
  const CheckInPage({super.key, required this.meetingId});

  final String meetingId;

  /// Off in widget tests, where there is no camera.
  @visibleForTesting
  static bool useCamera = true;

  @override
  State<CheckInPage> createState() => _CheckInPageState();
}

class _CheckInPageState extends State<CheckInPage> {
  late final MobileScannerController? _scanner = CheckInPage.useCamera
      ? MobileScannerController(formats: const [BarcodeFormat.qrCode], detectionSpeed: DetectionSpeed.noDuplicates)
      : null;

  final _codeController = TextEditingController();

  String _code = '';

  /// Typing the code instead of scanning it.
  bool _typing = false;

  CheckInCubit get _cubit => context.read<CheckInCubit>();

  @override
  void dispose() {
    _scanner?.dispose();
    _codeController.dispose();
    super.dispose();
  }

  void _onDetect(BarcodeCapture capture) {
    if (_cubit.state.statuses == CubitStatuses.loading || !_cubit.state.result.isEmpty) return;

    for (final barcode in capture.barcodes) {
      final parsed = parseCheckInQr(barcode.rawValue ?? '');
      if (parsed == null) continue;

      if (parsed.meetingId.isNotEmpty && parsed.meetingId != widget.meetingId) {
        NoteMessage.showErrorSnackBar(message: S.of(context).checkInOtherMeeting, context: context);
        return;
      }
      _cubit.scan(meetingId: widget.meetingId, code: parsed.code);
      return;
    }
  }

  void _submitCode() {
    if (_code.length != 6) return;
    FocusScope.of(context).unfocus();
    _cubit.scan(meetingId: widget.meetingId, code: _code);
  }

  void _setTyping(bool typing) {
    setState(() => _typing = typing);
    typing ? _scanner?.stop() : _scanner?.start();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    return Scaffold(
      backgroundColor: c.surface,
      appBar: DsTopBar(
        title: s.mgCheckIn,
        background: c.surface,
        leading: DsIconButton(
          icon: Symbols.close_rounded,
          tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        actions: const [SizedBox(width: 44)],
      ),
      body: BlocConsumer<CheckInCubit, CheckInInitial>(
        listenWhen: (p, c) => p.statuses != c.statuses,
        listener: (context, state) {
          // Recorded: the camera isn't needed any more.
          if (state.statuses == CubitStatuses.done) _scanner?.stop();
          // Rejected: start the typed code again.
          if (state.statuses == CubitStatuses.error) {
            _codeController.clear();
            setState(() => _code = '');
          }
        },
        builder: (context, state) {
          if (!state.result.isEmpty) return _Done(result: state.result, meetingId: widget.meetingId);
          return _typing ? _codeView(context, state) : _scanView(context, state);
        },
      ),
    );
  }

  Widget _scanView(BuildContext context, CheckInInitial state) {
    final c = context.ds;
    final s = S.of(context);
    final meeting = AppProvider.getCurrentMeeting;
    final place = meeting.id == widget.meetingId ? meetingPlace(meeting) : '';
    return LayoutBuilder(
      builder: (context, box) => SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: box.maxHeight - 48),
          child: IntrinsicHeight(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Semantics(
                  header: true,
                  child: Text(
                    s.ciScanTitle,
                    textAlign: TextAlign.center,
                    style: DsText.screenTitle.copyWith(fontSize: 22, color: c.ink),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  s.ciScanSub,
                  textAlign: TextAlign.center,
                  style: DsText.body.copyWith(color: c.muted),
                ),
                const SizedBox(height: 24),
                Center(
                  child: _Viewfinder(
                    label: s.ciCamera,
                    loading: state.loading,
                    child: _scanner == null
                        ? null
                        : MobileScanner(
                            controller: _scanner,
                            onDetect: _onDetect,
                            errorBuilder: (context, error) => _CameraError(error: error),
                          ),
                  ),
                ),
                if (place.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      DsIcon.small(Symbols.location_on_rounded, color: c.muted),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(place, style: DsText.sub.copyWith(color: c.muted)),
                      ),
                    ],
                  ),
                ],
                const Spacer(),
                const SizedBox(height: 24),
                DsButton.secondary(label: s.ciUseCode, icon: Symbols.pin_rounded, onPressed: () => _setTyping(true)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _codeView(BuildContext context, CheckInInitial state) {
    final c = context.ds;
    final s = S.of(context);
    return LayoutBuilder(
      builder: (context, box) => SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: box.maxHeight - 48),
          child: IntrinsicHeight(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Semantics(
                  header: true,
                  child: Text(s.ciCodeTitle, style: DsText.screenTitle.copyWith(fontSize: 22, color: c.ink)),
                ),
                const SizedBox(height: 6),
                Text(s.ciCodeSub, style: DsText.body.copyWith(color: c.muted)),
                const SizedBox(height: 24),
                DsCodeInput(
                  controller: _codeController,
                  onChanged: (value) => setState(() => _code = value),
                  onCompleted: (value) {
                    _code = value;
                    _submitCode();
                  },
                ),
                const Spacer(),
                const SizedBox(height: 24),
                DsButton(
                  label: s.mgCheckIn,
                  loading: state.loading,
                  onPressed: _code.length == 6 && !state.loading ? _submitCode : null,
                ),
                const SizedBox(height: 12),
                DsButton(
                  label: s.ciUseScan,
                  kind: DsButtonKind.plain,
                  onPressed: state.loading ? null : () => _setTyping(false),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The 260 dark frame with the four teal corners (`.vf`); the camera fills it.
class _Viewfinder extends StatelessWidget {
  const _Viewfinder({required this.label, required this.loading, this.child});

  final String label;
  final bool loading;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    const corner = Color(0xFF5ED6CB);
    const side = BorderSide(color: corner, width: 4);
    Widget mark(AlignmentGeometry at, Border border, BorderRadius radius) => Align(
      alignment: at,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(border: border, borderRadius: radius),
      ),
    );
    return Semantics(
      label: label,
      image: true,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: SizedBox(
          width: 260,
          height: 260,
          child: Stack(
            fit: StackFit.expand,
            children: [
              const ColoredBox(color: Color(0xFF0E1116)),
              child ??
                  const Center(
                    child: DsIcon(Symbols.qr_code_2_rounded, size: 56, color: Color(0x59FFFFFF)),
                  ),
              Padding(
                padding: const EdgeInsets.all(18),
                child: Stack(
                  children: [
                    mark(
                      Alignment.topLeft,
                      const Border(top: side, left: side),
                      const BorderRadius.only(topLeft: Radius.circular(10)),
                    ),
                    mark(
                      Alignment.topRight,
                      const Border(top: side, right: side),
                      const BorderRadius.only(topRight: Radius.circular(10)),
                    ),
                    mark(
                      Alignment.bottomLeft,
                      const Border(bottom: side, left: side),
                      const BorderRadius.only(bottomLeft: Radius.circular(10)),
                    ),
                    mark(
                      Alignment.bottomRight,
                      const Border(bottom: side, right: side),
                      const BorderRadius.only(bottomRight: Radius.circular(10)),
                    ),
                  ],
                ),
              ),
              if (loading)
                const ColoredBox(
                  color: Color(0x800E1116),
                  child: Center(child: CircularProgressIndicator(color: corner)),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// No camera (denied, missing): the code can still be typed in.
class _CameraError extends StatelessWidget {
  const _CameraError({required this.error});

  final MobileScannerException error;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final denied = error.errorCode == MobileScannerErrorCode.permissionDenied;
    return ColoredBox(
      color: const Color(0xFF0E1116),
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const DsIcon(Symbols.no_photography_rounded, size: 36, color: Color(0xB3FFFFFF)),
            const SizedBox(height: 12),
            Text(
              denied ? s.cameraPermissionDenied : s.cameraUnavailable,
              textAlign: TextAlign.center,
              style: DsText.sub.copyWith(color: const Color(0xE6FFFFFF)),
            ),
          ],
        ),
      ),
    );
  }
}

/// "You're checked in": the meeting and the time, then back to the meeting.
class _Done extends StatelessWidget {
  const _Done({required this.result, required this.meetingId});

  final CheckInResult result;
  final String meetingId;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    final meeting = AppProvider.getCurrentMeeting;
    final time = result.attendedAt?.toLocal();
    final place = switch (result.location) {
      CheckInLocation.physical => s.checkInInHall,
      CheckInLocation.online => s.checkInOnline,
      null => '',
    };
    final sub = [
      if (meeting.id == meetingId) meeting.title,
      if (time != null) '\u2066${homeDate(time, 'HH:mm', 'en')}\u2069',
      place,
    ].where((e) => e.isNotEmpty).join(' · ');
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 24, 20, 28 + MediaQuery.paddingOf(context).bottom),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const DsSuccessRing(),
                const SizedBox(height: 14),
                Semantics(
                  header: true,
                  liveRegion: true,
                  child: Text(
                    result.alreadyCheckedIn ? s.ciAlreadyTitle : s.ciDoneTitle,
                    textAlign: TextAlign.center,
                    style: DsText.screenTitle.copyWith(fontSize: 22, color: c.ink),
                  ),
                ),
                if (sub.isNotEmpty) ...[
                  const SizedBox(height: 14),
                  Text(
                    sub,
                    textAlign: TextAlign.center,
                    style: DsText.body.copyWith(color: c.muted),
                  ),
                ],
              ],
            ),
          ),
          DsButton(label: s.ciOpen, onPressed: () => context.pop(true)),
        ],
      ),
    );
  }
}
