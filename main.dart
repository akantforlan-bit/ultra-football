import 'package:flutter/material.dart';

void main() => runApp(const UltraFootballApp());

const Color ink = Color(0xFF080B10);
const Color panel = Color(0xFF111720);
const Color panel2 = Color(0xFF18212C);
const Color lime = Color(0xFFD7FF3F);
const Color muted = Color(0xFF8C98A8);
const Color ice = Color(0xFFF3F6FA);

class UltraFootballApp extends StatefulWidget {
  const UltraFootballApp({super.key});
  @override
  State<UltraFootballApp> createState() => _UltraFootballAppState();
}

class _UltraFootballAppState extends State<UltraFootballApp> {
  bool english = false;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ULTRA FOOTBALL',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: ink,
        fontFamily: 'Roboto',
        colorScheme: const ColorScheme.dark(
          primary: lime, surface: panel, onPrimary: ink,
        ),
        useMaterial3: true,
      ),
      home: Directionality(
        textDirection: english ? TextDirection.ltr : TextDirection.rtl,
        child: MainShell(
          english: english,
          onLanguage: () => setState(() => english = !english),
        ),
      ),
    );
  }
}

class MainShell extends StatefulWidget {
  final bool english;
  final VoidCallback onLanguage;
  const MainShell({super.key, required this.english, required this.onLanguage});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int tab = 0;
  String get t => widget.english ? 'Discover' : 'کشف فوتبال';
  @override
  Widget build(BuildContext context) {
    final pages = [
      DiscoverPage(english: widget.english, onLanguage: widget.onLanguage),
      MatchesPage(english: widget.english),
      ExplorePage(english: widget.english),
      IntelligencePage(english: widget.english),
    ];
    return Scaffold(
      body: SafeArea(child: IndexedStack(index: tab, children: pages)),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Color(0xFF0D1219),
          border: Border(top: BorderSide(color: Color(0xFF202A35))),
        ),
        child: NavigationBar(
          height: 70,
          backgroundColor: Colors.transparent,
          indicatorColor: lime.withOpacity(.14),
          selectedIndex: tab,
          onDestinationSelected: (v) => setState(() => tab = v),
          destinations: [
            NavigationDestination(icon: const Icon(Icons.radar_rounded), label: widget.english ? 'Discover' : 'خانه'),
            NavigationDestination(icon: const Icon(Icons.sports_soccer_rounded), label: widget.english ? 'Matches' : 'بازی‌ها'),
            NavigationDestination(icon: const Icon(Icons.emoji_events_rounded), label: widget.english ? 'Explore' : 'رقابت‌ها'),
            NavigationDestination(icon: const Icon(Icons.insights_rounded), label: widget.english ? 'Insights' : 'تحلیل'),
          ],
        ),
      ),
    );
  }
}

