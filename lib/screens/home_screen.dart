import 'package:flutter/material.dart';
import '../data/surahs.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int tab = 0;
  @override
  Widget build(BuildContext context) {
    const pages = [EditorScreen(), LibraryScreen(), AboutScreen()];
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Row(children: [Icon(Icons.auto_awesome, color: Color(0xFFC9A45C)), SizedBox(width: 10), Text('آياتي', style: TextStyle(fontWeight: FontWeight.bold))])),
        body: SafeArea(child: pages[tab]),
        bottomNavigationBar: NavigationBar(
          selectedIndex: tab,
          onDestinationSelected: (v) => setState(() => tab = v),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.movie_creation_outlined), selectedIcon: Icon(Icons.movie_creation), label: 'إنشاء فيديو'),
            NavigationDestination(icon: Icon(Icons.video_library_outlined), label: 'مكتبتي'),
            NavigationDestination(icon: Icon(Icons.info_outline), label: 'عن التطبيق'),
          ],
        ),
      ),
    );
  }
}

class EditorScreen extends StatefulWidget {
  const EditorScreen({super.key});
  @override
  State<EditorScreen> createState() => _EditorScreenState();
}

class _EditorScreenState extends State<EditorScreen> {
  SurahInfo selected = surahs[77];
  final from = TextEditingController(text: '1');
  final to = TextEditingController(text: '40');
  String reciter = 'مشاري العفاسي', ratio = '9:16', resolution = '1080p', background = 'أخضر داكن';
  bool tafsir = false;
  int get start => int.tryParse(from.text) ?? 0;
  int get end => int.tryParse(to.text) ?? 0;
  bool get valid => start >= 1 && end >= start && end <= selected.ayahCount;
  @override
  void dispose() { from.dispose(); to.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(16), children: [
    const Text('اصنع فيديو قرآنيًا', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
    const SizedBox(height: 5), const Text('اختر السورة والقارئ وجهّز تصميم الفيديو.', style: TextStyle(color: Colors.white60)),
    const SizedBox(height: 18), _heading('1. اختيار الآيات'),
    _panel(Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('السورة', style: TextStyle(color: Color(0xFFC9A45C))), const SizedBox(height: 8),
      DropdownButtonFormField<SurahInfo>(value: selected, isExpanded: true, items: surahs.map((s) => DropdownMenuItem(value: s, child: Text('${s.number}. ${s.name}  •  ${s.ayahCount} آية'))).toList(), onChanged: (s) { if (s != null) setState(() { selected = s; from.text = '1'; to.text = s.ayahCount.toString(); }); }),
      const SizedBox(height: 12), Row(children: [Expanded(child: _number('من آية', from)), const SizedBox(width: 10), Expanded(child: _number('إلى آية', to))]),
      if (!valid) const Padding(padding: EdgeInsets.only(top: 8), child: Text('نطاق الآيات غير صحيح.', style: TextStyle(color: Colors.orangeAccent))),
    ])),
    const SizedBox(height: 14), _heading('2. القارئ والصوت'),
    _panel(Column(children: [
      DropdownButtonFormField<String>(value: reciter, isExpanded: true, decoration: const InputDecoration(prefixIcon: Icon(Icons.mic)), items: const ['مشاري العفاسي','محمود خليل الحصري - مرتل','عبدالرحمن السديس','ماهر المعيقلي'].map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(), onChanged: (v) => setState(() => reciter = v ?? reciter)),
      const SizedBox(height: 10), const Text('اختيار القارئ هنا إعداد مبدئي؛ لم يتم ربط ملفات صوتية بعد.', style: TextStyle(fontSize: 12, color: Colors.white60)),
    ])),
    const SizedBox(height: 14), _heading('3. تصميم الفيديو'),
    _panel(Column(children: [
      _choice('أبعاد الفيديو', Icons.aspect_ratio, ratio, const ['9:16','16:9','1:1','4:5'], (v) => setState(() => ratio = v)),
      const SizedBox(height: 12), _choice('الجودة', Icons.high_quality, resolution, const ['720p','1080p','1440p'], (v) => setState(() => resolution = v)),
      const SizedBox(height: 12), _choice('الخلفية', Icons.wallpaper, background, const ['أخضر داكن','أسود','ذهبي داكن'], (v) => setState(() => background = v)),
      SwitchListTile(contentPadding: EdgeInsets.zero, title: const Text('إظهار التفسير'), value: tafsir, onChanged: (v) => setState(() => tafsir = v)),
    ])),
    const SizedBox(height: 18), FilledButton.icon(onPressed: valid ? _summary : null, icon: const Icon(Icons.preview), label: const Text('معاينة الإعدادات'), style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52))),
    const SizedBox(height: 10), const Text('هذه نسخة تأسيسية للواجهة فقط. لا تصدّر MP4 حتى الآن؛ سيُضاف محرك الفيديو بعد ربط مصادر القرآن والصوت الموثوقة.', textAlign: TextAlign.center, style: TextStyle(fontSize: 11, color: Colors.white54)),
  ]);

  Widget _heading(String s) => Padding(padding: const EdgeInsets.only(bottom: 8), child: Text(s, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Color(0xFFC9A45C))));
  Widget _panel(Widget child) => Card(child: Padding(padding: const EdgeInsets.all(15), child: child));
  Widget _number(String label, TextEditingController c) => TextField(controller: c, keyboardType: TextInputType.number, onChanged: (_) => setState(() {}), decoration: InputDecoration(labelText: label));
  Widget _choice(String label, IconData icon, String value, List<String> options, ValueChanged<String> changed) => DropdownButtonFormField<String>(value: value, decoration: InputDecoration(labelText: label, prefixIcon: Icon(icon)), items: options.map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(), onChanged: (v) { if (v != null) changed(v); });
  void _summary() => showModalBottomSheet<void>(context: context, showDragHandle: true, backgroundColor: const Color(0xFF14231F), builder: (_) => Directionality(textDirection: TextDirection.rtl, child: Padding(padding: const EdgeInsets.all(22), child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
    const Text('ملخص إعدادات الفيديو', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)), const SizedBox(height: 12),
    Text('السورة: ${selected.name}'), Text('الآيات: $start إلى $end'), Text('القارئ: $reciter'), Text('الأبعاد: $ratio • الجودة: $resolution'), Text('الخلفية: $background'), Text('التفسير: ${tafsir ? "مفعّل" : "غير مفعّل"}'), const SizedBox(height: 12),
    const Text('هذه معاينة للإعدادات وليست تصديرًا لفيديو.', style: TextStyle(color: Colors.white70)),
  ]))));
}

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});
  @override
  Widget build(BuildContext context) => const Center(child: Padding(padding: EdgeInsets.all(28), child: Column(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.video_library_outlined, size: 58, color: Color(0xFFC9A45C)), SizedBox(height: 14), Text('مكتبة الفيديوهات', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)), SizedBox(height: 8), Text('ستظهر هنا الفيديوهات بعد تنفيذ محرك التصدير وحفظ الملفات على الجهاز.', textAlign: TextAlign.center, style: TextStyle(color: Colors.white70))])));
}

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(22), children: const [
    Icon(Icons.auto_awesome, size: 64, color: Color(0xFFC9A45C)), SizedBox(height: 14), Center(child: Text('آياتي', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold))), SizedBox(height: 22),
    Text('التطبيق ده صدقة جارية على روح أختيّ منه وإسراء. اللهم اغفر لهم وارحمهم واجعل قبورهم روضة من رياض الجنة.', textAlign: TextAlign.center, style: TextStyle(fontSize: 17, height: 1.8)),
    SizedBox(height: 18), Text('نسخة تأسيسية قيد التطوير. سيتم ربط مصادر القرآن والتلاوات والتصدير بعد التحقق من الدقة والتراخيص.', textAlign: TextAlign.center, style: TextStyle(color: Colors.white60)),
  ]);
}
