import 'package:flutter/material.dart';

void main() {
  runApp(const CheKhabarApp());
}

class CheKhabarApp extends StatelessWidget {
  const CheKhabarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'چه خبر؟',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1769AA)),
        scaffoldBackgroundColor: const Color(0xFFF7F8FA),
        fontFamily: 'Roboto',
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: HomeShell(),
      ),
    );
  }
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int index = 0;
  final pages = const [
    FeedPage(),
    SimplePage(icon: Icons.search, title: 'جست‌وجو', subtitle: 'به‌زودی می‌توانی افراد و پست‌ها را پیدا کنی.'),
    SimplePage(icon: Icons.add_box_outlined, title: 'ایجاد پست', subtitle: 'انتشار عکس و ویدئو در مرحله بعد اضافه می‌شود.'),
    SimplePage(icon: Icons.chat_bubble_outline, title: 'پیام‌ها', subtitle: 'گفت‌وگوهای خصوصی در مرحله بعد فعال می‌شوند.'),
    SimplePage(icon: Icons.person_outline, title: 'پروفایل', subtitle: 'پروفایل کاربری در مرحله بعد تکمیل می‌شود.'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('چه خبر؟', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: false,
        actions: [
          IconButton(
            tooltip: 'اعلان‌ها',
            onPressed: () => _notice('اعلان‌ها در نسخه بعد اضافه می‌شوند.'),
            icon: const Icon(Icons.notifications_none),
          ),
        ],
      ),
      body: pages[index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (value) => setState(() => index = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'خانه'),
          NavigationDestination(icon: Icon(Icons.search), label: 'جست‌وجو'),
          NavigationDestination(icon: Icon(Icons.add_box_outlined), label: 'پست'),
          NavigationDestination(icon: Icon(Icons.chat_bubble_outline), label: 'پیام‌ها'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'پروفایل'),
        ],
      ),
    );
  }

  void _notice(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }
}

class FeedPage extends StatelessWidget {
  const FeedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('داستان‌ها', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        SizedBox(
          height: 92,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: const [
              StoryChip(label: 'داستان شما', add: true),
              StoryChip(label: 'دوست ۱'),
              StoryChip(label: 'دوست ۲'),
              StoryChip(label: 'دوست ۳'),
              StoryChip(label: 'دوست ۴'),
            ],
          ),
        ),
        const SizedBox(height: 18),
        const Card(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [CircleAvatar(child: Icon(Icons.person)), SizedBox(width: 10), Text('به چه خبر؟ خوش آمدی', style: TextStyle(fontWeight: FontWeight.bold))]),
                SizedBox(height: 18),
                Center(child: Icon(Icons.photo_library_outlined, size: 54, color: Colors.blueGrey)),
                SizedBox(height: 12),
                Text('این صفحه شروع شبکه اجتماعی چه خبر؟ است.', style: TextStyle(fontSize: 16)),
                SizedBox(height: 6),
                Text('برای نمایش پست‌های واقعی، ابتدا باید ثبت‌نام و پایگاه داده متصل شود.', style: TextStyle(color: Colors.black54)),
                Divider(height: 28),
                Row(children: [Icon(Icons.favorite_border), SizedBox(width: 18), Icon(Icons.mode_comment_outlined), SizedBox(width: 18), Icon(Icons.share_outlined)]),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class StoryChip extends StatelessWidget {
  final String label;
  final bool add;
  const StoryChip({super.key, required this.label, this.add = false});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 76,
      child: Column(
        children: [
          CircleAvatar(
            radius: 29,
            backgroundColor: const Color(0xFFE1ECF7),
            child: Icon(add ? Icons.add : Icons.person, color: const Color(0xFF1769AA)),
          ),
          const SizedBox(height: 5),
          Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 11)),
        ],
      ),
    );
  }
}

class SimplePage extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  const SimplePage({super.key, required this.icon, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 64, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 16),
            Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(subtitle, textAlign: TextAlign.center, style: const TextStyle(color: Colors.black54)),
          ],
        ),
      ),
    );
  }
}