class DiscoverPage extends StatelessWidget {
  final bool english;
  final VoidCallback onLanguage;
  const DiscoverPage({super.key, required this.english, required this.onLanguage});
  String tx(String fa, String en) => english ? en : fa;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
          child: Row(children: [
            Container(width: 42, height: 42, decoration: BoxDecoration(
              color: lime, borderRadius: BorderRadius.circular(14)),
              child: const Icon(Icons.bolt_rounded, color: ink, size: 28)),
            const SizedBox(width: 10),
            const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('ULTRA', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, letterSpacing: 2)),
              Text('FOOTBALL / THE GAME, DECODED', style: TextStyle(color: muted, fontSize: 8, letterSpacing: 1.1)),
            ])),
            IconButton(onPressed: onLanguage, icon: const Icon(Icons.language_rounded, color: lime)),
            IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none_rounded)),
          ]),
        )),
        SliverToBoxAdapter(child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 18),
          child: Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight,
                colors: [Color(0xFF253342), Color(0xFF111923), Color(0xFF10151D)]),
              border: Border.all(color: Colors.white.withOpacity(.08)),
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Container(padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                  decoration: BoxDecoration(color: lime, borderRadius: BorderRadius.circular(20)),
                  child: Text(tx('اتاق فرمان', 'MATCH INTELLIGENCE'), style: const TextStyle(color: ink, fontWeight: FontWeight.w900, fontSize: 9))),
                const Spacer(),
                const Icon(Icons.graphic_eq_rounded, color: lime),
              ]),
              const SizedBox(height: 17),
              Text(tx('فوتبال را فقط دنبال نکن؛\\nبخوانش.', 'DON’T JUST FOLLOW\\nTHE GAME. READ IT.'), style: const TextStyle(fontSize: 27, height: 1.18, fontWeight: FontWeight.w900)),
              const SizedBox(height: 9),
              Text(tx('نتایج، روایت مسابقه و جزئیات عملکرد؛ همه در یک قاب.', 'Scores, match stories and performance detail — in one place.'), style: const TextStyle(color: Color(0xFFB7C2CE), fontSize: 12, height: 1.5)),
              const SizedBox(height: 18),
              Row(children: [
                _metric('LIVE', tx('مرکز زنده', 'CENTRE'), lime),
                const SizedBox(width: 8),
                _metric('360°', tx('دید کامل', 'VIEW'), ice),
                const SizedBox(width: 8),
                _metric('DATA', tx('تحلیل', 'INSIGHT'), ice),
              ]),
            ]),
          ),
        )),
        SliverToBoxAdapter(child: _sectionTitle(tx('نبض امروز', 'TODAY’S PULSE'), tx('نمای کلی', 'OVERVIEW'))),
        SliverToBoxAdapter(child: SizedBox(height: 126, child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          scrollDirection: Axis.horizontal,
          children: [
            _pulseCard('02', tx('بازی زنده', 'LIVE NOW'), Icons.sensors_rounded, const Color(0xFFFF5D65)),
            _pulseCard('08', tx('امشب', 'TONIGHT'), Icons.nightlight_round, lime),
            _pulseCard('12', tx('رقابت', 'LEAGUES'), Icons.emoji_events_outlined, const Color(0xFF8CB8FF)),
          ],
        ))),
        SliverToBoxAdapter(child: _sectionTitle(tx('ویترین مسابقات', 'FEATURED FIXTURES'), tx('نمونه نمایشی', 'DEMO DATA'))),
        SliverToBoxAdapter(child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(children: [
            _matchCard('Premier League', 'ARS', 'Arsenal', 'MCI', 'Man City', '20:30', '—', false),
            const SizedBox(height: 10),
            _matchCard('UEFA Champions League', 'RMA', 'Real Madrid', 'BAY', 'Bayern', '22:45', '—', false),
          ]),
        )),
        SliverToBoxAdapter(child: _sectionTitle(tx('داستان‌های بازی', 'GAME STORIES'), tx('بیشتر', 'EXPLORE'))),
        SliverToBoxAdapter(child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
          child: Row(children: [
            Expanded(child: _story(Icons.speed_rounded, tx('فرم تیم‌ها', 'TEAM FORM'), tx('روند پنج بازی اخیر', 'Last five matches'))),
            const SizedBox(width: 10),
            Expanded(child: _story(Icons.track_changes_rounded, tx('نبرد بازیکنان', 'PLAYER DUEL'), tx('مقایسه عملکرد', 'Compare performance'))),
          ]),
        )),
        const SliverToBoxAdapter(child: Padding(
          padding: EdgeInsets.fromLTRB(20, 0, 20, 28),
          child: Text('ULTRA FOOTBALL  •  BUILD 01  •  DATA PREVIEW', textAlign: TextAlign.center,
            style: TextStyle(color: Color(0xFF536070), fontSize: 9, letterSpacing: 1.2)),
        )),
      ],
    );
  }
}

Widget _metric(String big, String small, Color color) => Expanded(child: Container(
  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 9),
  decoration: BoxDecoration(color: Colors.black.withOpacity(.22), borderRadius: BorderRadius.circular(13)),
  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text(big, style: TextStyle(color: color, fontWeight: FontWeight.w900, fontSize: 15)),
    const SizedBox(height: 3), Text(small, style: const TextStyle(color: muted, fontSize: 9)),
  ]),
));

Widget _sectionTitle(String title, String action) => Padding(
  padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
  child: Row(children: [
    Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w900, letterSpacing: .3)),
    const Spacer(), Text(action, style: const TextStyle(color: lime, fontSize: 9, fontWeight: FontWeight.bold, letterSpacing: .8)),
  ]),
);

Widget _pulseCard(String number, String label, IconData icon, Color color) => Container(
  width: 145, margin: const EdgeInsets.only(left: 9), padding: const EdgeInsets.all(14),
  decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(18), border: Border.all(color: Colors.white.withOpacity(.05))),
  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Icon(icon, color: color, size: 18), const Spacer(),
    Text(number, style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w900)),
    Text(label, style: const TextStyle(color: muted, fontSize: 9, letterSpacing: .8)),
  ]),
);

