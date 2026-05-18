import 'package:pelita_shared/pelita_shared.dart';

const homeFeedEn = <HomeFeedItem>[
  HomeFeedItem(
    type: ContentType.sermon,
    title: 'Hope in the storm',
    author: 'Ps. Surya Wijaya',
    theme: 'Hope',
    len: '18 min',
    ups: 84,
    ai: false,
  ),
  HomeFeedItem(
    type: ContentType.song,
    title: 'Lamp unto my feet',
    author: 'Ayu Wijaya',
    theme: 'Worship',
    len: '4 min',
    ups: 142,
  ),
  HomeFeedItem(
    type: ContentType.game,
    title: 'Whispers across the circle',
    author: 'Ruth Halim',
    theme: 'Community',
    len: '12 min',
    ups: 36,
    ai: true,
  ),
  HomeFeedItem(
    type: ContentType.sermon,
    title: 'Held in his hand',
    author: 'Ps. Markus Liem',
    theme: 'Romans 8',
    len: '22 min',
    ups: 58,
  ),
  HomeFeedItem(
    type: ContentType.song,
    title: 'Love that never ends',
    author: 'JPCC Worship',
    theme: 'Grace',
    len: '5 min',
    ups: 211,
  ),
  HomeFeedItem(
    type: ContentType.game,
    title: 'Treasure map',
    author: 'Bethel Kids Team',
    theme: 'Children',
    len: '15 min',
    ups: 19,
  ),
];

PlanElement starterPrayerEn() => const PlanElement(
  type: 'prayer',
  time: '09:00',
  dur: '3 min',
  title: 'Opening prayer',
  sub: 'Calling on the Lord',
  ai: true,
);

PlanElement starterOpeningSongEn() => const PlanElement(
  type: 'song',
  time: '09:03',
  dur: '4 min',
  title: 'Lamp unto my feet',
  sub: 'Ayu Wijaya · Key of G',
  ai: true,
);

PlanElement starterGameEn() => const PlanElement(
  type: 'game',
  time: '09:07',
  dur: '12 min',
  title: 'Whispers across the circle',
  sub: 'Ruth Halim · Medium energy',
  ai: true,
);

PlanElement starterSermonEn() => const PlanElement(
  type: 'sermon',
  time: '09:19',
  dur: '18 min',
  title: 'Hope in the storm',
  sub: 'Ps. Surya · Romans 8:18–28',
  ai: true,
);

PlanElement starterBlessingEn() => const PlanElement(
  type: 'prayer',
  time: '09:37',
  dur: '2 min',
  title: 'A blessing to take home',
  sub: 'Pelita-drafted · editable',
  ai: true,
);

List<PlanElement> starterProposalEn() => [
  starterPrayerEn(),
  starterOpeningSongEn(),
  starterGameEn(),
  starterSermonEn(),
  starterBlessingEn(),
];

const songAlternativesEn = <PlanElement>[
  PlanElement(
    type: 'song',
    time: '09:03',
    dur: '5 min',
    title: 'Love that never ends',
    sub: 'JPCC Worship · Key of D',
    ai: true,
  ),
  PlanElement(
    type: 'song',
    time: '09:03',
    dur: '4 min',
    title: 'Father, you are good',
    sub: 'Nikita · Key of C',
    ai: true,
  ),
  PlanElement(
    type: 'song',
    time: '09:03',
    dur: '6 min',
    title: 'You are the most beautiful',
    sub: 'Sari Simorangkir · Key of G',
    ai: true,
  ),
];

const gameAlternativesEn = <PlanElement>[
  PlanElement(
    type: 'game',
    time: '09:07',
    dur: '10 min',
    title: 'Musical chairs testimony',
    sub: 'High energy · 12–20 people',
    ai: true,
  ),
  PlanElement(
    type: 'game',
    time: '09:07',
    dur: '15 min',
    title: 'Treasure map',
    sub: 'Team · Medium energy',
    ai: true,
  ),
  PlanElement(
    type: 'game',
    time: '09:07',
    dur: '8 min',
    title: 'Guess the verse',
    sub: 'Low energy · all ages',
    ai: true,
  ),
];

const sermonAlternativesEn = <PlanElement>[
  PlanElement(
    type: 'sermon',
    time: '09:19',
    dur: '20 min',
    title: 'Peace that surpasses',
    sub: 'Ps. Anna Suryadi · Philippians 4',
    ai: true,
  ),
  PlanElement(
    type: 'sermon',
    time: '09:19',
    dur: '16 min',
    title: 'Roots that run deep',
    sub: 'Ps. Markus Liem · Jeremiah 17',
    ai: true,
  ),
  PlanElement(
    type: 'sermon',
    time: '09:19',
    dur: '22 min',
    title: 'When heaven feels silent',
    sub: 'Ps. Surya · Psalm 13',
    ai: true,
  ),
];

const prayerAlternativesEn = <PlanElement>[
  PlanElement(
    type: 'prayer',
    time: '09:37',
    dur: '2 min',
    title: 'Numbers 6 blessing',
    sub: 'Traditional · read together',
  ),
  PlanElement(
    type: 'prayer',
    time: '09:37',
    dur: '3 min',
    title: 'Sending prayer',
    sub: 'Pelita-drafted · editable',
    ai: true,
  ),
  PlanElement(
    type: 'prayer',
    time: '09:37',
    dur: '1 min',
    title: 'A moment of silence',
    sub: 'Personal reflection',
  ),
];

List<PlanElement> swapAlternativesEn(String type) {
  switch (type) {
    case 'song':
      return songAlternativesEn;
    case 'game':
      return gameAlternativesEn;
    case 'sermon':
      return sermonAlternativesEn;
    case 'prayer':
      return prayerAlternativesEn;
    default:
      return const [];
  }
}

const sermonExcerptEn =
    'Friends, storms do not always settle when we pray. Sometimes the Lord stills the storm; sometimes he stills us inside it. '
    'The disciples in the boat that night forgot that the one asleep at the stern was Lord over wind and waves. '
    'They were afraid because they were watching the swell instead of watching him beside them. '
    'Maybe some of us came in this morning with the same weight: work that is uncertain, '
    'a home that is quiet, a prayer that feels unanswered. '
    'Romans 8 reminds us that nothing can separate us from the love of Christ — '
    'not hardship, not anguish, not fear of tomorrow. '
    'Our hope is not in clear skies, but in the Hand that holds us when the skies go dark. '
    'Jesus did not promise a calm sea. He promised himself — in the boat, in the storm, and at the shore. '
    'This week, may we walk home with one simple, steady conviction: we are held, and we will not be let go.';

const seedPastPlansEn = <Map<String, dynamic>>[
  {
    'date': 'May 5, 2026',
    'theme': 'Grace that is enough',
    'n': '5',
    'dur': '52 min',
  },
  {
    'date': 'Apr 28, 2026',
    'theme': 'Walking in the light',
    'n': '6',
    'dur': '58 min',
  },
];
