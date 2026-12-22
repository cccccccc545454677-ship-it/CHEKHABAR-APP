import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:google_sign_in/google_sign_in.dart';

const supabaseUrl = String.fromEnvironment('SUPABASE_URL');
const supabaseAnonKey = String.fromEnvironment('SUPABASE_ANON_KEY');
const googleWebClientId = '449661745463-9v42bk0lqk9f3rf4r6h4vf6se62o2kon.apps.googleusercontent.com';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final configured = supabaseUrl.isNotEmpty && supabaseAnonKey.isNotEmpty;
  if (configured) {
    await Supabase.initialize(url: supabaseUrl, anonKey: supabaseAnonKey);
    await GoogleSignIn.instance.initialize(serverClientId: googleWebClientId);
  }
  runApp(CheKhabarApp(configured: configured));
}

class CheKhabarApp extends StatelessWidget {
  final bool configured;
  const CheKhabarApp({super.key, required this.configured});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'چه خبر؟', debugShowCheckedModeBanner: false,
    theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1769AA)), scaffoldBackgroundColor: const Color(0xFFF7F8FA)),
    home: Directionality(textDirection: TextDirection.rtl, child: configured ? const AuthGate() : const SetupRequiredPage()),
  );
}

class SetupRequiredPage extends StatelessWidget {
  const SetupRequiredPage({super.key});
  @override
  Widget build(BuildContext context) => const Scaffold(body: Center(child: Padding(
    padding: EdgeInsets.all(28), child: Column(mainAxisSize: MainAxisSize.min, children: [
      Icon(Icons.cloud_off_outlined, size: 64, color: Colors.blueGrey), SizedBox(height: 18),
      Text('اتصال ورود هنوز تنظیم نشده است', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
      SizedBox(height: 10),
      Text('برای فعال شدن ورود با گوگل، نشانی پروژه و کلید عمومی Supabase باید در تنظیمات مخزن قرار بگیرند.', textAlign: TextAlign.center),
    ]),
  )));
}

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});
  @override
  Widget build(BuildContext context) => StreamBuilder<AuthState>(
    stream: Supabase.instance.client.auth.onAuthStateChange,
    builder: (context, snapshot) => Supabase.instance.client.auth.currentSession == null ? const GoogleLoginPage() : const HomeShell(),
  );
}

