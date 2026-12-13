import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:mms/core/app/app_widget.dart';
import 'package:mms/core/util/shared_preferences.dart';
import 'package:mms/core/widgets/mc/mc.dart';
import 'package:mms/core/widgets/my_button.dart';

/// Developer page that shows every MeetCore widget in the current theme and
/// language. Opened from a long press on the version in Settings, in debug
/// builds only. Not translated on purpose.
class McPreviewPage extends StatefulWidget {
  const McPreviewPage({super.key});

  @override
  State<McPreviewPage> createState() => _McPreviewPageState();
}

class _McPreviewPageState extends State<McPreviewPage> {
  int _tab = 0;
  int _compactTab = 0;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final dark = AppSharedPreference.getThemeMode == ThemeMode.dark;
    return Scaffold(
      backgroundColor: c.bg,
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          McOverlap(
            top: McHeroBand(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  McHeroBar(
                    title: 'MeetCore widgets',
                    subtitle: 'Design plan D0',
                    actions: [
                      McGlassButton(
                        icon: dark ? Symbols.light_mode_rounded : Symbols.dark_mode_rounded,
                        tooltip: 'Theme',
                        onTap: () => MyApp.setThemeMode(context, dark ? ThemeMode.light : ThemeMode.dark),
                      ),
                      McGlassButton(icon: Symbols.notifications_rounded, badge: 3, onTap: () {}),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const McLogoMark(size: 56, on: McLogoOn.hero),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            DrawableText(text: 'Finance Committee', size: 21, fontWeight: FontWeight.w800, color: c.heroInk),
                            const SizedBox(height: 8),
                            const McGlassPill(items: [(Symbols.workspace_premium_rounded, 'Chair'), (Symbols.event_rounded, 'Formed 2024')]),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            bottom: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: McCounterRow(
                children: [
                  McCounterCard(icon: Symbols.groups_rounded, value: 9, label: 'Members'),
                  McCounterCard(icon: Symbols.event_rounded, value: 12, label: 'Meetings', tone: McTone.a),
                  McCounterCard(icon: Symbols.how_to_vote_rounded, value: 4, label: 'Circulations', tone: McTone.s),
                  McCounterCard(icon: Symbols.verified_rounded, value: 92, suffix: '%', label: 'Attendance', tone: McTone.ok),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 22,
              children: [
                McTabs(
                  index: _tab,
                  onChanged: (i) => setState(() => _tab = i),
                  items: [
                    McTabItem(label: 'Overview', icon: Symbols.info_rounded, color: c.p),
                    McTabItem(label: 'Goals', icon: Symbols.flag_rounded, color: c.a, count: 3),
                    McTabItem(label: 'Documents', icon: Symbols.folder_rounded, color: c.s, count: 5),
                    McTabItem(label: 'Lead Tools', icon: Symbols.construction_rounded, color: c.warn),
                  ],
                ),
                McTabs(
                  compact: true,
                  index: _compactTab,
                  onChanged: (i) => setState(() => _compactTab = i),
                  items: const [
                    McTabItem(label: 'Decisions', icon: Symbols.gavel_rounded, count: 2),
                    McTabItem(label: 'Minutes', icon: Symbols.description_rounded),
                  ],
                ),
                McCard(
                  child: Column(
                    children: [
                      const McCardHeader(title: 'Tiles and chips', icon: Symbols.palette_rounded, pill: '12'),
                      Padding(
                        padding: const EdgeInsets.all(14),
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            for (final t in McTone.values) McTile(Symbols.event_rounded, tone: t),
                            McSolidTile(Symbols.groups_rounded, color: c.p),
                            McSolidTile(Symbols.how_to_vote_rounded, color: c.a),
                            McSolidTile(Symbols.gavel_rounded, color: c.s),
                            const McChip('Live', tone: McTone.ok, dot: true),
                            const McChip('Draft', tone: McTone.warn, icon: Symbols.edit_note_rounded),
                            const McChip('Overdue', tone: McTone.bad),
                            const McChip('Secretary', tone: McTone.a),
                            const McChip('Outlined', line: true),
                            const McCount(4),
                            const McCount(2, tone: McTone.p),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                McCard(
                  roomy: true,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 12,
                    children: [
                      const McLabel('Loaders and moments'),
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [McLogoLoader(size: 48), McCheckDraw(size: 64), McLogo(width: 80)],
                      ),
                      Row(
                        spacing: 10,
                        children: [
                          McDateBlock(date: DateTime.now(), hijri: '17 جمادى'),
                          const Expanded(
                            child: Column(
                              spacing: 8,
                              children: [McSkel(width: double.infinity), McSkel(width: 160), McSkel(width: 100)],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                MyButton(text: 'Primary', onTap: () {}),
                MyButton(text: 'Loading', loading: true, onTap: () {}),
                Row(
                  spacing: 8,
                  children: [
                    Expanded(child: MyButton(text: 'Tonal', variant: .tonal, size: .medium, onTap: () {})),
                    Expanded(child: MyButton(text: 'Outline', variant: .outline, size: .medium, onTap: () {})),
                    Expanded(child: MyButton(text: 'Off', enable: false, size: .medium, onTap: () {})),
                  ],
                ),
                Row(
                  spacing: 8,
                  children: [
                    Expanded(
                      child: MyButton(
                        text: 'Toast',
                        variant: .tonal,
                        size: .medium,
                        onTap: () => McToast.show(context, title: 'Updated just now', message: '2 new updates'),
                      ),
                    ),
                    Expanded(
                      child: MyButton(
                        text: 'Error',
                        variant: .dangerSoft,
                        size: .medium,
                        onTap: () => McToast.show(
                          context,
                          title: 'Wrong password',
                          message: 'Check it and try again.',
                          tone: McTone.bad,
                        ),
                      ),
                    ),
                    Expanded(
                      child: MyButton(
                        text: 'Sheet',
                        variant: .outline,
                        size: .medium,
                        onTap: () => showMcSheet(
                          context,
                          title: 'Ask to Be Excused',
                          icon: Symbols.event_busy_rounded,
                          tone: McTone.s,
                          footer: MyButton(text: 'Send', onTap: () => Navigator.pop(context)),
                          child: const McEmpty(title: 'Sheet content', text: 'Scrolls under the header.'),
                        ),
                      ),
                    ),
                  ],
                ),
                McCard(
                  child: McEmpty(
                    title: 'Nothing here yet',
                    text: 'Pull down to refresh.',
                    actionText: 'Try Again',
                    onAction: () {},
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
