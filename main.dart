import 'package:flutter/material.dart';

void main() => runApp(const UltraFootballApp());

const lime = Color(0xFFC7F36B);
const bg = Color(0xFF090D0C);
const panel = Color(0xFF141A18);
const panel2 = Color(0xFF1B2420);
const muted = Color(0xFF9AA69F);

class UltraFootballApp extends StatefulWidget {
  const UltraFootballApp({super.key});
  @override
  State<UltraFootballApp> createState() => _UltraFootballAppState();
}

class _UltraFootballAppState extends State<UltraFootballApp> {
  bool english = false;
  int tab = 0;
  @override
  Widget build(BuildContext context) {
    final titles = english
        ? ['Discover', 'Scores', 'Leagues', 'Players', 'Profile']
        : ['خانه', 'نتایج', 'لیگ‌ها', 'بازیکنان', 'پروفایل'];
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ULTRA FOOTBALL',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: const ColorScheme.dark(primary: lime, surface: panel),
        fontFamily: 'Roboto',
        useMaterial3: true,
      ),
      home: Directionality(
        textDirection: english ? TextDirection.ltr : TextDirection.rtl,
        child: Scaffold(
          body: SafeArea(
            child: IndexedStack(
              index: tab,
              children: [
                HomePage(english: english, onLanguage: () => setState(() => english = !english)),
                ScoresPage(english: english),
                LeaguesPage(english: english),
                PlayersPage(english: english),
                ProfilePage(english: english, onLanguage: () => setState(() => english = !english)),
              ],
            ),
          ),
          bottomNavigationBar: NavigationBar(
            height: 70,
            backgroundColor: const Color(0xFF101613),
            indicatorColor: lime.withOpacity(.16),
            selectedIndex: tab,
            onDestinationSelected: (v) => setState(() => tab = v),
            destinations: [
              NavigationDestination(icon: const Icon(Icons.grid_view_rounded), label: titles[0]),
              NavigationDestination(icon: const Icon(Icons.sports_soccer_rounded), label: titles[1]),
              NavigationDestination(icon: const Icon(Icons.emoji_events_outlined), label: titles[2]),
              NavigationDestination(icon: const Icon(Icons.star_outline_rounded), label: titles[3]),
              NavigationDestination(icon: const Icon(Icons.person_outline_rounded), label: titles[4]),
            ],
          ),
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  final bool english;
  final VoidCallback onLanguage;
  const HomePage({super.key, required this.english, required this.onLanguage});
  String t(String fa, String en) => english ? en : fa;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
          sliver: SliverToBoxAdapter(
            child: Row(children: [
              Container(
                width: 42, height: 42,
                decoration: BoxDecoration(color: lime, borderRadius: BorderRadius.circular(14)),
                child: const Icon(Icons.sports_soccer_rounded, color: bg, size: 25),
              ),
              const SizedBox(width: 11),
              const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('ULTRA', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, letterSpacing: 2.2, height: 1)),
                Text('FOOTBALL  •  BEYOND THE GAME', style: TextStyle(fontSize: 8, color: muted, letterSpacing: 1.1)),
              ])),
              IconButton(onPressed: onLanguage, icon: const Icon(Icons.translate_rounded, color: lime)),
              IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none_rounded)),
            ]),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
          sliver: SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight,
                  colors: [Color(0xFF26372C), Color(0xFF151E19), Color(0xFF101512)]),
                border: Border.all(color: lime.withOpacity(.22)),
              ),
              child: Stack(children: [
                Positioned(right: -10, bottom: -30, child: Icon(Icons.sports_soccer, size: 150, color: Colors.white.withOpacity(.045))),
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Container(width: 7, height: 7, decoration: const BoxDecoration(color: lime, shape: BoxShape.circle)),
                    const SizedBox(width: 7),
                    Text(t('مرکز فوتبال شما', 'YOUR FOOTBALL UNIVERSE'), style: const TextStyle(color: lime, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                  ]),
                  const SizedBox(height: 13),
                  Text(t('هر بازی، هر لحظه.', 'Every match. Every moment.'), style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w900, height: 1.15)),
                  const SizedBox(height: 8),
                  Text(t('دنیای فوتبال را با جزئیاتی فراتر از نتیجه دنبال کن.', 'Follow the game with insight beyond the score.'), style: const TextStyle(color: muted, fontSize: 12)),
                  const SizedBox(height: 18),
                  Row(children: [
                    _miniMetric('LIVE', t('زنده', 'MATCHES'), lime),
                    const SizedBox(width: 9),
                    _miniMetric('24/7', t('پوشش فوتبال', 'FOOTBALL'), Colors.white),
                    const SizedBox(width: 9),
                    _miniMetric('360°', t('آمار', 'INSIGHTS'), Colors.white),
                  ]),
                ]),
              ]),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 8),
          sliver: SliverToBoxAdapter(child: _sectionHeader(t('مسابقات منتخب', 'FEATURED MATCHES'), t('همه مسابقات', 'ALL SCORES'))),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          sliver: SliverToBoxAdapter(child: Column(children: const [
            MatchCard(home: 'Arsenal', away: 'Chelsea', homeScore: '2', awayScore: '1', league: 'PREMIER LEAGUE', time: '68’', live: true, homeMark: 'A', awayMark: 'C'),
            SizedBox(height: 10),
            MatchCard(home: 'Real Madrid', away: 'Barcelona', homeScore: '—', awayScore: '—', league: 'LA LIGA', time: '20:00', live: false, homeMark: 'R', awayMark: 'B'),
            SizedBox(height: 10),
            MatchCard(home: 'Bayern', away: 'Dortmund', homeScore: '—', awayScore: '—', league: 'BUNDESLIGA', time: '21:30', live: false, homeMark: 'B', awayMark: 'D'),
          ])),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 22, 20, 8),
          sliver: SliverToBoxAdapter(child: _sectionHeader(t('دنیای آمار', 'THE NUMBERS'), t('مرکز آمار', 'EXPLORE'))),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
          sliver: SliverToBoxAdapter(child: Row(children: [
            Expanded(child: _featureTile(Icons.insights_rounded, t('تحلیل عملکرد', 'PERFORMANCE'), t('روند و شاخص‌ها', 'Trends & metrics'))),
            const SizedBox(width: 10),
            Expanded(child: _featureTile(Icons.emoji_events_outlined, t('برترین‌ها', 'TOP RANKINGS'), t('بازیکنان و تیم‌ها', 'Players & clubs'))),
          ])),
        ),
        const SliverToBoxAdapter(child: Padding(
          padding: EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Text('DEMO DATA • LIVE PROVIDER NOT CONNECTED', textAlign: TextAlign.center, style: TextStyle(color: Color(0xFF65736B), fontSize: 9, letterSpacing: 1.1)),
        )),
      ],
    );
  }
}

