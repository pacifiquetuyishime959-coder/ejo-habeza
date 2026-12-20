import 'dart:async';
import 'package:flutter/material.dart';
import 'data/ejo_data.dart';

void main() {
  runApp(const EjoHabezaApp());
}

class EjoHabezaApp extends StatefulWidget {
  const EjoHabezaApp({super.key});

  @override
  State<EjoHabezaApp> createState() => _EjoHabezaAppState();
}

class _EjoHabezaAppState extends State<EjoHabezaApp> {
  bool _isKirundi = false;
  bool _entered = false;
  String _mainGoal = ejoGoalsFr.first;
  int _focusSessionsDone = 0;
  final List<EjoMission> _missions = initialEjoMissions
      .map((m) => EjoMission(
            id: m.id,
            titleFr: m.titleFr,
            titleRn: m.titleRn,
            minutes: m.minutes,
            done: m.done,
          ))
      .toList();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ejo Habeza',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1565C0),
          primary: const Color(0xFF1565C0),
          secondary: const Color(0xFFFF8F00),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF4F7FB),
      ),
      home: !_entered
          ? EjoWelcomeScreen(
              isKirundi: _isKirundi,
              selectedGoal: _mainGoal,
              onLanguageChanged: (v) {
                setState(() {
                  _isKirundi = v;
                  _mainGoal = v ? ejoGoalsRn.first : ejoGoalsFr.first;
                });
              },
              onGoalChanged: (g) => setState(() => _mainGoal = g),
              onEnter: () => setState(() => _entered = true),
            )
          : EjoMainShell(
              isKirundi: _isKirundi,
              mainGoal: _mainGoal,
              missions: _missions,
              focusSessionsDone: _focusSessionsDone,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onToggleMission: (index) {
                setState(() {
                  _missions[index].done = !_missions[index].done;
                });
              },
              onFocusComplete: () {
                setState(() {
                  _focusSessionsDone++;
                });
              },
              onBackHome: () => setState(() => _entered = false),
            ),
    );
  }
}

class EjoWelcomeScreen extends StatelessWidget {
  final bool isKirundi;
  final String selectedGoal;
  final ValueChanged<bool> onLanguageChanged;
  final ValueChanged<String> onGoalChanged;
  final VoidCallback onEnter;

  const EjoWelcomeScreen({
    super.key,
    required this.isKirundi,
    required this.selectedGoal,
    required this.onLanguageChanged,
    required this.onGoalChanged,
    required this.onEnter,
  });

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    final goals = rn ? ejoGoalsRn : ejoGoalsFr;
    final currentGoal = goals.contains(selectedGoal) ? selectedGoal : goals.first;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF0D47A1), Color(0xFF1976D2)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'EJO HABEZA',
                    style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    rn
                        ? '« Umwanya muto utazimiza, ubumenyi bwinshi, amahirwe menshi. »'
                        : '« Moins de temps perdu, plus de compétences, plus d’opportunités. »',
                    style: const TextStyle(color: Color(0xFFFFD54F), fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    rn
                        ? 'Telefone yawe irashobora kuba igikoresho co kwiga, gutera imbere no kwubaka kazoza kawe.'
                        : 'Ton téléphone peut devenir un instrument pour apprendre, développer tes talents et construire ton avenir.',
                    style: const TextStyle(color: Colors.white70, fontSize: 13.5, height: 1.35),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              rn ? 'Hitamwo ururimi' : 'Choisir la langue',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 8),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text('Français'), icon: Icon(Icons.language)),
                ButtonSegment(value: true, label: Text('Kirundi'), icon: Icon(Icons.translate)),
              ],
              selected: {rn},
              onSelectionChanged: (s) => onLanguageChanged(s.first),
            ),
            const SizedBox(height: 20),
            Text(
              rn ? 'Intumbero yanje nyamukuru' : 'Mon objectif principal',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: currentGoal,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                filled: true,
                fillColor: Colors.white,
              ),
              items: goals
                  .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                  .toList(),
              onChanged: (v) {
                if (v != null) onGoalChanged(v);
              },
            ),
            const SizedBox(height: 22),
            SizedBox(
              height: 54,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1565C0),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                icon: const Icon(Icons.rocket_launch),
                label: Text(
                  rn ? 'TANGURA URUGENDO RWANJE' : 'COMMENCER MON PARCOURS',
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
                onPressed: onEnter,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class EjoMainShell extends StatefulWidget {
  final bool isKirundi;
  final String mainGoal;
  final List<EjoMission> missions;
  final int focusSessionsDone;
  final ValueChanged<bool> onLanguageChanged;
  final ValueChanged<int> onToggleMission;
  final VoidCallback onFocusComplete;
  final VoidCallback onBackHome;

  const EjoMainShell({
    super.key,
    required this.isKirundi,
    required this.mainGoal,
    required this.missions,
    required this.focusSessionsDone,
    required this.onLanguageChanged,
    required this.onToggleMission,
    required this.onFocusComplete,
    required this.onBackHome,
  });

  @override
  State<EjoMainShell> createState() => _EjoMainShellState();
}

class _EjoMainShellState extends State<EjoMainShell> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final pages = [
      EjoDashboardScreen(
        isKirundi: rn,
        mainGoal: widget.mainGoal,
        missions: widget.missions,
        focusSessionsDone: widget.focusSessionsDone,
        onToggleMission: widget.onToggleMission,
      ),
      EjoFocusTimerScreen(
        isKirundi: rn,
        onComplete: widget.onFocusComplete,
      ),
      EjoAcademyScreen(isKirundi: rn),
      EjoProgressScreen(
        isKirundi: rn,
        missions: widget.missions,
        focusSessionsDone: widget.focusSessionsDone,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
        title: const Text('Ejo Habeza', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(icon: const Icon(Icons.home_outlined), onPressed: widget.onBackHome),
          TextButton(
            onPressed: () => widget.onLanguageChanged(!rn),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
              child: Text(
                rn ? 'FR' : 'RN',
                style: const TextStyle(color: Color(0xFF1565C0), fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ),
          ),
        ],
      ),
      body: pages[_tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.dashboard_outlined),
            selectedIcon: const Icon(Icons.dashboard),
            label: rn ? 'Intango' : 'Tableau',
          ),
          NavigationDestination(
            icon: const Icon(Icons.timer_outlined),
            selectedIcon: const Icon(Icons.timer),
            label: rn ? 'Focus' : 'Focus',
          ),
          NavigationDestination(
            icon: const Icon(Icons.menu_book_outlined),
            selectedIcon: const Icon(Icons.menu_book),
            label: rn ? 'Inyigisho' : 'Académie',
          ),
          NavigationDestination(
            icon: const Icon(Icons.emoji_events_outlined),
            selectedIcon: const Icon(Icons.emoji_events),
            label: rn ? 'Iterambere' : 'Progrès',
          ),
        ],
      ),
    );
  }
}

