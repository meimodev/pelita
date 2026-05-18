import 'package:pelita_shared/pelita_shared.dart';

const homeFeedId = <HomeFeedItem>[
  HomeFeedItem(
    type: ContentType.sermon,
    title: 'Pengharapan di tengah badai',
    author: 'Pdt. Surya Wijaya',
    theme: 'Pengharapan',
    len: '18 min',
    ups: 84,
    ai: false,
  ),
  HomeFeedItem(
    type: ContentType.song,
    title: 'Pelita kakiku',
    author: 'Ayu Wijaya',
    theme: 'Penyembahan',
    len: '4 min',
    ups: 142,
  ),
  HomeFeedItem(
    type: ContentType.game,
    title: 'Bisikan di lingkaran',
    author: 'Ruth Halim',
    theme: 'Komunitas',
    len: '12 min',
    ups: 36,
    ai: true,
  ),
  HomeFeedItem(
    type: ContentType.sermon,
    title: 'Dipegang oleh tangan-Nya',
    author: 'Pdt. Markus Liem',
    theme: 'Roma 8',
    len: '22 min',
    ups: 58,
  ),
  HomeFeedItem(
    type: ContentType.song,
    title: 'Kasih yang tak berkesudahan',
    author: 'JPCC Worship',
    theme: 'Kasih karunia',
    len: '5 min',
    ups: 211,
  ),
  HomeFeedItem(
    type: ContentType.game,
    title: 'Peta harta karun',
    author: 'Tim Anak Bethel',
    theme: 'Anak-anak',
    len: '15 min',
    ups: 19,
  ),
];

PlanElement starterPrayer({String time = '09:00'}) => PlanElement(
  type: 'prayer',
  time: time,
  dur: '3 min',
  title: 'Doa pembukaan',
  sub: 'Memanggil hadirat Tuhan',
  ai: true,
);

PlanElement starterOpeningSong({String time = '09:03'}) => const PlanElement(
  type: 'song',
  time: '09:03',
  dur: '4 min',
  title: 'Pelita kakiku',
  sub: 'Ayu Wijaya · Kunci G',
  ai: true,
);

PlanElement starterGame({String time = '09:07'}) => const PlanElement(
  type: 'game',
  time: '09:07',
  dur: '12 min',
  title: 'Bisikan di lingkaran',
  sub: 'Ruth Halim · Energi sedang',
  ai: true,
);

PlanElement starterSermon({String time = '09:19'}) => const PlanElement(
  type: 'sermon',
  time: '09:19',
  dur: '18 min',
  title: 'Pengharapan di tengah badai',
  sub: 'Pdt. Surya · Roma 8:18–28',
  ai: true,
);

PlanElement starterBlessing({String time = '09:37'}) => const PlanElement(
  type: 'prayer',
  time: '09:37',
  dur: '2 min',
  title: 'Berkat untuk dibawa pulang',
  sub: 'Dirancang Pelita · dapat diedit',
  ai: true,
);

List<PlanElement> starterProposalId() => [
  starterPrayer(),
  starterOpeningSong(),
  starterGame(),
  starterSermon(),
  starterBlessing(),
];

const songAlternativesId = <PlanElement>[
  PlanElement(
    type: 'song',
    time: '09:03',
    dur: '5 min',
    title: 'Kasih yang tak berkesudahan',
    sub: 'JPCC Worship · Kunci D',
    ai: true,
  ),
  PlanElement(
    type: 'song',
    time: '09:03',
    dur: '4 min',
    title: 'Bapa Engkau sungguh baik',
    sub: 'Nikita · Kunci C',
    ai: true,
  ),
  PlanElement(
    type: 'song',
    time: '09:03',
    dur: '6 min',
    title: 'Kau yang terindah',
    sub: 'Sari Simorangkir · Kunci G',
    ai: true,
  ),
];