Widget _miniMetric(String value, String label, Color color) => Expanded(child: Container(
  padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 10),
  decoration: BoxDecoration(color: Colors.black.withOpacity(.20), borderRadius: BorderRadius.circular(13)),
  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text(value, style: TextStyle(color: color, fontSize: 16, fontWeight: FontWeight.w900)),
    const SizedBox(height: 3),
    Text(label, style: const TextStyle(color: muted, fontSize: 8, letterSpacing: .7)),
  ]),
));

Widget _sectionHeader(String title, String action) => Row(children: [
  Expanded(child: Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w900, letterSpacing: .8))),
  Text(action, style: const TextStyle(color: lime, fontSize: 10, fontWeight: FontWeight.bold)),
  const SizedBox(width: 4),
  const Icon(Icons.chevron_left_rounded, color: lime, size: 16),
]);

class MatchCard extends StatelessWidget {
  final String home, away, homeScore, awayScore, league, time, homeMark, awayMark;
  final bool live;
  const MatchCard({super.key, required this.home, required this.away, required this.homeScore, required this.awayScore, required this.league, required this.time, required this.live, required this.homeMark, required this.awayMark});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(18), border: Border.all(color: Colors.white.withOpacity(.045))),
    child: Column(children: [
      Row(children: [
        Text(league, style: const TextStyle(color: muted, fontSize: 9, letterSpacing: 1, fontWeight: FontWeight.bold)),
        const Spacer(),
        if (live) Container(padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3), decoration: BoxDecoration(color: const Color(0xFF492321), borderRadius: BorderRadius.circular(6)), child: const Text('● LIVE', style: TextStyle(color: Color(0xFFFF766B), fontSize: 8, fontWeight: FontWeight.bold))),
        if (live) const SizedBox(width: 7),
        Text(time, style: TextStyle(color: live ? lime : muted, fontSize: 10, fontWeight: FontWeight.bold)),
      ]),
      const SizedBox(height: 14),
      Row(children: [
        _club(homeMark), const SizedBox(width: 8),
        Expanded(child: Text(home, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold))),
        Text(homeScore, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
        const Padding(padding: EdgeInsets.symmetric(horizontal: 8), child: Text(':', style: TextStyle(color: muted))),
        Text(awayScore, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
        Expanded(child: Text(away, textAlign: TextAlign.end, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold))),
        const SizedBox(width: 8), _club(awayMark),
      ]),
    ]),
  );
}