class EjoDashboardScreen extends StatelessWidget {
  final bool isKirundi;
  final String mainGoal;
  final List<EjoMission> missions;
  final int focusSessionsDone;
  final ValueChanged<int> onToggleMission;

  const EjoDashboardScreen({
    super.key,
    required this.isKirundi,
    required this.mainGoal,
    required this.missions,
    required this.focusSessionsDone,
    required this.onToggleMission,
  });

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    final doneCount = missions.where((m) => m.done).length;
    final totalMinutes = missions
        .where((m) => m.done)
        .fold<int>(0, (sum, m) => sum + m.minutes);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: const Color(0xFFE3F2FD),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  rn ? 'INTUMBERO YANJE' : 'MON OBJECTIF PRINCIPAL',
                  style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: Color(0xFF0D47A1)),
                ),
                const SizedBox(height: 4),
                Text(mainGoal, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1565C0))),
                const SizedBox(height: 8),
                Text(
                  rn
                      ? '« Ubumenyi bwose uronse uyu musi butegura amahirwe y’ejo. »'
                      : '« Chaque compétence acquise aujourd’hui prépare une opportunité pour demain. »',
                  style: const TextStyle(fontSize: 12.5, fontStyle: FontStyle.italic, color: Colors.black87),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    children: [
                      Text('$doneCount / ${missions.length}', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF1565C0))),
                      Text(rn ? 'Ibikorwa' : 'Missions', style: const TextStyle(fontSize: 12, color: Colors.black54)),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    children: [
                      Text('$totalMinutes min', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFFFF8F00))),
                      Text(rn ? 'Kwiga' : 'Apprentissage', style: const TextStyle(fontSize: 12, color: Colors.black54)),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          rn ? 'IBIKORWA VY’UYU MUSI' : 'MISSIONS DU JOUR',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFF0D47A1)),
        ),
        const SizedBox(height: 8),
        ...List.generate(missions.length, (i) {
          final m = missions[i];
          return Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: CheckboxListTile(
              value: m.done,
              onChanged: (_) => onToggleMission(i),
              title: Text(
                rn ? m.titleRn : m.titleFr,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  decoration: m.done ? TextDecoration.lineThrough : null,
                ),
              ),
              subtitle: Text('${m.minutes} min'),
              activeColor: const Color(0xFF1565C0),
            ),
          );
        }),
      ],
    );
  }
}

class EjoFocusTimerScreen extends StatefulWidget {
  final bool isKirundi;
  final VoidCallback onComplete;

  const EjoFocusTimerScreen({super.key, required this.isKirundi, required this.onComplete});

  @override
  State<EjoFocusTimerScreen> createState() => _EjoFocusTimerScreenState();
}

class _EjoFocusTimerScreenState extends State<EjoFocusTimerScreen> {
  int _selectedMinutes = 25;
  int _remainingSeconds = 25 * 60;
  Timer? _timer;
  bool _running = false;

  void _setDuration(int mins) {
    _timer?.cancel();
    setState(() {
      _selectedMinutes = mins;
      _remainingSeconds = mins * 60;
      _running = false;
    });
  }

