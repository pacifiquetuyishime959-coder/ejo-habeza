class EjoMission {
  final String id;
  final String titleFr;
  final String titleRn;
  final int minutes;
  bool done;

  EjoMission({
    required this.id,
    required this.titleFr,
    required this.titleRn,
    required this.minutes,
    this.done = false,
  });
}

class EjoCourse {
  final String id;
  final String icon;
  final String titleFr;
  final String titleRn;
  final List<String> lessonsFr;
  final List<String> lessonsRn;

  const EjoCourse({
    required this.id,
    required this.icon,
    required this.titleFr,
    required this.titleRn,
    required this.lessonsFr,
    required this.lessonsRn,
  });
}

const List<String> ejoGoalsFr = [
  'Apprendre l’anglais',
  'Maîtriser Excel & informatique',
  'Préparer mon CV & emploi',
  'Lancer une petite entreprise',
  'Mieux organiser mon temps',
  'Améliorer mes résultats scolaires',
];

const List<String> ejoGoalsRn = [
  'Kwiga icongereza',
  'Kwiga Excel n’ubuhinga',
  'Gutegura CV n’akazi',
  'Gutangura umushinga muto',
  'Gutunganya neza umwanya wanje',
  'Kwiga neza kw’ishure',
];

final List<EjoMission> initialEjoMissions = [
  EjoMission(
    id: 'M1',
    titleFr: 'Lire 5 pages d’un livre ou guide pratique',
    titleRn: 'Gusoma impapuro 5 z’igitabo',
    minutes: 15,
  ),
  EjoMission(
    id: 'M2',
    titleFr: 'Apprendre 10 nouveaux mots en anglais',
    titleRn: 'Kwiga amajambo 10 mashasha mu congereza',
    minutes: 15,
  ),
  EjoMission(
    id: 'M3',
    titleFr: 'Suivre une leçon d’informatique ou entrepreneuriat',
    titleRn: 'Kwiga icigwa c’ubuhinga canke ubudandaji',
    minutes: 25,
  ),
  EjoMission(
    id: 'M4',
    titleFr: 'Avancer sur mon CV ou mon projet personnel',
    titleRn: 'Gukora kuri CV canke umushinga wanje',
    minutes: 30,
  ),
];

const List<EjoCourse> ejoCoursesList = [
  EjoCourse(
    id: 'C1',
    icon: '💻',
    titleFr: 'Informatique & Outils numériques',
    titleRn: 'Ubuhinga n’imashini',
    lessonsFr: [
      'Définir un objectif clair avant d’ouvrir son téléphone ou son ordinateur.',
      'Maîtriser les bases d’Excel : tableaux simples, sommes et suivi de budget.',
      'Utiliser Internet pour rechercher des formations et des opportunités vérifiées.',
    ],
    lessonsRn: [
      'Gira intumbero imbere yo gufungura telefone.',
      'Iga gutunganya amakuru n’amafaranga ukoresheje Excel.',
      'Koresha interineti mu kurondera inyigisho n’akazi vy’ukuri.',
    ],
  ),
  EjoCourse(
    id: 'C2',
    icon: '🗣️',
    titleFr: 'Anglais pratique',
    titleRn: 'Icongereza c’ubuzima bwa misi yose',
    lessonsFr: [
      'Se présenter clairement en entretien : nom, études, compétences et objectifs.',
      'Apprendre 10 mots utiles par jour et les utiliser dans une phrase courte.',
      'Écouter et répéter à voix haute pendant 15 minutes chaque jour.',
    ],
    lessonsRn: [
      'Wimenyekanishe neza mu kiganiro c’akazi mu congereza.',
      'Iga amajambo 10 ku musi uyakoreshe mu nteruro.',
      'Umviriza kandi usubiremwo iminota 15 ku musi.',
    ],
  ),
  EjoCourse(
    id: 'C3',
    icon: '🚀',
    titleFr: 'Entrepreneuriat & Projets',
    titleRn: 'Ubudandaji n’imishinga',
    lessonsFr: [
      'Identifier un besoin concret dans son quartier ou son école.',
      'Calculer les coûts réels avant de fixer un prix de vente.',
      'Commencer petit, tester avec ses premiers clients et noter chaque dépense.',
    ],
    lessonsRn: [
      'Raba ikibazo gikenewe gutorerwa inyishu muri karitiye.',
      'Harura amafaranga yose asohoka imbere yo gushiraho igiciro.',
      'Tangura buhoro, gerageza kandi wandike amafaranga yose.',
    ],
  ),
  EjoCourse(
    id: 'C4',
    icon: '🎯',
    titleFr: 'Discipline & Gestion du temps',
    titleRn: 'Gutunganya umwanya n’indero',
    lessonsFr: [
      'Réserver chaque jour au moins 30 minutes sans réseaux sociaux pour apprendre.',
      'Utiliser des séances de concentration de 25 minutes suivies d’une courte pause.',
      'Faire le bilan de ses progrès chaque dimanche sans se décourager.',
    ],
    lessonsRn: [
      'Shira iminota 30 ku musi yo kwiga udafunguye imbuga ngurukanabumenyi.',
      'Kora iminota 25 witonze hanyuma uruhuke gatoya.',
      'Raba aho ugeze buri w’imana utacitse intege.',
    ],
  ),
];