Widget _club(String letter) => Container(width: 30, height: 30, alignment: Alignment.center,
  decoration: BoxDecoration(color: panel2, shape: BoxShape.circle, border: Border.all(color: Colors.white.withOpacity(.08))),
  child: Text(letter, style: const TextStyle(color: lime, fontWeight: FontWeight.w900, fontSize: 12)));

Widget _featureTile(IconData icon, String title, String subtitle) => Container(
  padding: const EdgeInsets.all(14),
  decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(18)),
  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Icon(icon, color: lime, size: 22), const SizedBox(height: 12),
    Text(title, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w900)),
    const SizedBox(height: 4),
    Text(subtitle, style: const TextStyle(color: muted, fontSize: 9)),
  ]),
);

class ScoresPage extends StatelessWidget {
  final bool english;
  const ScoresPage({super.key, required this.english});
  @override
  Widget build(BuildContext context) => _simplePage(english ? 'MATCH CENTER' : 'مرکز مسابقات', english ? 'Live scores, fixtures and results' : 'نتایج زنده، برنامه بازی‌ها و نتایج گذشته',
    const [MatchCard(home: 'Arsenal', away: 'Chelsea', homeScore: '2', awayScore: '1', league: 'PREMIER LEAGUE', time: '68’', live: true, homeMark: 'A', awayMark: 'C'), MatchCard(home: 'Inter', away: 'Milan', homeScore: '1', awayScore: '1', league: 'SERIE A', time: '52’', live: true, homeMark: 'I', awayMark: 'M'), MatchCard(home: 'Real Madrid', away: 'Barcelona', homeScore: '—', awayScore: '—', league: 'LA LIGA', time: '20:00', live: false, homeMark: 'R', awayMark: 'B')]);
}

class LeaguesPage extends StatelessWidget {
  final bool english;
  const LeaguesPage({super.key, required this.english});
  @override
  Widget build(BuildContext context) => _simplePage(english ? 'COMPETITIONS' : 'رقابت‌ها', english ? 'Follow leagues around the world' : 'رقابت‌های فوتبال در سراسر جهان',
    [for (final item in (english ? ['Premier League','La Liga','Bundesliga','Serie A','Ligue 1','UEFA Champions League','Persian Gulf Pro League'] : ['لیگ برتر انگلیس','لالیگا','بوندسلیگا','سری آ ایتالیا','لیگ یک فرانسه','لیگ قهرمانان اروپا','لیگ برتر ایران'])) _LeagueTile(name: item)]);
}