const gameAlternativesId = <PlanElement>[
  PlanElement(
    type: 'game',
    time: '09:07',
    dur: '10 min',
    title: 'Kursi musik bersaksi',
    sub: 'Energi tinggi · 12–20 orang',
    ai: true,
  ),
  PlanElement(
    type: 'game',
    time: '09:07',
    dur: '15 min',
    title: 'Peta harta karun',
    sub: 'Tim · Energi sedang',
    ai: true,
  ),
  PlanElement(
    type: 'game',
    time: '09:07',
    dur: '8 min',
    title: 'Tebak ayat',
    sub: 'Energi rendah · semua usia',
    ai: true,
  ),
];

const sermonAlternativesId = <PlanElement>[
  PlanElement(
    type: 'sermon',
    time: '09:19',
    dur: '20 min',
    title: 'Damai sejahtera yang melampaui',
    sub: 'Pdt. Anna Suryadi · Filipi 4',
    ai: true,
  ),
  PlanElement(
    type: 'sermon',
    time: '09:19',
    dur: '16 min',
    title: 'Akar yang dalam',
    sub: 'Pdt. Markus Liem · Yeremia 17',
    ai: true,
  ),
  PlanElement(
    type: 'sermon',
    time: '09:19',
    dur: '22 min',
    title: 'Ketika langit terasa diam',
    sub: 'Pdt. Surya · Mazmur 13',
    ai: true,
  ),
];

const prayerAlternativesId = <PlanElement>[
  PlanElement(
    type: 'prayer',
    time: '09:37',
    dur: '2 min',
    title: 'Berkat Bilangan 6',
    sub: 'Tradisional · dibaca bersama',
  ),
  PlanElement(
    type: 'prayer',
    time: '09:37',
    dur: '3 min',
    title: 'Doa pengutusan',
    sub: 'Dirancang Pelita · dapat diedit',
    ai: true,
  ),
  PlanElement(
    type: 'prayer',
    time: '09:37',
    dur: '1 min',
    title: 'Hening sejenak',
    sub: 'Renungan pribadi',
  ),
];

List<PlanElement> swapAlternativesId(String type) {
  switch (type) {
    case 'song':
      return songAlternativesId;
    case 'game':
      return gameAlternativesId;
    case 'sermon':
      return sermonAlternativesId;
    case 'prayer':
      return prayerAlternativesId;
    default:
      return const [];
  }
}

const sermonExcerptId =
    'Saudara, badai tidak selalu reda saat kita berdoa. Kadang Tuhan menenangkan badai, kadang Ia menenangkan kita di dalamnya. '
    'Murid-murid di perahu malam itu lupa bahwa yang tidur di buritan adalah Tuhan atas angin dan ombak. '
    'Mereka takut karena melihat gelombang lebih besar daripada melihat Dia yang bersama mereka. '
    'Mungkin sebagian dari kita datang pagi ini dengan beban yang sama: pekerjaan yang tidak pasti, '
    'rumah yang sunyi, doa yang terasa belum dijawab. '
    'Roma 8 mengingatkan kita: tidak ada satu pun yang dapat memisahkan kita dari kasih Kristus — '
    'bukan kesusahan, bukan kesesakan, bukan ketakutan akan hari esok. '
    'Pengharapan kita bukan pada langit yang cerah, melainkan pada Tangan yang memegang kita ketika langit gelap. '
    'Yesus tidak menjanjikan laut yang selalu tenang. Ia menjanjikan diri-Nya — di perahu, di badai, di pelabuhan. '
    'Minggu ini, mari kita berjalan pulang dengan satu keyakinan yang sederhana namun teguh: kita dipegang, dan kita tidak akan dilepaskan.';

const seedPastPlansId = <Map<String, dynamic>>[
  {
    'date': '5 Mei 2026',
    'theme': 'Kasih karunia yang cukup',
    'n': '5',
    'dur': '52 min',
  },
  {
    'date': '28 Apr 2026',
    'theme': 'Berjalan dalam terang',
    'n': '6',
    'dur': '58 min',
  },
];
