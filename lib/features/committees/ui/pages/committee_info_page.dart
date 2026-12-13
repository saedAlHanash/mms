import 'package:flutter/material.dart';
import 'package:mms/core/helper/launcher_helper.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/committees/data/response/committees_response.dart';
import 'package:mms/features/committees/ui/widgets/committee_view.dart';
import 'package:mms/features/documents/data/response/documents_response.dart';
import 'package:mms/features/goals/data/response/goals_response.dart';
import 'package:mms/features/home/ui/widgets/home_data.dart';
import 'package:mms/generated/l10n.dart';

/// The committee's goals and documents (N16), one at a time under a
/// segmented control. A goal shows its dates and how much of its time has
/// passed; tap it to see its tasks. A published document downloads.
class CommitteeInfoPage extends StatefulWidget {
  const CommitteeInfoPage({super.key, required this.committee, this.documents = false});

  final Committee committee;

  /// Open on the documents.
  final bool documents;

  @override
  State<CommitteeInfoPage> createState() => _CommitteeInfoPageState();
}

class _CommitteeInfoPageState extends State<CommitteeInfoPage> {
  late bool _docs = widget.documents;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    final item = widget.committee;
    return Scaffold(
      backgroundColor: c.bg,
      appBar: const DsTopBar(),
      body: ListView(
        padding: EdgeInsets.fromLTRB(20, 4, 20, MediaQuery.paddingOf(context).bottom + 24),
        children: [
          Semantics(
            header: true,
            child: Text(s.cmGoalsDocs, style: DsText.screenTitle.copyWith(color: c.ink)),
          ),
          const SizedBox(height: 4),
          Text(item.name, style: DsText.body.copyWith(color: c.muted)),
          const SizedBox(height: 20),
          DsSegmented<bool>(
            segments: [(false, s.cmGoalsN(item.goals.length)), (true, s.cmDocsN(item.documents.length))],
            value: _docs,
            onChanged: (v) => setState(() => _docs = v),
          ),
          const SizedBox(height: 20),
          if (_docs) _documents(item) else _goals(item),
        ],
      ),
    );
  }

  Widget _goals(Committee item) {
    final s = S.of(context);
    if (item.goals.isEmpty) {
      return DsEmptyState(icon: Symbols.flag_rounded, title: s.noGoalsYet, message: s.noGoalsYetDescription);
    }
    return DsRowGroup(children: [for (final g in item.goals) _GoalRow(goal: g)]);
  }

  Widget _documents(Committee item) {
    final s = S.of(context);
    if (item.documents.isEmpty) {
      return DsEmptyState(
        icon: Symbols.description_rounded,
        title: s.noDocumentsYet,
        message: s.noDocumentsYetDescription,
      );
    }
    return DsRowGroup(children: [for (final d in item.documents) _DocumentRow(document: d)]);
  }
}

/// A goal: its name, "1 Jan → 31 Dec 2026", a track of the time passed and
/// its task count. Tap to list the tasks.
class _GoalRow extends StatefulWidget {
  const _GoalRow({required this.goal});

  final Goal goal;

  @override
  State<_GoalRow> createState() => _GoalRowState();
}

class _GoalRowState extends State<_GoalRow> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    final lang = Localizations.localeOf(context).languageCode;
    final g = widget.goal;
    final now = DateTime.now();

    // From the first task's start to the goal's date (or the last task's).
    final starts = g.tasks.map((t) => t.startDate).whereType<DateTime>().toList()..sort();
    final ends = g.tasks.map((t) => t.dueDate).whereType<DateTime>().toList()..sort();
    final start = starts.firstOrNull?.toLocal();
    final end = (g.goalDate ?? ends.lastOrNull)?.toLocal();
    int? pct;
    if (start != null && end != null && end.isAfter(start)) {
      pct = (now.difference(start).inMinutes * 100 / end.difference(start).inMinutes).round().clamp(0, 100);
    } else if (end != null && now.isAfter(end)) {
      pct = 100;
    }
    final overdue = end != null && now.isAfter(end);
    String fmt(DateTime d) => homeDate(d, 'd MMM y', lang);
    final dates = switch ((start, end)) {
      (final a?, final b?) => s.cmGoalDates(fmt(a), fmt(b)),
      (null, final b?) => fmt(b),
      _ => s.cmtGoalNoDate,
    };
    final status = [
      s.cmtGoalTasks(g.tasks.length),
      if (overdue) s.cmtGoalOverdue else if (pct != null) s.cmtGoalTimeUsed('$pct'),
    ].join(' · ');

    return InkWell(
      onTap: g.tasks.isEmpty ? null : () => setState(() => _open = !_open),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(g.name, style: DsText.rowTitle.copyWith(color: c.ink)),
                ),
                if (g.tasks.isNotEmpty) ...[
                  const SizedBox(width: 8),
                  AnimatedRotation(
                    turns: _open ? .5 : 0,
                    duration: MediaQuery.disableAnimationsOf(context)
                        ? Duration.zero
                        : const Duration(milliseconds: 200),
                    child: DsIcon(Symbols.expand_more_rounded, color: c.faint),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 4),
            Text(dates, style: DsText.rowDetail.copyWith(color: c.muted)),
            const SizedBox(height: 10),
            Semantics(
              label: pct == null ? null : '$pct%',
              child: DsProgressTrack(value: (pct ?? 0) / 100, color: overdue ? c.live : null),
            ),
            const SizedBox(height: 8),
            Text(status, style: DsText.rowDetail.copyWith(color: overdue ? c.live : c.muted)),
            if (_open) ...[
              const SizedBox(height: 12),
              for (final t in g.tasks)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      DsIcon(Symbols.task_alt_rounded, size: 18, color: c.muted),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          [
                            t.name.isNotEmpty ? t.name : t.description,
                            if (t.dueDate != null) fmt(t.dueDate!.toLocal()),
                          ].join(' · '),
                          style: DsText.sub.copyWith(color: c.ink2),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }
}

/// A document: its name, "PDF · 12 Mar 2024" and download.
class _DocumentRow extends StatelessWidget {
  const _DocumentRow({required this.document});

  final Document document;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final lang = Localizations.localeOf(context).languageCode;
    final name = document.name.isNotEmpty ? document.name : document.media.originalFileName;
    final file = document.media.originalFileName.isNotEmpty ? document.media.originalFileName : document.media.fileName;
    final ext = file.contains('.') ? file.split('.').last : (name.contains('.') ? name.split('.').last : '');
    final date = document.documentDate;
    final meta = joinParts([
      if (ext.isNotEmpty && ext.length <= 5) ext.toUpperCase(),
      if (date != null) homeDate(date.toLocal(), 'd MMM y', lang),
      if (!document.isPublished) s.cmtDocNotPublished,
    ]);
    return DsListRow(
      icon: Symbols.description_rounded,
      title: name,
      subtitle: meta,
      trailing: document.isPublished
          ? DsIconButton(
              icon: Symbols.download_rounded,
              tooltip: s.download,
              onPressed: () => LauncherHelper.openPage(document.media.savedPath),
            )
          : null,
      chevron: false,
    );
  }
}