class GoogleLoginPage extends StatefulWidget {
  const GoogleLoginPage({super.key});
  @override
  State<GoogleLoginPage> createState() => _GoogleLoginPageState();
}
class _GoogleLoginPageState extends State<GoogleLoginPage> {
  bool loading = false;
  String? error;
  Future<void> signIn() async {
    if (loading) return;
    setState(() { loading = true; error = null; });
    try {
      // Only request the Google ID token. The extra authorization-scope
      // request can trigger an Android account re-authentication failure.
      final googleUser = await GoogleSignIn.instance.authenticate();
      final idToken = googleUser.authentication.idToken;
      if (idToken == null || idToken.isEmpty) {
        throw const AuthException('گوگل توکن ورود را برنگرداند. دوباره تلاش کن.');
      }
      await Supabase.instance.client.auth.signInWithIdToken(
        provider: OAuthProvider.google,
        idToken: idToken,
      );
    } on GoogleSignInException catch (e) {
      debugPrint('Google sign-in status: ${e.code}; ${e.description}');
      if (e.code == GoogleSignInExceptionCode.canceled) {
        setState(() => error = 'ورود گوگل لغو شد. دوباره دکمه ورود را بزن و حساب گوگل را انتخاب کن.');
      } else {
        setState(() => error = 'اتصال به گوگل انجام نشد. اینترنت و حساب گوگل گوشی را بررسی کن و دوباره تلاش کن.');
      }
    } on AuthException catch (e) {
      setState(() => error = 'ورود انجام نشد: ${e.message}');
    } catch (e) {
      debugPrint('Google sign-in error: $e');
      setState(() => error = 'ورود گوگل ناموفق بود. یک بار دیگر تلاش کن.');
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }
  @override
  Widget build(BuildContext context) => Scaffold(body: Center(child: SingleChildScrollView(padding: const EdgeInsets.all(28), child: Column(mainAxisSize: MainAxisSize.min, children: [
    Container(width: 92, height: 92, decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(22)), child: const Icon(Icons.camera_alt_outlined, color: Colors.white, size: 52)),
    const SizedBox(height: 18), const Text('چه خبر؟', style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
    const SizedBox(height: 8), const Text('برای ادامه وارد حساب گوگل خود شو.', style: TextStyle(color: Colors.black54)),
    const SizedBox(height: 28), SizedBox(width: double.infinity, height: 54, child: OutlinedButton.icon(onPressed: loading ? null : signIn, icon: const Icon(Icons.login), label: Text(loading ? 'در حال اتصال...' : 'ورود با حساب گوگل'))),
    if (error != null) ...[const SizedBox(height: 16), Text(error!, style: const TextStyle(color: Colors.red), textAlign: TextAlign.center)],
    const SizedBox(height: 16), const Text('ورود با شماره تلفن در این نسخه وجود ندارد.', style: TextStyle(fontSize: 12, color: Colors.black45)),
  ]))));
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});
  @override
  State<HomeShell> createState() => _HomeShellState();
}
class _HomeShellState extends State<HomeShell> {
  int index = 0;
  @override
  void initState() {
    super.initState();
    _saveUserProfile();
  }
  Future<void> _saveUserProfile() async {
    final user = Supabase.instance.client.auth.currentUser;
    if (user == null) return;
    final metadata = user.userMetadata ?? {};
    try {
      await Supabase.instance.client.from('profiles').upsert({
        'id': user.id,
        'email': user.email,
        'full_name': metadata['full_name'] ?? metadata['name'] ?? user.email?.split('@').first ?? 'کاربر',
        'avatar_url': metadata['avatar_url'] ?? metadata['picture'],
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      });
    } catch (e) {
      debugPrint('Profile save failed: $e');
    }
  }
  final pages = const [FeedPage(), SimplePage(icon: Icons.search, title: 'جست‌وجو', subtitle: 'جست‌وجوی افراد و پست‌ها به‌زودی فعال می‌شود.'), SimplePage(icon: Icons.add_box_outlined, title: 'ایجاد پست', subtitle: 'انتشار عکس و ویدئو در مرحله بعد تکمیل می‌شود.'), SimplePage(icon: Icons.chat_bubble_outline, title: 'پیام‌ها', subtitle: 'گفت‌وگوهای خصوصی در مرحله بعد تکمیل می‌شوند.'), ProfilePage()];
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('چه خبر؟', style: TextStyle(fontWeight: FontWeight.bold)), actions: [IconButton(tooltip: 'خروج از حساب', onPressed: () async { await Supabase.instance.client.auth.signOut(); }, icon: const Icon(Icons.logout))]),
    body: pages[index],
    bottomNavigationBar: NavigationBar(selectedIndex: index, onDestinationSelected: (v) => setState(() => index = v), destinations: const [
      NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'خانه'),
      NavigationDestination(icon: Icon(Icons.search), label: 'جست‌وجو'),
      NavigationDestination(icon: Icon(Icons.add_box_outlined), label: 'پست'),
      NavigationDestination(icon: Icon(Icons.chat_bubble_outline), label: 'پیام‌ها'),
      NavigationDestination(icon: Icon(Icons.person_outline), label: 'پروفایل'),
    ]),
  );
}
class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});
  @override
  State<ProfilePage> createState() => _ProfilePageState();
}
class _ProfilePageState extends State<ProfilePage> {
  bool loading = true;
  String? fullName;
  String? email;
  String? avatarUrl;
  String? error;
  @override
  void initState() {
    super.initState();
    _loadProfile();
  }
  Future<void> _loadProfile() async {
    final user = Supabase.instance.client.auth.currentUser;
    if (user == null) return;
    email = user.email;
    try {
      final row = await Supabase.instance.client.from('profiles').select().eq('id', user.id).maybeSingle();
      if (row != null) {
        fullName = row['full_name'] as String?;
        avatarUrl = row['avatar_url'] as String?;
      }
    } catch (e) {
      error = 'جدول اطلاعات کاربران هنوز در پایگاه داده ساخته نشده است.';
    }
    if (mounted) setState(() => loading = false);
  }
  Future<void> _editName() async {
    final controller = TextEditingController(text: fullName ?? '');
    final value = await showDialog<String>(context: context, builder: (context) => AlertDialog(
      title: const Text('ویرایش نام'),
      content: TextField(controller: controller, autofocus: true, decoration: const InputDecoration(labelText: 'نام نمایشی')),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('انصراف')),
        FilledButton(onPressed: () => Navigator.pop(context, controller.text.trim()), child: const Text('ذخیره')),
      ],
    ));
    if (value == null || value.isEmpty) return;
    final user = Supabase.instance.client.auth.currentUser;
    if (user == null) return;
    try {
      await Supabase.instance.client.from('profiles').upsert({
        'id': user.id, 'email': user.email, 'full_name': value,
        'avatar_url': avatarUrl, 'updated_at': DateTime.now().toUtc().toIso8601String(),
      });
      if (mounted) setState(() { fullName = value; error = null; });
    } catch (e) {
      if (mounted) setState(() => error = 'ذخیره انجام نشد؛ ابتدا جدول کاربران را در Supabase بساز.');
    }
  }
  @override
  Widget build(BuildContext context) {
    final name = fullName ?? 'کاربر';
    return Center(child: loading ? const CircularProgressIndicator() : SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        CircleAvatar(radius: 48, backgroundImage: avatarUrl != null ? NetworkImage(avatarUrl!) : null, child: avatarUrl == null ? const Icon(Icons.person, size: 48) : null),
        const SizedBox(height: 14),
        Text(name, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        Text(email ?? '', style: const TextStyle(color: Colors.black54)),
        const SizedBox(height: 18),
        FilledButton.icon(onPressed: _editName, icon: const Icon(Icons.edit), label: const Text('ویرایش نام')),
        if (error != null) ...[const SizedBox(height: 16), Text(error!, textAlign: TextAlign.center, style: const TextStyle(color: Colors.red))],
      ]),
    ));
  }
}
class FeedPage extends StatelessWidget {
  const FeedPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(16), children: [
    const Text('داستان‌ها', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), const SizedBox(height: 12),
    SizedBox(height: 92, child: ListView(scrollDirection: Axis.horizontal, children: const [StoryChip(label: 'داستان شما', add: true), StoryChip(label: 'دوست ۱'), StoryChip(label: 'دوست ۲'), StoryChip(label: 'دوست ۳'), StoryChip(label: 'دوست ۴')])),
    const SizedBox(height: 18),
    const Card(child: Padding(padding: EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [CircleAvatar(child: Icon(Icons.person)), SizedBox(width: 10), Text('به چه خبر؟ خوش آمدی', style: TextStyle(fontWeight: FontWeight.bold))]),
      SizedBox(height: 18), Center(child: Icon(Icons.photo_library_outlined, size: 54, color: Colors.blueGrey)), SizedBox(height: 12),
      Text('این صفحه شروع شبکه اجتماعی چه خبر؟ است.', style: TextStyle(fontSize: 16)), SizedBox(height: 6),
      Text('امکانات انتشار پست و نمایش محتوای کاربران در مراحل بعد تکمیل می‌شود.', style: TextStyle(color: Colors.black54)), Divider(height: 28),
      Row(children: [Icon(Icons.favorite_border), SizedBox(width: 18), Icon(Icons.mode_comment_outlined), SizedBox(width: 18), Icon(Icons.share_outlined)]),
    ]))),
  ]);
}
class StoryChip extends StatelessWidget {
  final String label; final bool add;
  const StoryChip({super.key, required this.label, this.add = false});
  @override
  Widget build(BuildContext context) => SizedBox(width: 76, child: Column(children: [
    CircleAvatar(radius: 29, backgroundColor: const Color(0xFFE1ECF7), child: Icon(add ? Icons.add : Icons.person, color: const Color(0xFF1769AA))),
    const SizedBox(height: 5), Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 11)),
  ]));
}
class SimplePage extends StatelessWidget {
  final IconData icon; final String title; final String subtitle;
  const SimplePage({super.key, required this.icon, required this.title, required this.subtitle});
  @override
  Widget build(BuildContext context) => Center(child: Padding(padding: const EdgeInsets.all(24), child: Column(mainAxisSize: MainAxisSize.min, children: [
    Icon(icon, size: 64, color: Theme.of(context).colorScheme.primary), const SizedBox(height: 16),
    Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)), const SizedBox(height: 8),
    Text(subtitle, textAlign: TextAlign.center, style: const TextStyle(color: Colors.black54)),
  ])));
}
