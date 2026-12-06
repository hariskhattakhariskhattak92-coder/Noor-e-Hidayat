import 'package:flutter/material.dart';

void main() => runApp(const NoorApp());

class NoorApp extends StatefulWidget {
  const NoorApp({super.key});
  @override
  State<NoorApp> createState() => _NoorAppState();
}

class _NoorAppState extends State<NoorApp> {
  int language = 0; // 0 Urdu, 1 English, 2 Arabic
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Noor-e-Hidayat',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF087443),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF7F8F2),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF075C39),
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: HomePage(
        language: language,
        onLanguageChanged: (value) => setState(() => language = value),
      ),
    );
  }
}

class Feature {
  final String en;
  final String ur;
  final IconData icon;
  final String detailEn;
  final String detailUr;
  const Feature(this.en, this.ur, this.icon, this.detailEn, this.detailUr);
}

const features = <Feature>[
  Feature('Quran', 'قرآن پاک', Icons.menu_book, 'Read and listen to the Quran. Verified Arabic text and Urdu translation will be added with the content pack.', 'قرآن پاک کی تلاوت اور مطالعہ۔ مستند عربی متن اور اردو ترجمہ مواد کے پیک کے ساتھ شامل کیا جائے گا۔'),
  Feature('Prayer Times', 'نماز کے اوقات', Icons.mosque, 'Prayer times need your selected city and a verified calculation method.', 'نماز کے اوقات کے لیے شہر اور مستند حسابی طریقہ منتخب کرنا ضروری ہے۔'),
  Feature('Duas & Adhkar', 'دعائیں اور اذکار', Icons.volunteer_activism, 'A collection of daily duas and adhkar with references will be provided.', 'روزمرہ دعائیں اور اذکار حوالوں کے ساتھ شامل کیے جائیں گے۔'),
  Feature('Digital Tasbih', 'ڈیجیٹل تسبیح', Icons.circle_outlined, 'A simple counter that works offline.', 'سادہ تسبیح کاؤنٹر، جو آف لائن بھی کام کرتا ہے۔'),
  Feature('Hadith', 'احادیث', Icons.auto_stories, 'Hadith content will include collection names and references.', 'احادیث کے ساتھ کتاب اور حدیث کا حوالہ دیا جائے گا۔'),
  Feature('Islamic Calendar', 'اسلامی کیلنڈر', Icons.calendar_month, 'Hijri dates can vary by local moon sighting.', 'ہجری تاریخ مقامی رویتِ ہلال کے مطابق مختلف ہو سکتی ہے۔'),
  Feature('Hajj & Umrah', 'حج و عمرہ', Icons.flight_takeoff, 'Step-by-step learning guides.', 'مرحلہ وار رہنمائی۔'),
  Feature('Settings', 'ترتیبات', Icons.settings, 'Language and app preferences.', 'زبان اور ایپ کی ترجیحات۔'),
];

class HomePage extends StatefulWidget {
  final int language;
  final ValueChanged<int> onLanguageChanged;
  const HomePage({super.key, required this.language, required this.onLanguageChanged});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int tab = 0;
  int count = 0;

  String t(String en, String ur, [String ar = '']) => widget.language == 0 ? ur : (widget.language == 1 ? en : (ar.isEmpty ? en : ar));