  void _toggleTimer() {
    if (_running) {
      _timer?.cancel();
      setState(() => _running = false);
      return;
    }
    setState(() => _running = true);
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_remainingSeconds <= 1) {
        t.cancel();
        setState(() {
          _remainingSeconds = 0;
          _running = false;
        });
        widget.onComplete();
      } else {
        setState(() => _remainingSeconds--);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final mins = (_remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final secs = (_remainingSeconds % 60).toString().padLeft(2, '0');

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          rn ? 'UMWANYA WO KWITONDA' : 'MODE CONCENTRATION',
          textAlign: TextAlign.center,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Color(0xFF0D47A1)),
        ),
        const SizedBox(height: 12),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 10,
          children: [25, 45, 60].map((m) {
            final selected = _selectedMinutes == m;
            return ChoiceChip(
              label: Text('$m min'),
              selected: selected,
              onSelected: (_) => _setDuration(m),
            );
          }).toList(),
        ),
        const SizedBox(height: 30),
        Center(
          child: Container(
            width: 210,
            height: 210,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFF1565C0), width: 6),
            ),
            alignment: Alignment.center,
            child: Text(
              '$mins:$secs',
              style: const TextStyle(fontSize: 46, fontWeight: FontWeight.bold, color: Color(0xFF0D47A1)),
            ),
          ),
        ),
        const SizedBox(height: 30),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1565C0),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              ),
              icon: Icon(_running ? Icons.pause : Icons.play_arrow),
              label: Text(_running ? (rn ? 'Hagarara' : 'Pause') : (rn ? 'Tangura' : 'Démarrer')),
              onPressed: _toggleTimer,
            ),
            const SizedBox(width: 12),
            OutlinedButton.icon(
              icon: const Icon(Icons.refresh),
              label: Text(rn ? 'Subiramwo' : 'Réinitialiser'),
              onPressed: () => _setDuration(_selectedMinutes),
            ),
          ],
        ),
      ],
    );
  }
}

class EjoAcademyScreen extends StatelessWidget {
  final bool isKirundi;
  const EjoAcademyScreen({super.key, required this.isKirundi});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: ejoCoursesList.length,
      itemBuilder: (context, i) {
        final c = ejoCoursesList[i];
        final lessons = rn ? c.lessonsRn : c.lessonsFr;
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ExpansionTile(
            initiallyExpanded: i == 0,
            leading: Text(c.icon, style: const TextStyle(fontSize: 26)),
            title: Text(rn ? c.titleRn : c.titleFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: lessons
                      .map((l) => Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Text('• $l', style: const TextStyle(fontSize: 13.5, height: 1.35)),
                          ))
                      .toList(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class EjoProgressScreen extends StatelessWidget {
  final bool isKirundi;
  final List<EjoMission> missions;
  final int focusSessionsDone;

  const EjoProgressScreen({
    super.key,
    required this.isKirundi,
    required this.missions,
    required this.focusSessionsDone,
  });

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    final doneCount = missions.where((m) => m.done).length;
    final progress = missions.isEmpty ? 0.0 : doneCount / missions.length;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: const Color(0xFFFFF8E1),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  rn ? 'AHO UGEZE UYU MUSI' : 'PROGRESSION DU JOUR',
                  style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFE65100)),
                ),
                const SizedBox(height: 10),
                LinearProgressIndicator(
                  value: progress,
                  minHeight: 10,
                  borderRadius: BorderRadius.circular(8),
                  color: const Color(0xFFFF8F00),
                  backgroundColor: Colors.white,
                ),
                const SizedBox(height: 8),
                Text('${(progress * 100).round()} % ($doneCount / ${missions.length} ${rn ? 'ibikorwa' : 'missions'})'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: ListTile(
            leading: const Icon(Icons.timer, color: Color(0xFF1565C0)),
            title: Text(rn ? 'Umwanya wa Focus wahejeje' : 'Séances de concentration terminées'),
            trailing: Text('$focusSessionsDone', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ),
        ),
        const SizedBox(height: 12),
        Text(rn ? 'IMPUSHA' : 'BADGES', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
        const SizedBox(height: 8),
        Card(
          child: ListTile(
            leading: Icon(doneCount >= 1 ? Icons.star : Icons.star_border, color: Colors.amber),
            title: Text(rn ? 'Umutanguruzi mwiza' : 'Premier pas accompli'),
            subtitle: Text(rn ? 'Heza igikorwa 1 c’uyu musi.' : 'Terminer au moins 1 mission aujourd’hui.'),
          ),
        ),
        Card(
          child: ListTile(
            leading: Icon(doneCount == missions.length ? Icons.emoji_events : Icons.emoji_events_outlined, color: Colors.orange),
            title: Text(rn ? 'Umwigishwa afise indero' : 'Apprenant discipliné'),
            subtitle: Text(rn ? 'Heza ibikorwa vyose vy’uyu musi.' : 'Terminer toutes les missions du jour.'),
          ),
        ),
      ],
    );
  }
}