Widget _matchCard(String league, String aCode, String a, String bCode, String b, String time, String score, bool live) => Container(
  padding: const EdgeInsets.all(14),
  decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(18), border: Border.all(color: Colors.white.withOpacity(.05))),
  child: Column(children: [
    Row(children: [
      const Icon(Icons.emoji_events_outlined, size: 13, color: muted), const SizedBox(width: 6),
      Expanded(child: Text(league.toUpperCase(), style: const TextStyle(color: muted, fontSize: 9, letterSpacing: .7))),
      if (live) const Text('● LIVE', style: TextStyle(color: Color(0xFFFF5D65), fontSize: 9, fontWeight: FontWeight.bold))
      else Text(time, style: const TextStyle(color: lime, fontWeight: FontWeight.bold, fontSize: 11)),
    ]),
    const SizedBox(height: 14),
    Row(children: [
      Expanded(child: _team(aCode, a, true)),
      Container(padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 7),
        decoration: BoxDecoration(color: panel2, borderRadius: BorderRadius.circular(10)),
        child: Text(score, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 13))),
      Expanded(child: _team(bCode, b, false)),
    ]),
  ]),
);

Widget _team(String code, String name, bool right) => Row(
  mainAxisAlignment: right ? MainAxisAlignment.start : MainAxisAlignment.end,
  children: [
    if (right) _badge(code),
    if (right) const SizedBox(width: 8),
    Flexible(child: Text(name, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700))),
    if (!right) const SizedBox(width: 8),
    if (!right) _badge(code),
  ],
);

Widget _badge(String code) => Container(width: 32, height: 32, alignment: Alignment.center,
  decoration: BoxDecoration(color: panel2, shape: BoxShape.circle, border: Border.all(color: Colors.white12)),
  child: Text(code.substring(0, code.length > 3 ? 3 : code.length), style: const TextStyle(color: lime, fontSize: 8, fontWeight: FontWeight.w900)));

Widget _story(IconData icon, String title, String sub) => Container(
  height: 112, padding: const EdgeInsets.all(13),
  decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(17), border: Border.all(color: Colors.white.withOpacity(.05))),
  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Icon(icon, color: lime, size: 20), const Spacer(),
    Text(title, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 11)),
    const SizedBox(height: 3), Text(sub, style: const TextStyle(color: muted, fontSize: 9)),
  ]),
);

class MatchesPage extends StatelessWidget {
  final bool english;
  const MatchesPage({super.key, required this.english});
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.fromLTRB(20, 22, 20, 24),
    children: [
      _pageHeader(english ? 'MATCH CENTRE' : 'مرکز مسابقات', english ? 'Fixtures, scores and matchday flow' : 'برنامه، نتایج و جریان روز مسابقه'),
      const SizedBox(height: 20),
      _filterChips([english ? 'All' : 'همه', english ? 'Live' : 'زنده', english ? 'Today' : 'امروز', english ? 'Tomorrow' : 'فردا']),
      const SizedBox(height: 20),
      _dateStrip(english),
      const SizedBox(height: 18),
      _sectionTitle(english ? 'FEATURED' : 'مسابقات منتخب', english ? 'DEMO' : 'نمایشی'),
      _matchCard('Premier League', 'ARS', 'Arsenal', 'MCI', 'Manchester City', '20:30', '—', false),
      const SizedBox(height: 10),
      _matchCard('La Liga', 'BAR', 'Barcelona', 'ATM', 'Atletico Madrid', '22:00', '—', false),
      const SizedBox(height: 10),
      _matchCard('Serie A', 'INT', 'Inter', 'JUV', 'Juventus', '22:45', '—', false),
      const SizedBox(height: 18),
      _notice(english ? 'Live scores will appear after a verified data provider is connected.' : 'برای نمایش نتایج واقعی باید سرویس داده معتبر به برنامه متصل شود.'),
    ],
  );
}

class ExplorePage extends StatelessWidget {
  final bool english;
  const ExplorePage({super.key, required this.english});
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.fromLTRB(20, 22, 20, 24),
    children: [
      _pageHeader(english ? 'THE WORLD GAME' : 'نقشه فوتبال جهان', english ? 'Leagues, clubs and national teams' : 'لیگ‌ها، باشگاه‌ها و تیم‌های ملی'),
      const SizedBox(height: 20),
      _featureTile(Icons.emoji_events_rounded, 'UEFA', english ? 'Champions League' : 'لیگ قهرمانان اروپا', 'EUROPE  •  CLUB'),
      _featureTile(Icons.public_rounded, 'FIFA', english ? 'World Football' : 'فوتبال جهان', 'INTERNATIONAL'),
      _featureTile(Icons.flag_rounded, 'ENG', english ? 'Premier League' : 'لیگ برتر انگلیس', 'ENGLAND  •  TIER 1'),
      _featureTile(Icons.shield_rounded, 'ESP', english ? 'La Liga' : 'لالیگا', 'SPAIN  •  TIER 1'),
      _featureTile(Icons.stadium_rounded, 'ITA', english ? 'Serie A' : 'سری آ', 'ITALY  •  TIER 1'),
      const SizedBox(height: 12),
      _notice(english ? 'Competition coverage depends on the licensed data package.' : 'پوشش هر رقابت به قرارداد و سطح دسترسی تأمین‌کننده داده بستگی دارد.'),
    ],
  );
}

