import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:mms/core/app/app_widget.dart';
import 'package:mms/core/util/hijri.dart';
import 'package:mms/core/util/shared_preferences.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/generated/l10n.dart';

/// Debug-only page that shows every Simple widget, to check them in both
/// languages and both themes. Reached from the route `RouteName.dsGallery`.
class DsGalleryPage extends StatelessWidget {
  const DsGalleryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final arabic = Localizations.localeOf(context).languageCode == 'ar';
    final brightness = Theme.of(context).brightness;
    return Theme(
      data: buildDsTheme(brightness, arabic: arabic),
      child: const _GalleryBody(),
    );
  }
}

class _GalleryBody extends StatefulWidget {
  const _GalleryBody();

  @override
  State<_GalleryBody> createState() => _GalleryBodyState();
}

class _GalleryBodyState extends State<_GalleryBody> {
  final _email = TextEditingController();
  bool _obscure = true;
  bool _push = true;
  String _vote = 'for';
  String _type = 'open';
  int _month = DateTime.now().month - 1;
  int _tab = 0;
  DateTime _selected = DateTime.now();

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final c = context.ds;
    final lang = Localizations.localeOf(context).languageCode;
    return Scaffold(
      backgroundColor: c.bg,
      appBar: DsTopBar(
        title: s.dsGalleryTitle,
        actions: [DsIconButton(icon: Symbols.more_vert_rounded, tooltip: s.moreOptions, onPressed: () {})],
      ),
      body: ListView(
        padding: const EdgeInsetsDirectional.fromSTEB(20, 12, 20, 40),
        children: [
          DsSection(
            title: s.appearance,
            child: Column(
              children: [
                DsSegmented<ThemeMode>(
                  segments: [
                    (ThemeMode.light, s.themeLight),
                    (ThemeMode.dark, s.themeDark),
                    (ThemeMode.system, s.themeSystem),
                  ],
                  value: AppSharedPreference.getThemeMode,
                  onChanged: (m) => MyApp.setThemeMode(context, m),
                ),
                const SizedBox(height: 12),
                DsSegmented<String>(
                  segments: const [('en', 'English'), ('ar', 'العربية')],
                  value: lang,
                  onChanged: (l) => MyApp.setLocale(context, l),
                ),
              ],
            ),
          ),
          _gap,
          DsSection(title: s.dsGalButtons, child: _buttons(s)),
          _gap,
          DsSection(title: s.dsGalInputs, child: _inputs(s)),
          _gap,
          DsSection(title: s.dsGalLists, child: _lists(s)),
          _gap,
          DsSection(title: s.dsGalStatus, child: _status(s)),
          _gap,
          DsSection(title: s.dsGalCalendar, child: _calendar(s, lang)),
          _gap,
          DsSection(title: s.dsGalFeedback, child: _feedback(s)),
          _gap,
          DsSection(title: s.dsGalNavigation, child: _navigation(s)),
        ],
      ),
    );
  }

  static const _gap = SizedBox(height: 28);

  Widget _buttons(S s) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: DsButton(label: s.dsSampleCheckIn, icon: Symbols.qr_code_scanner_rounded, onPressed: () {}),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: DsButton.secondary(label: s.dsSampleJoin, icon: Symbols.videocam_rounded, onPressed: () {}),
            ),
          ],
        ),
        const SizedBox(height: 10),
        DsButton.danger(label: s.dsSampleLogout, onPressed: () {}),
        const SizedBox(height: 10),
        DsButton(label: s.dsSampleSubmitVote, onPressed: null),
        const SizedBox(height: 10),
        DsButton(label: s.dsSampleSubmitVote, loading: true, onPressed: () {}),
        const SizedBox(height: 10),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            DsButton.secondary(
              label: s.dsSampleRefresh,
              icon: Symbols.refresh_rounded,
              small: true,
              expand: false,
              onPressed: () {},
            ),
            DsButton.plain(label: s.dsSampleCancel, small: true, expand: false, onPressed: () {}),
            DsIconButton(
              icon: Symbols.notifications_rounded,
              tooltip: S.of(context).notifications,
              dot: true,
              onPressed: () {},
            ),
            DsIconButton(icon: Symbols.arrow_back_rounded, tooltip: S.of(context).back, onPressed: () {}),
          ],
        ),
        DsLink(label: s.dsSampleSeeAll, onTap: () {}),
      ],
    );
  }

  Widget _inputs(S s) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DsTextField(
          label: s.dsSampleWorkEmail,
          hint: 'name@company.com',
          controller: _email,
          icon: Symbols.mail_rounded,
          keyboardType: TextInputType.emailAddress,
          textDirection: TextDirection.ltr,
        ),
        const SizedBox(height: 16),
        DsTextField(
          label: s.dsSamplePassword,
          obscureText: _obscure,
          icon: Symbols.lock_rounded,
          errorText: s.dsSampleSignInError,
          suffix: DsIconButton(
            icon: _obscure ? Symbols.visibility_rounded : Symbols.visibility_off_rounded,
            tooltip: s.dsSampleShowPassword,
            color: context.ds.muted,
            onPressed: () => setState(() => _obscure = !_obscure),
          ),
        ),
        const SizedBox(height: 16),
        DsSelectBox(
          label: s.dsSampleSendTo,
          value: s.dsSampleBoard,
          icon: Symbols.account_balance_rounded,
          onTap: () {},
        ),
        const SizedBox(height: 16),
        DsTextArea(label: s.dsSampleNote, hint: s.dsSampleNote),
        const SizedBox(height: 16),
        DsLabel(s.dsSampleCode),
        const SizedBox(height: 8),
        const DsCodeInput(autofocus: false),
        const SizedBox(height: 16),
        DsSegmented<String>(
          segments: [('open', s.dsSampleOpen), ('secret', s.dsSampleSecret)],
          value: _type,
          onChanged: (v) => setState(() => _type = v),
        ),
        const SizedBox(height: 16),
        for (final (key, label) in [
          ('for', s.dsSampleFor),
          ('against', s.dsSampleAgainst),
          ('abstain', s.dsSampleAbstain),
        ])
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: DsOption(label: label, selected: _vote == key, onTap: () => setState(() => _vote = key)),
          ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            DsChip(label: s.dsSampleOpen, selected: _type == 'open', onTap: () => setState(() => _type = 'open')),
            DsChip(label: s.dsSampleSecret, selected: _type == 'secret', onTap: () => setState(() => _type = 'secret')),
          ],
        ),
      ],
    );
  }

  Widget _lists(S s) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DsSectionHeader(
          s.dsSampleNeedsYou,
          action: DsLink(label: s.dsSampleSeeAll, onTap: () {}),
        ),
        const SizedBox(height: 4),
        DsRowGroup(
          children: [
            DsListRow(
              icon: Symbols.how_to_vote_rounded,
              title: s.dsSampleVotesOpen,
              subtitle: s.dsSampleVotesOpenSub,
              onTap: () {},
            ),
            DsListRow(
              icon: Symbols.forward_to_inbox_rounded,
              title: s.dsSampleBudget,
              subtitle: s.dsSampleBudgetSub,
              onTap: () {},
            ),
            DsListRow(
              leading: DsAvatar(name: s.dsSampleName),
              title: s.dsSampleName,
              subtitle: s.dsSampleJob,
              onTap: () {},
            ),
            DsListRow(
              small: true,
              icon: Symbols.notifications_rounded,
              title: s.dsSamplePush,
              trailing: DsSwitch(
                value: _push,
                semanticLabel: s.dsSamplePush,
                onChanged: (v) => setState(() => _push = v),
              ),
            ),
            DsListRow(
              leading: const DsNumberCircle('2'),
              title: s.dsSampleMeeting,
              trailing: DsTag(label: s.dsSampleOverdue, tone: DsTone.warn),
            ),
          ],
        ),
        const SizedBox(height: 16),
        DsCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              DsInfoLine(icon: Symbols.schedule_rounded, text: '10:00 – 12:00', textDirection: TextDirection.ltr),
              DsInfoLine(icon: Symbols.location_on_rounded, text: s.dsSampleMeetingSub),
            ],
          ),
        ),
      ],
    );
  }

  Widget _status(S s) {
    final c = context.ds;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            DsPill(label: s.dsSampleStartsIn, icon: Symbols.schedule_rounded),
            DsPill(label: s.dsSampleLiveFor, live: true),
            DsTag(label: s.dsSampleOpen),
            DsTag(label: s.dsSamplePassed, tone: DsTone.primary),
            DsTag(label: s.dsSampleOverdue, tone: DsTone.warn),
            const DsCountBadge(3),
          ],
        ),
        const SizedBox(height: 16),
        DsCard(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DsResultBar(label: s.dsSampleFor, count: '5', fraction: 5 / 7),
              const SizedBox(height: 12),
              DsResultBar(label: s.dsSampleAgainst, count: '1', fraction: 1 / 7, color: c.live),
              const SizedBox(height: 12),
              DsResultBar(label: s.dsSampleAbstain, count: '1', fraction: 1 / 7, color: c.faint),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: DsCard(
                child: DsStat(value: '4/4', label: s.dsSampleMeeting),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: DsCard(
                child: DsStat(value: '2', label: s.dsSampleOverdue, valueColor: c.live),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        DsNote(text: s.dsSampleLangNote),
        const SizedBox(height: 8),
        DsNote(text: s.dsSampleLangNote, tone: DsTone.primary),
        const SizedBox(height: 8),
        DsNote(text: s.dsSampleSignInError, tone: DsTone.warn, icon: Symbols.error_rounded),
      ],
    );
  }

  Widget _calendar(S s, String lang) {
    final now = DateTime.now();
    final month = DateTime(now.year, _month + 1);
    final loc = MaterialLocalizations.of(context);
    final first = loc.firstDayOfWeekIndex; // 0 = Sunday
    final weekdays = [for (var i = 0; i < 7; i++) loc.narrowWeekdays[(first + i) % 7]];
    final lead = (month.weekday % 7 - first) % 7;
    final start = month.subtract(Duration(days: lead));
    bool same(DateTime a, DateTime b) => a.year == b.year && a.month == b.month && a.day == b.day;
    final months = [for (var m = 1; m <= 12; m++) DsDigits.latin(DateFormat.MMM(lang).format(DateTime(now.year, m)))];

    return DsCard(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            DsDigits.latin('${DateFormat.yMMMM(lang).format(month)} · ${Hijri.monthSpan(month, lang)}'),
            style: DsText.rowTitle.copyWith(color: context.ds.ink),
          ),
          const SizedBox(height: 8),
          DsWeekdayRow(labels: weekdays),
          for (var w = 0; w < 6; w++)
            Row(
              children: [
                for (var d = 0; d < 7; d++)
                  Expanded(
                    child: Builder(
                      builder: (_) {
                        final day = DateTime(start.year, start.month, start.day + w * 7 + d);
                        return DsDayCell(
                          label: '${day.day}',
                          outside: day.month != month.month,
                          today: same(day, now),
                          selected: same(day, _selected),
                          hasEvent: day.day % 6 == 0,
                          onTap: () => setState(() => _selected = day),
                        );
                      },
                    ),
                  ),
              ],
            ),
          const SizedBox(height: 12),
          SizedBox(
            height: 108,
            child: Row(
              children: [
                Expanded(
                  child: DsDayCellLarge(label: '7', events: [s.dsSampleMeeting]),
                ),
                Expanded(
                  child: DsDayCellLarge(label: '8', today: true, events: [s.dsSampleMeeting, s.dsSampleBudget]),
                ),
                const Expanded(child: DsDayCellLarge(label: '9', selected: true)),
              ],
            ),
          ),
          const SizedBox(height: 12),
          DsMonthGrid(labels: months, selected: _month, onSelect: (m) => setState(() => _month = m)),
        ],
      ),
    );
  }

  Widget _navigation(S s) {
    final items = [
      DsNavItem(icon: Symbols.home_rounded, label: s.navHome),
      DsNavItem(icon: Symbols.groups_rounded, label: s.tbCommittees),
      DsNavItem(icon: Symbols.calendar_month_rounded, label: s.navCalendar),
      DsNavItem(icon: Symbols.settings_rounded, label: s.navSettings),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(DsRadius.card),
          child: MediaQuery.removePadding(
            context: context,
            removeBottom: true,
            child: DsBottomNav(items: items, index: _tab, onTap: (i) => setState(() => _tab = i)),
          ),
        ),
        const SizedBox(height: 16),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(DsRadius.card),
            child: SizedBox(
              height: 520,
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                removeBottom: true,
                child: DsRail(
                  items: items,
                  index: _tab,
                  onTap: (i) => setState(() => _tab = i),
                  mark: Icon(Symbols.hexagon_rounded, size: 36, color: context.ds.primary),
                  footer: [
                    DsIconButton(
                      icon: Symbols.notifications_rounded,
                      tooltip: s.notifications,
                      dot: true,
                      onPressed: () {},
                    ),
                    const SizedBox(height: 8),
                    DsAvatar(name: s.dsSampleName),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _feedback(S s) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DsPushBanner(
          appName: 'MeetCore',
          time: s.dsSampleNow,
          title: s.dsSamplePushTitle,
          body: s.dsSamplePushBody,
          icon: Symbols.how_to_vote_rounded,
          onTap: () {},
        ),
        const SizedBox(height: 16),
        DsToastBar(message: s.dsSampleSaved),
        const SizedBox(height: 16),
        DsCard(
          child: DsEmptyState(
            icon: Symbols.task_alt_rounded,
            title: s.dsSampleCaughtTitle,
            message: s.dsSampleCaughtSub,
            action: DsButton.secondary(
              label: s.dsSampleRefresh,
              icon: Symbols.refresh_rounded,
              small: true,
              expand: false,
              onPressed: () {},
            ),
          ),
        ),
        const SizedBox(height: 16),
        DsCard(
          padding: const EdgeInsets.all(16),
          child: Semantics(
            label: s.loading,
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DsSkeleton(width: 64),
                SizedBox(height: 12),
                Row(
                  children: [
                    DsSkeleton(width: 24, height: 24, radius: 6),
                    SizedBox(width: 12),
                    Expanded(child: DsSkeleton()),
                  ],
                ),
                SizedBox(height: 8),
                DsSkeleton(width: 180, height: 12),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Center(child: DsSuccessRing()),
        const SizedBox(height: 16),
        DsButton.secondary(label: s.dsGalOpenSheet, onPressed: () => _openSheet(s)),
        const SizedBox(height: 10),
        DsButton.secondary(
          label: s.dsGalShowToast,
          onPressed: () => DsToast.show(context, s.dsSampleSaved, bottom: 24),
        ),
      ],
    );
  }

  void _openSheet(S s) {
    showDsSheet<void>(
      context: context,
      title: s.dsSampleLogoutTitle,
      builder: (context) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(s.dsSampleLogoutBody, style: DsText.body.copyWith(color: context.ds.muted)),
          const SizedBox(height: 16),
          DsButton.danger(label: s.dsSampleLogout, onPressed: () => Navigator.pop(context)),
          const SizedBox(height: 10),
          DsButton.secondary(label: s.dsSampleCancel, onPressed: () => Navigator.pop(context)),
        ],
      ),
    );
  }
}