class PlayersPage extends StatelessWidget {
  final bool english;
  const PlayersPage({super.key, required this.english});
  @override
  Widget build(BuildContext context) => _simplePage(english ? 'PLAYER UNIVERSE' : 'دنیای بازیکنان', english ? 'Profiles, form and performance' : 'پروفایل، فرم و عملکرد بازیکنان',
    const [_PlayerTile(name: 'Kylian Mbappé', club: 'Real Madrid', number: '9', rating: '8.7'), _PlayerTile(name: 'Erling Haaland', club: 'Manchester City', number: '9', rating: '8.5'), _PlayerTile(name: 'Lamine Yamal', club: 'Barcelona', number: '19', rating: '8.4'), _PlayerTile(name: 'Jude Bellingham', club: 'Real Madrid', number: '5', rating: '8.2')]);
}

class ProfilePage extends StatelessWidget {
  final bool english;
  final VoidCallback onLanguage;
  const ProfilePage({super.key, required this.english, required this.onLanguage});
  @override
  Widget build(BuildContext context) => _simplePage(english ? 'YOUR ULTRA' : 'پروفایل شما', english ? 'Make football yours' : 'فوتبال را مطابق سلیقه خودت دنبال کن',
    [ListTile(leading: const Icon(Icons.language, color: lime), title: Text(english ? 'Language: English' : 'زبان: فارسی'), trailing: const Icon(Icons.chevron_right), onTap: onLanguage), ListTile(leading: const Icon(Icons.notifications_outlined, color: lime), title: Text(english ? 'Notification preferences' : 'تنظیم اعلان‌ها')), ListTile(leading: const Icon(Icons.favorite_border, color: lime), title: Text(english ? 'Favorite teams' : 'تیم‌های محبوب')), ListTile(leading: const Icon(Icons.palette_outlined, color: lime), title: Text(english ? 'Appearance' : 'ظاهر برنامه'))]);
}

Widget _simplePage(String title, String subtitle, List<Widget> children) => Builder(builder: (context) => CustomScrollView(slivers: [
  SliverPadding(padding: const EdgeInsets.fromLTRB(20, 22, 20, 18), sliver: SliverToBoxAdapter(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    const Text('ULTRA FOOTBALL', style: TextStyle(color: lime, fontSize: 9, letterSpacing: 2, fontWeight: FontWeight.w900)),
    const SizedBox(height: 12), Text(title, style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w900)),
    const SizedBox(height: 5), Text(subtitle, style: const TextStyle(color: muted, fontSize: 12)),
  ]))),
  SliverPadding(padding: const EdgeInsets.symmetric(horizontal: 20), sliver: SliverList(delegate: SliverChildListDelegate(children.map((w) => Padding(padding: const EdgeInsets.only(bottom: 10), child: w is _LeagueTile || w is _PlayerTile ? w : Container(decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(16)), child: w))).toList()))),
]));

class _LeagueTile extends StatelessWidget {
  final String name;
  const _LeagueTile({required this.name});
  @override
  Widget build(BuildContext context) => Container(padding: const EdgeInsets.all(15), decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(16)), child: Row(children: [
    Container(width: 38, height: 38, decoration: BoxDecoration(color: panel2, borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.emoji_events_outlined, color: lime)),
    const SizedBox(width: 12), Expanded(child: Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13))),
    const Icon(Icons.chevron_right, color: muted),
  ]));
}

class _PlayerTile extends StatelessWidget {
  final String name, club, number, rating;
  const _PlayerTile({required this.name, required this.club, required this.number, required this.rating});
  @override
  Widget build(BuildContext context) => Container(padding: const EdgeInsets.all(13), decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(16)), child: Row(children: [
    Container(width: 44, height: 44, decoration: BoxDecoration(color: panel2, borderRadius: BorderRadius.circular(14)), child: Center(child: Text(number, style: const TextStyle(color: lime, fontSize: 17, fontWeight: FontWeight.w900)))),
    const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(name, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 13)), const SizedBox(height: 3), Text(club, style: const TextStyle(color: muted, fontSize: 10))])),
    Container(padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6), decoration: BoxDecoration(color: lime.withOpacity(.12), borderRadius: BorderRadius.circular(9)), child: Text(rating, style: const TextStyle(color: lime, fontWeight: FontWeight.w900))),
  ]));
}