  @override
  Widget build(BuildContext context) {
    final pages = [
      _homeContent(),
      _tasbihContent(),
      _aboutContent(),
    ];
    return Scaffold(
      appBar: AppBar(
        title: const Text('نورِ ہدایت | Noor-e-Hidayat'),
        actions: [
          TextButton(
            onPressed: () => widget.onLanguageChanged((widget.language + 1) % 3),
            child: Text(widget.language == 0 ? 'EN' : (widget.language == 1 ? 'عربي' : 'اردو'),
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
      body: pages[tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (i) => setState(() => tab = i),
        destinations: [
          NavigationDestination(icon: const Icon(Icons.home_outlined), label: t('Home', 'ہوم', 'الرئيسية')),
          NavigationDestination(icon: const Icon(Icons.circle_outlined), label: t('Tasbih', 'تسبیح', 'التسبيح')),
          NavigationDestination(icon: const Icon(Icons.info_outline), label: t('About', 'تعارف', 'حول التطبيق')),
        ],
      ),
    );
  }

  Widget _homeContent() => ListView(
    padding: const EdgeInsets.all(16),
    children: [
      Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          gradient: const LinearGradient(
            colors: [Color(0xFF064B31), Color(0xFF0C8A55)],
            begin: Alignment.topLeft, end: Alignment.bottomRight,
          ),
        ),
        child: Column(children: [
          const Icon(Icons.nightlight_round, color: Color(0xFFFFD76A), size: 38),
          const SizedBox(height: 8),
          Text(t('Faith • Knowledge • Peace', 'ایمان • علم • سکون', 'إيمان • علم • سلام'),
            style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          Text(t('Your Islamic companion', 'آپ کا اسلامی ساتھی', 'رفيقك الإسلامي'),
            style: const TextStyle(color: Colors.white70)),
        ]),
      ),
      const SizedBox(height: 18),
      Text(t('Explore', 'اہم سہولیات', 'استكشف'),
        style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold, color: Color(0xFF075C39))),
      const SizedBox(height: 10),
      GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: features.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.18),
        itemBuilder: (context, i) {
          final f = features[i];
          return InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: () {
              if (i == 3) { setState(() => tab = 1); return; }
              Navigator.push(context, MaterialPageRoute(
                builder: (_) => FeaturePage(feature: f, language: widget.language)));
            },
            child: Ink(
              decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(18),
                border: Border.all(color: const Color(0xFFDCE8DE)),
                boxShadow: const [BoxShadow(color: Color(0x10000000), blurRadius: 8, offset: Offset(0, 3))],
              ),
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                Icon(f.icon, size: 34, color: const Color(0xFF087443)),
                const SizedBox(height: 9),
                Text(t(f.en, f.ur), textAlign: TextAlign.center,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ]),
            ),
          );
        },
      ),
      const SizedBox(height: 18),
      Text(t('Works offline: app interface and tasbih', 'آف لائن: ایپ کا بنیادی انٹرفیس اور تسبیح'),
        textAlign: TextAlign.center, style: const TextStyle(color: Colors.black54)),
    ],
  );

  Widget _tasbihContent() => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Text(t('Digital Tasbih', 'ڈیجیٹل تسبیح', 'المسبحة الرقمية'),
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF075C39))),
        const SizedBox(height: 28),
        Container(
          width: 190, height: 190,
          decoration: BoxDecoration(shape: BoxShape.circle, color: const Color(0xFFE4F1E8),
            border: Border.all(color: const Color(0xFF087443), width: 5)),
          child: Center(child: Text('$count',
            style: const TextStyle(fontSize: 58, fontWeight: FontWeight.bold, color: Color(0xFF075C39)))),
        ),
        const SizedBox(height: 28),
        FilledButton.icon(
          style: FilledButton.styleFrom(backgroundColor: const Color(0xFF087443), padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16)),
          onPressed: () => setState(() => count++),
          icon: const Icon(Icons.add), label: Text(t('Count', 'گنتی کریں', 'عدّ')),
        ),
        TextButton.icon(
          onPressed: () => setState(() => count = 0),
          icon: const Icon(Icons.refresh), label: Text(t('Reset', 'دوبارہ صفر کریں', 'إعادة ضبط')),
        ),
      ]),
    ),
  );

  Widget _aboutContent() => Padding(
    padding: const EdgeInsets.all(24),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Icon(Icons.mosque, size: 54, color: Color(0xFF087443)),
      const SizedBox(height: 12),
      const Text('Noor-e-Hidayat', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      Text(t('A trilingual Islamic app starter for learning and daily worship.',
        'سیکھنے اور روزمرہ عبادات کے لیے تین زبانوں کی اسلامی ایپ کا ابتدائی ورژن۔',
        'تطبيق إسلامي بثلاث لغات للتعلم والعبادة اليومية.')),
      const SizedBox(height: 16),
      Text(t('Content note', 'مواد سے متعلق اہم بات', 'ملاحظة حول المحتوى'),
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
      Text(t('Quran, hadith, prayer-time calculations and Hijri dates must be checked against reliable sources before release. This starter does not invent religious text or live timings.',
        'اشاعت سے پہلے قرآن، احادیث، نماز کے اوقات اور ہجری تاریخ کو مستند ذرائع سے جانچنا ضروری ہے۔ اس ابتدائی ورژن میں دینی متن یا براہِ راست اوقات خود سے شامل نہیں کیے گئے۔',
        'يجب التحقق من القرآن والحديث ومواقيت الصلاة والتاريخ الهجري من مصادر موثوقة قبل النشر.')),
    ]),
  );
}

class FeaturePage extends StatelessWidget {
  final Feature feature;
  final int language;
  const FeaturePage({super.key, required this.feature, required this.language});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(urdu ? feature.ur : feature.en)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(feature.icon, size: 64, color: const Color(0xFF087443)),
            const SizedBox(height: 18),
            Text(language == 0 ? feature.ur : feature.en,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Text(language == 0 ? feature.detailUr : feature.detailEn,
              textAlign: TextAlign.center, style: const TextStyle(fontSize: 17, height: 1.5)),
            const SizedBox(height: 20),
            const Chip(label: Text('Starter version')),
          ]),
        ),
      ),
    );
  }
}