class IntelligencePage extends StatelessWidget {
  final bool english;
  const IntelligencePage({super.key, required this.english});
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.fromLTRB(20, 22, 20, 24),
    children: [
      _pageHeader(english ? 'ULTRA INTELLIGENCE' : 'هوش تحلیلی اولترا', english ? 'Understand the numbers behind the game' : 'اعداد پشت فوتبال را بهتر درک کن'),
      const SizedBox(height: 18),
      Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22), gradient: const LinearGradient(colors: [Color(0xFF253342), panel])),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Icon(Icons.auto_awesome_rounded, color: lime, size: 26),
          const SizedBox(height: 12),
          Text(english ? 'Beyond the scoreline.' : 'فراتر از نتیجه.', style: const TextStyle(fontSize: 23, fontWeight: FontWeight.w900)),
          const SizedBox(height: 7),
          Text(english ? 'Compare players, read team trends and explore match performance when verified statistics are connected.' : 'بازیکنان را مقایسه کن، روند تیم‌ها را بخوان و عملکرد مسابقه را با آمار تأییدشده بررسی کن.', style: const TextStyle(color: muted, fontSize: 12, height: 1.6)),
        ]),
      ),
      const SizedBox(height: 16),
      _featureTile(Icons.compare_arrows_rounded, '01', english ? 'Player comparison' : 'مقایسه بازیکنان', english ? 'Side-by-side performance' : 'بررسی دو بازیکن کنار هم'),
      _featureTile(Icons.query_stats_rounded, '02', english ? 'Form tracker' : 'ردیاب فرم تیم', english ? 'Recent results and momentum' : 'نتایج اخیر و روند عملکرد'),
      _featureTile(Icons.insights_rounded, '03', english ? 'Match analysis' : 'تحلیل مسابقه', english ? 'Possession, chances and more' : 'مالکیت، موقعیت‌ها و جزئیات دیگر'),
      const SizedBox(height: 10),
      _notice(english ? 'No fabricated statistics: unavailable data must be shown as unavailable, not zero.' : 'آمار ساختگی نمایش داده نمی‌شود؛ داده ناموجود با صفر اشتباه گرفته نخواهد شد.'),
    ],
  );
}

Widget _pageHeader(String title, String subtitle) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
  Text(title, style: const TextStyle(color: lime, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1.5)),
  const SizedBox(height: 8), Text(subtitle, style: const TextStyle(fontSize: 23, fontWeight: FontWeight.w900, height: 1.25)),
]);

Widget _filterChips(List<String> labels) => Wrap(spacing: 8, children: labels.map((s) => Container(
  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 9),
  decoration: BoxDecoration(color: s == labels.first ? lime : panel, borderRadius: BorderRadius.circular(20)),
  child: Text(s, style: TextStyle(color: s == labels.first ? ink : ice, fontSize: 10, fontWeight: FontWeight.bold)),
)).toList());

Widget _dateStrip(bool english) => Container(
  padding: const EdgeInsets.all(13),
  decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(16)),
  child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
    const Icon(Icons.chevron_left_rounded, color: muted),
    Text(english ? 'WED  •  23 DEC' : 'چهارشنبه  •  ۲ دی', style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 11)),
    const Icon(Icons.chevron_right_rounded, color: muted),
  ]),
);

Widget _featureTile(IconData icon, String code, String title, String subtitle) => Container(
  margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(14),
  decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(17), border: Border.all(color: Colors.white.withOpacity(.05))),
  child: Row(children: [
    Container(width: 42, height: 42, decoration: BoxDecoration(color: panel2, borderRadius: BorderRadius.circular(13)),
      child: Icon(icon, color: lime, size: 21)),
    const SizedBox(width: 12),
    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 12)),
      const SizedBox(height: 4), Text(subtitle, style: const TextStyle(color: muted, fontSize: 9, letterSpacing: .5)),
    ])),
    Text(code, style: const TextStyle(color: lime, fontWeight: FontWeight.w900, fontSize: 11)),
    const SizedBox(width: 5), const Icon(Icons.chevron_right_rounded, color: muted, size: 18),
  ]),
);

Widget _notice(String text) => Container(
  padding: const EdgeInsets.all(13),
  decoration: BoxDecoration(color: const Color(0xFF252516), borderRadius: BorderRadius.circular(14), border: Border.all(color: lime.withOpacity(.18))),
  child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
    const Icon(Icons.info_outline_rounded, color: lime, size: 17), const SizedBox(width: 9),
    Expanded(child: Text(text, style: const TextStyle(color: Color(0xFFD5D9C1), fontSize: 10, height: 1.5))),
  ]),
);
