import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'dart:io';
import 'dart:async';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';
import 'package:record/record.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:share_plus/share_plus.dart';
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
    locale: const Locale('fa', 'IR'),
    supportedLocales: const [Locale('fa', 'IR')],
    localizationsDelegates: GlobalMaterialLocalizations.delegates,
    theme: ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF173B5E),
        primary: const Color(0xFF173B5E),
        secondary: const Color(0xFF13A89E),
        tertiary: const Color(0xFFFF8A65),
        surface: Colors.white,
        brightness: Brightness.light,
      ),
      scaffoldBackgroundColor: const Color(0xFFF2F6F8),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        foregroundColor: Color(0xFF173B5E),
        elevation: 0,
        centerTitle: false,
        surfaceTintColor: Colors.transparent,
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 72,
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFD9F2EF),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        iconTheme: WidgetStateProperty.resolveWith((states) =>
          IconThemeData(color: states.contains(WidgetState.selected)
            ? const Color(0xFF087F78) : const Color(0xFF7C8B98))),
        labelTextStyle: WidgetStateProperty.resolveWith((states) =>
          TextStyle(fontSize: 11, fontWeight: states.contains(WidgetState.selected)
            ? FontWeight.w800 : FontWeight.w500,
            color: states.contains(WidgetState.selected)
              ? const Color(0xFF087F78) : const Color(0xFF7C8B98))),
      ),
      textTheme: const TextTheme(
        bodyLarge: TextStyle(fontSize: 16, color: Color(0xFF243746)),
        bodyMedium: TextStyle(fontSize: 14, color: Color(0xFF526575)),
        bodySmall: TextStyle(fontSize: 12, color: Color(0xFF718391)),
        titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF173B5E)),
        titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF173B5E)),
        titleSmall: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF173B5E)),
        labelLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
        labelMedium: TextStyle(fontSize: 12),
        labelSmall: TextStyle(fontSize: 11),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(0, 46),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
          textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          backgroundColor: const Color(0xFF173B5E),
          foregroundColor: Colors.white,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(0, 44),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          side: const BorderSide(color: Color(0xFFD6E1E7)),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: const Size(0, 40),
          textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
          foregroundColor: const Color(0xFF087F78),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        isDense: true,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFFE0E9ED)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFF13A89E), width: 1.5),
        ),
      ),
    ),
    home: Directionality(textDirection: TextDirection.rtl, child: configured ? const StartupPage() : const SetupRequiredPage()),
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

class StartupPage extends StatefulWidget {
  const StartupPage({super.key});
  @override
  State<StartupPage> createState() => _StartupPageState();
}

class _StartupPageState extends State<StartupPage> {
  bool showNext = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 1100), () {
      if (mounted) setState(() => showNext = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (showNext) return const AuthGate();
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [Color(0xFF1558A6), Color(0xFF1769AA), Color(0xFF39C6C8)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 116,
                  height: 116,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(34),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.16),
                        blurRadius: 24,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: const Icon(Icons.chat_bubble_rounded,
                    color: Color(0xFF1558A6), size: 66),
                ),
                const SizedBox(height: 26),
                const Text('چه خبر؟',
                  style: TextStyle(color: Colors.white, fontSize: 34,
                    fontWeight: FontWeight.bold, letterSpacing: 0.3)),
                const SizedBox(height: 10),
                const Text('باخبر شو، گفتگو کن، به اشتراک بگذار',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white, fontSize: 14)),
                const SizedBox(height: 38),
                const SizedBox(width: 25, height: 25,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white))),
              ],
            ),
          ),
        ),
      ),
    );
  }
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
        if (mounted) setState(() => error = 'ورود گوگل لغو شد. دوباره دکمه ورود را بزن و حساب گوگل را انتخاب کن.');
      } else {
        if (mounted) setState(() => error = 'اتصال به گوگل انجام نشد. اینترنت و حساب گوگل گوشی را بررسی کن و دوباره تلاش کن.');
      }
    } on AuthException catch (e) {
      if (mounted) setState(() => error = 'ورود انجام نشد: ${e.message}');
    } catch (e) {
      debugPrint('Google sign-in error: $e');
      if (mounted) setState(() => error = 'ورود گوگل ناموفق بود. یک بار دیگر تلاش کن.');
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }
  @override
  Widget build(BuildContext context) => Scaffold(
    body: Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFEAF3FC), Color(0xFFF7F8FA), Colors.white],
        ),
      ),
      child: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Container(
              width: double.infinity,
              constraints: const BoxConstraints(maxWidth: 420),
              padding: const EdgeInsets.fromLTRB(24, 34, 24, 28),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(26),
                border: Border.all(color: const Color(0xFFE5EAF0)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.blueGrey.withValues(alpha: 0.09),
                    blurRadius: 28,
                    offset: const Offset(0, 12),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 88,
                    height: 88,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: const Icon(Icons.camera_alt_outlined, color: Colors.white, size: 48),
                  ),
                  const SizedBox(height: 22),
                  const Text(
                    'چه خبر؟',
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'به جمع چه خبر؟ خوش آمدی',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'برای دیدن پست‌ها و ارتباط با دیگران، با حساب گوگل وارد شو.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.black54, height: 1.6),
                  ),
                  const SizedBox(height: 28),
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: FilledButton.icon(
                      onPressed: loading ? null : signIn,
                      icon: loading
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                            )
                          : const Icon(Icons.login),
                      label: Text(loading ? 'در حال اتصال...' : 'ورود با حساب گوگل'),
                    ),
                  ),
                  if (error != null) ...[
                    const SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.red.shade50,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        error!,
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.red.shade800, height: 1.5),
                      ),
                    ),
                  ],
                  const SizedBox(height: 20),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.lock_outline, size: 15, color: Colors.black45),
                      SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          'ورود امن از طریق حساب گوگل',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 12, color: Colors.black45),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'ورود با شماره تلفن در این نسخه وجود ندارد.',
                    style: TextStyle(fontSize: 11, color: Colors.black38),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});
  @override
  State<HomeShell> createState() => _HomeShellState();
}
class _HomeShellState extends State<HomeShell> {
  int index = 0;
  RealtimeChannel? incomingCallsChannel;
  final Set<String> _shownIncomingCallIds = <String>{};

  @override
  void initState() {
    super.initState();
    _saveUserProfile();
    _listenForIncomingCalls();
  }

  Future<void> _listenForIncomingCalls() async {
    final client = Supabase.instance.client;
    final me = client.auth.currentUser;
    if (me == null) return;

    // Check calls that may have arrived just before the realtime listener started.
    try {
      final pending = await client.from('voice_calls')
          .select('id,caller_id')
          .eq('callee_id', me.id)
          .eq('status', 'ringing');
      for (final row in pending) {
        _showIncomingCall(row['id'].toString(), row['caller_id'].toString());
      }
    } catch (e) {
      debugPrint('Pending call check failed: $e');
    }

    incomingCallsChannel = client.channel('incoming-voice-calls-${me.id}')
      ..onPostgresChanges(
        event: PostgresChangeEvent.insert,
        schema: 'public',
        table: 'voice_calls',
        filter: PostgresChangeFilter(
          type: PostgresChangeFilterType.eq,
          column: 'callee_id',
          value: me.id,
        ),
        callback: (payload) {
          final row = payload.newRecord;
          if (row['status'] == 'ringing' && row['id'] != null && row['caller_id'] != null) {
            _showIncomingCall(row['id'].toString(), row['caller_id'].toString());
          }
        },
      )
      ..subscribe();
  }

  Future<void> _showIncomingCall(String callId, String callerId) async {
    if (!mounted || _shownIncomingCallIds.contains(callId)) return;
    _shownIncomingCallIds.add(callId);

    final client = Supabase.instance.client;
    String callerName = 'کاربر';
    String? avatarUrl;
    try {
      final profile = await client.from('profiles')
          .select('full_name,avatar_url')
          .eq('id', callerId)
          .maybeSingle();
      if (profile != null) {
        callerName = (profile['full_name'] ?? 'کاربر').toString();
        avatarUrl = profile['avatar_url']?.toString();
      }
    } catch (e) {
      debugPrint('Caller profile load failed: $e');
    }
    if (!mounted) return;

    await Navigator.of(context).push(MaterialPageRoute(
      fullscreenDialog: true,
      builder: (_) => IncomingVoiceCallPage(
        callerName: callerName,
        avatarUrl: avatarUrl,
        onAccept: () async {
          try {
            await client.from('voice_calls').update({
              'status': 'accepted',
              'updated_at': DateTime.now().toUtc().toIso8601String(),
            }).eq('id', callId).eq('callee_id', client.auth.currentUser!.id);
          } catch (e) {
            debugPrint('Accept call update failed: $e');
          }
          if (mounted && Navigator.of(context).canPop()) Navigator.of(context).pop();
        },
        onReject: () async {
          try {
            await client.from('voice_calls').update({
              'status': 'rejected',
              'updated_at': DateTime.now().toUtc().toIso8601String(),
              'ended_at': DateTime.now().toUtc().toIso8601String(),
            }).eq('id', callId).eq('callee_id', client.auth.currentUser!.id);
          } catch (e) {
            debugPrint('Reject call update failed: $e');
          }
          if (mounted && Navigator.of(context).canPop()) Navigator.of(context).pop();
        },
      ),
    ));
    _shownIncomingCallIds.remove(callId);
  }

  @override
  void dispose() {
    final channel = incomingCallsChannel;
    if (channel != null) {
      Supabase.instance.client.removeChannel(channel);
    }
    super.dispose();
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
  final pages = const [FeedPage(), DiscoverUsersPage(), CreatePostPage(), MessagesPage(), ProfilePage()];
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Row(mainAxisSize: MainAxisSize.min, children: [
        Container(
          width: 36, height: 36,
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [Color(0xFF173B5E), Color(0xFF13A89E)]),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(Icons.forum_rounded, color: Colors.white, size: 21),
        ),
        const SizedBox(width: 10),
        const Text('چه خبر؟', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: -0.3)),
      ]),
      actions: [
        IconButton(
          tooltip: 'اعلان‌ها',
          onPressed: () { Navigator.of(context).push(MaterialPageRoute(builder: (_) => const NotificationsPage())); },
          icon: const Icon(Icons.notifications_none_rounded),
        ),
        IconButton(
          tooltip: 'خروج از حساب',
          onPressed: () async { await Supabase.instance.client.auth.signOut(); },
          icon: const Icon(Icons.logout_rounded),
        ),
        const SizedBox(width: 4),
      ],
    ),
    body: pages[index],
    bottomNavigationBar: NavigationBar(
      selectedIndex: index,
      onDestinationSelected: (v) => setState(() => index = v),
      destinations: const [
        NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home_rounded), label: 'خانه'),
        NavigationDestination(icon: Icon(Icons.explore_outlined), selectedIcon: Icon(Icons.explore_rounded), label: 'کشف'),
        NavigationDestination(icon: Icon(Icons.add_circle_outline_rounded), selectedIcon: Icon(Icons.add_circle_rounded), label: 'ایجاد'),
        NavigationDestination(icon: Icon(Icons.chat_bubble_outline_rounded), selectedIcon: Icon(Icons.chat_bubble_rounded), label: 'پیام‌ها'),
        NavigationDestination(icon: Icon(Icons.person_outline_rounded), selectedIcon: Icon(Icons.person_rounded), label: 'پروفایل'),
      ],
    ),
  );
}

class DiscoverUsersPage extends StatefulWidget {
  const DiscoverUsersPage({super.key});
  @override
  State<DiscoverUsersPage> createState() => _DiscoverUsersPageState();
}

class _DiscoverUsersPageState extends State<DiscoverUsersPage> {
  final searchController = TextEditingController();
  List<Map<String, dynamic>> users = [];
  Set<String> following = {};
  Set<String> blockedUsers = {};
  Map<String, int> followerCounts = {};
  Map<String, int> followingCounts = {};
  bool loading = true;
  String? error;

  @override
  void initState() {
    super.initState();
    _loadUsers();
  }

  Future<void> _loadUsers() async {
    final client = Supabase.instance.client;
    final me = client.auth.currentUser;
    if (me == null) return;
    if (mounted) setState(() { loading = true; error = null; });
    try {
      final rows = await client.from('profiles')
          .select('id,full_name,avatar_url')
          .neq('id', me.id)
          .order('full_name');
      final follows = await client.from('user_follows')
          .select('following_id').eq('follower_id', me.id);
      final blockRows = await client.from('user_blocks')
          .select('blocked_id').eq('blocker_id', me.id);
      final adminBlockRows = await client.rpc('get_admin_blocked_user_ids');
      final adminBlocked = adminBlockRows.map<String>((r) => r.toString()).toSet();
      final allFollows = await client.from('user_follows')
          .select('follower_id,following_id');
      final myFollowing = <String>{};
      for (final row in follows) {
        myFollowing.add(row['following_id'].toString());
      }
      final followers = <String, int>{};
      final followingTotals = <String, int>{};
      for (final row in allFollows) {
        final follower = row['follower_id'].toString();
        final target = row['following_id'].toString();
        followers[target] = (followers[target] ?? 0) + 1;
        followingTotals[follower] = (followingTotals[follower] ?? 0) + 1;
      }
      if (!mounted) return;
      setState(() {
        users = List<Map<String, dynamic>>.from(rows)
            .where((u) => !adminBlocked.contains(u['id'].toString())).toList();
        following = myFollowing;
        blockedUsers = blockRows.map<String>((r) => r['blocked_id'].toString()).toSet();
        followerCounts = followers;
        followingCounts = followingTotals;
        loading = false;
      });
    } catch (e) {
      debugPrint('Discover users failed: $e');
      if (mounted) setState(() {
        loading = false;
        error = 'دریافت کاربران انجام نشد. اتصال اینترنت را بررسی کن.';
      });
    }
  }

  Future<void> _toggleFollow(String userId) async {
    final client = Supabase.instance.client;
    final me = client.auth.currentUser;
    if (me == null || me.id == userId) return;
    final wasFollowing = following.contains(userId);
    setState(() {
      if (wasFollowing) {
        following.remove(userId);
        followerCounts[userId] = (followerCounts[userId] ?? 1) - 1;
      } else {
        following.add(userId);
        followerCounts[userId] = (followerCounts[userId] ?? 0) + 1;
      }
    });
    try {
      if (wasFollowing) {
        await client.from('user_follows').delete()
            .eq('follower_id', me.id).eq('following_id', userId);
      } else {
        await client.from('user_follows').insert({
          'follower_id': me.id, 'following_id': userId
        });
      }
    } catch (e) {
      debugPrint('Follow update failed: $e');
      await _loadUsers();
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تغییر دنبال‌کردن انجام نشد. دوباره تلاش کن.')));
    }
  }

  Future<void> _reportUser(String userId, String userName) async {
    final me = Supabase.instance.client.auth.currentUser;
    if (me == null || me.id == userId) return;
    const reasons = <String, String>{
      'spam': 'ارسال هرزنامه یا تبلیغات',
      'harassment': 'آزار و اذیت',
      'hate': 'نفرت‌پراکنی یا توهین',
      'impersonation': 'جعل هویت',
      'inappropriate': 'محتوای نامناسب',
      'other': 'مورد دیگر',
    };
    String selected = 'spam';
    final details = TextEditingController();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setDialogState) => AlertDialog(
          title: Text('گزارش کاربر $userName'),
          content: SingleChildScrollView(child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<String>(
                value: selected,
                isExpanded: true,
                decoration: const InputDecoration(labelText: 'دلیل گزارش'),
                items: reasons.entries.map((entry) => DropdownMenuItem<String>(
                  value: entry.key, child: Text(entry.value),
                )).toList(),
                onChanged: (value) {
                  if (value != null) setDialogState(() { selected = value; });
                },
              ),
              const SizedBox(height: 12),
              TextField(
                controller: details,
                maxLines: 3,
                maxLength: 1000,
                decoration: const InputDecoration(
                  labelText: 'توضیحات (اختیاری)',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          )),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('انصراف'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('ارسال گزارش'),
            ),
          ],
        ),
      ),
    );
    if (confirmed != true) {
      details.dispose();
      return;
    }
    try {
      await Supabase.instance.client.from('user_reports').insert({
        'reporter_id': me.id,
        'reported_user_id': userId,
        'reason': selected,
        'details': details.text.trim().isEmpty ? null : details.text.trim(),
      });
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('گزارش شما ثبت شد. ممنون از اطلاع‌رسانی.')));
    } catch (e) {
      debugPrint('Report user failed: $e');
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('ثبت گزارش انجام نشد. دوباره تلاش کن.')));
    } finally {
      details.dispose();
    }
  }

  Future<void> _toggleBlock(String userId) async {
    final client = Supabase.instance.client;
    final me = client.auth.currentUser;
    if (me == null || me.id == userId) return;
    final isBlocked = blockedUsers.contains(userId);
    try {
      if (isBlocked) {
        await client.from('user_blocks').delete()
            .eq('blocker_id', me.id).eq('blocked_id', userId);
        if (mounted) setState(() => blockedUsers.remove(userId));
        if (mounted) ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('مسدودی کاربر برداشته شد.')));
      } else {
        await client.from('user_blocks').insert({
          'blocker_id': me.id, 'blocked_id': userId
        });
        await client.from('user_follows').delete()
            .eq('follower_id', me.id).eq('following_id', userId);
        if (mounted) setState(() {
          blockedUsers.add(userId);
          following.remove(userId);
          final count = followerCounts[userId] ?? 1;
          followerCounts[userId] = count > 0 ? count - 1 : 0;
        });
        if (mounted) ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('کاربر مسدود شد؛ پیام‌های بین شما بسته می‌شود.')));
      }
    } catch (e) {
      debugPrint('Block user failed: $e');
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تغییر مسدودی انجام نشد. دوباره تلاش کن.')));
    }
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final query = searchController.text.trim().toLowerCase();
    final filtered = users.where((u) =>
      (u['full_name'] ?? 'کاربر').toString().toLowerCase().contains(query)
    ).toList();
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.fromLTRB(16, 14, 16, 12),
          padding: const EdgeInsets.fromLTRB(18, 19, 18, 18),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF142D4E), Color(0xFF087E8B)],
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
            ),
            borderRadius: BorderRadius.circular(23),
          ),
          child: Row(
            children: [
              const Expanded(child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('کشف آدم‌های تازه', style: TextStyle(
                    color: Colors.white, fontSize: 21, fontWeight: FontWeight.bold)),
                  SizedBox(height: 5),
                  Text('دوستان جدید پیدا کن و دنبالشان کن',
                    style: TextStyle(color: Colors.white70, fontSize: 12)),
                ],
              )),
              IconButton(
                onPressed: _loadUsers,
                tooltip: 'تازه‌سازی',
                icon: const Icon(Icons.refresh_rounded, color: Colors.white),
              ),
              const Icon(Icons.travel_explore_rounded, color: Colors.white, size: 31),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: TextField(
            controller: searchController,
            onChanged: (_) => setState(() {}),
            textAlign: TextAlign.right,
            decoration: InputDecoration(
              hintText: 'جست‌وجوی نام کاربران...',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: IconButton(
                onPressed: () { searchController.clear(); setState(() {}); },
                icon: const Icon(Icons.close_rounded),
              ),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(vertical: 13),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(color: Color(0xFFE2EAF0)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(color: Color(0xFFE2EAF0)),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(19, 16, 19, 9),
          child: Row(children: [
            const Expanded(child: Text('کاربران پیشنهادی',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,
                color: Color(0xFF18324F)))),
            Text('${filtered.length} نفر',
              style: const TextStyle(fontSize: 12, color: Colors.black54)),
          ]),
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: _loadUsers,
            child: loading
              ? const Center(child: CircularProgressIndicator())
              : error != null
                ? ListView(children: [
                    Padding(padding: const EdgeInsets.all(24),
                      child: Text(error!, textAlign: TextAlign.center))
                  ])
                : filtered.isEmpty
                  ? ListView(children: [
                      Padding(
                        padding: const EdgeInsets.all(34),
                        child: Column(children: [
                          const Icon(Icons.person_search_rounded,
                            size: 48, color: Color(0xFF8CA2B3)),
                          const SizedBox(height: 12),
                          Text(query.isEmpty
                            ? 'هنوز کاربر دیگری برای نمایش وجود ندارد.'
                            : 'کاربری با این نام پیدا نشد.',
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: Colors.black54)),
                        ]),
                      )
                    ])
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(14, 2, 14, 18),
                      itemCount: filtered.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 9),
                      itemBuilder: (context, index) {
                        final user = filtered[index];
                        final id = user['id'].toString();
                        final name = (user['full_name'] ?? 'کاربر').toString();
                        final avatar = user['avatar_url'] as String?;
                        final isFollowing = following.contains(id);
                        final isBlocked = blockedUsers.contains(id);
                        return Container(
                          padding: const EdgeInsets.fromLTRB(12, 12, 12, 10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(color: const Color(0xFFE5EDF1)),
                          ),
                          child: Column(children: [
                            Row(children: [
                              CircleAvatar(
                                radius: 25,
                                backgroundColor: const Color(0xFFEAF3FC),
                                backgroundImage: avatar != null && avatar.isNotEmpty
                                  ? NetworkImage(avatar) : null,
                                child: avatar == null || avatar.isEmpty
                                  ? const Icon(Icons.person, color: Color(0xFF1769AA))
                                  : null,
                              ),
                              const SizedBox(width: 11),
                              Expanded(child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(name, maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(fontWeight: FontWeight.bold,
                                      color: Color(0xFF18324F), fontSize: 14)),
                                  const SizedBox(height: 5),
                                  Text(
                                    '${followerCounts[id] ?? 0} دنبال‌کننده  •  ${followingCounts[id] ?? 0} دنبال‌شونده',
                                    style: const TextStyle(fontSize: 11, color: Colors.black54)),
                                ],
                              )),
                              PopupMenuButton<String>(
                                tooltip: 'گزینه‌های کاربر',
                                onSelected: (value) {
                                  if (value == 'block') _toggleBlock(id);
                                  if (value == 'report') _reportUser(id, name);
                                },
                                itemBuilder: (_) => [
                                  PopupMenuItem(
                                    value: 'block',
                                    child: Text(isBlocked ? 'رفع مسدودی' : 'مسدود کردن کاربر'),
                                  ),
                                  const PopupMenuItem(
                                    value: 'report',
                                    child: Row(children: [
                                      Icon(Icons.flag_outlined, color: Colors.orange),
                                      SizedBox(width: 8),
                                      Text('گزارش تخلف'),
                                    ]),
                                  ),
                                ],
                              ),
                            ]),
                            const SizedBox(height: 10),
                            SizedBox(
                              width: double.infinity,
                              child: isBlocked
                                ? OutlinedButton.icon(
                                    onPressed: () => _toggleBlock(id),
                                    icon: const Icon(Icons.lock_open_rounded),
                                    label: const Text('رفع مسدودی'),
                                  )
                                : isFollowing
                                  ? OutlinedButton.icon(
                                      onPressed: () => _toggleFollow(id),
                                      icon: const Icon(Icons.check_rounded),
                                      label: const Text('دنبال می‌کنی'),
                                    )
                                  : FilledButton.icon(
                                      onPressed: () => _toggleFollow(id),
                                      icon: const Icon(Icons.person_add_alt_1_rounded),
                                      label: const Text('دنبال کردن'),
                                    ),
                            ),
                          ]),
                        );
                      },
                    ),
          ),
        ),
      ],
    );
  }
}


class NotificationsPage extends StatefulWidget {
 const NotificationsPage({super.key});
 @override State<NotificationsPage> createState()=>_NotificationsPageState();
}
class _NotificationsPageState extends State<NotificationsPage> {
 List<Map<String,dynamic>> items=[];
 Map<String,String> actorNames={};
 bool loading=true;
 String? error;
 RealtimeChannel? channel;
 @override void initState(){super.initState();_load();_listen();}
 void _listen(){
  final me=Supabase.instance.client.auth.currentUser;
  if(me==null)return;
  channel=Supabase.instance.client.channel('notifications-${me.id}')
   .onPostgresChanges(event:PostgresChangeEvent.insert,schema:'public',table:'notifications',
    callback:(payload){if(mounted)_load();})
   .subscribe();
 }
 Future<void> _load() async {
  final c=Supabase.instance.client;final me=c.auth.currentUser;if(me==null)return;
  if(mounted)setState(()=>{loading=true,error=null});
  try{
   final rows=await c.from('notifications').select().eq('recipient_id',me.id).order('created_at',ascending:false).limit(100);
   final data=List<Map<String,dynamic>>.from(rows);
   final ids=data.map((n)=>n['actor_id']).where((v)=>v!=null).map((v)=>v.toString()).toSet().toList();
   final names=<String,String>{};
   if(ids.isNotEmpty){
    final profiles=await c.from('profiles').select('id,full_name').inFilter('id',ids);
    for(final p in profiles){names[p['id'].toString()]=(p['full_name']??'کاربر').toString();}
   }
   if(mounted)setState(()=>{items=data,actorNames=names,loading=false});
  }catch(e){debugPrint('Notifications load failed: $e');if(mounted)setState(()=>{loading=false,error='دریافت اعلان‌ها انجام نشد.'});}
 }
 Future<void> _markRead(Map<String,dynamic> item) async {
  if(item['is_read']==true)return;
  try{
   await Supabase.instance.client.from('notifications').update({'is_read':true}).eq('id',item['id']).eq('recipient_id',Supabase.instance.client.auth.currentUser!.id);
   if(mounted)setState(()=>item['is_read']=true);
  }catch(e){debugPrint('Mark notification read failed: $e');}
 }
 @override void dispose(){if(channel!=null)Supabase.instance.client.removeChannel(channel!);super.dispose();}
 @override Widget build(BuildContext context)=>Scaffold(
  backgroundColor:const Color(0xFFF2F6F8),
  appBar:AppBar(
   backgroundColor:const Color(0xFFF2F6F8),elevation:0,
   title:const Text('اعلان‌ها',style:TextStyle(fontWeight:FontWeight.w900,color:Color(0xFF173B5E))),
   actions:[IconButton(onPressed:_load,icon:const Icon(Icons.refresh_rounded),tooltip:'تازه‌سازی')],
  ),
  body:RefreshIndicator(
   onRefresh:_load,color:const Color(0xFF168C91),
   child:ListView(
    padding:const EdgeInsets.fromLTRB(16,8,16,28),
    children:[
     Container(
      padding:const EdgeInsets.all(20),
      decoration:BoxDecoration(
       gradient:const LinearGradient(colors:[Color(0xFF173B5E),Color(0xFF168C91)],begin:Alignment.topRight,end:Alignment.bottomLeft),
       borderRadius:BorderRadius.circular(23)),
      child:Row(children:[
       const Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        Text('خبرهای تازه تو',style:TextStyle(color:Colors.white,fontSize:21,fontWeight:FontWeight.w900)),
        SizedBox(height:5),Text('اینجا از اتفاق‌های حساب خودت باخبر می‌شوی.',style:TextStyle(color:Colors.white70,fontSize:12)),
       ])),
       const Icon(Icons.notifications_active_outlined,color:Colors.white,size:38),
      ]),
     ),
     const SizedBox(height:20),
     Row(children:[
      const Expanded(child:Text('آخرین اعلان‌ها',style:TextStyle(fontSize:17,fontWeight:FontWeight.w900,color:Color(0xFF173B5E)))),
      if(items.where((n)=>n['is_read']!=true).isNotEmpty)
       Container(padding:const EdgeInsets.symmetric(horizontal:10,vertical:5),decoration:BoxDecoration(color:const Color(0xFFDDF2EF),borderRadius:BorderRadius.circular(20)),
        child:Text('${items.where((n)=>n['is_read']!=true).length} خوانده‌نشده',style:const TextStyle(color:Color(0xFF087F78),fontSize:11,fontWeight:FontWeight.bold))),
     ]),
     const SizedBox(height:10),
     if(loading)const Padding(padding:EdgeInsets.all(30),child:Center(child:CircularProgressIndicator()))
     else if(error!=null)Container(padding:const EdgeInsets.all(18),decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(18)),child:Text(error!,textAlign:TextAlign.center))
     else if(items.isEmpty)Container(padding:const EdgeInsets.symmetric(vertical:38,horizontal:20),decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(20)),child:const Column(children:[
      Icon(Icons.notifications_none_rounded,size:48,color:Color(0xFF168C91)),
      SizedBox(height:12),Text('هنوز اعلانی نداری',style:TextStyle(fontWeight:FontWeight.bold,fontSize:16,color:Color(0xFF173B5E))),
      SizedBox(height:5),Text('وقتی کسی با پست یا حساب تو تعامل کند، اینجا باخبر می‌شوی.',textAlign:TextAlign.center,style:TextStyle(color:Colors.black54,fontSize:12)),
     ]))
     else ...items.map((n){
      final actor=n['actor_id']?.toString();final name=actorNames[actor]??'یک کاربر';
      final type=n['type']=='like'?'پسندیدن':n['type']=='comment'?'نظر جدید':'دنبال‌کننده جدید';
      final icon=n['type']=='like'?Icons.favorite_rounded:n['type']=='comment'?Icons.mode_comment_rounded:Icons.person_add_alt_1_rounded;
      final unread=n['is_read']!=true;
      return Container(
       margin:const EdgeInsets.only(bottom:9),
       decoration:BoxDecoration(color:unread?const Color(0xFFEAF5F4):Colors.white,borderRadius:BorderRadius.circular(18),border:Border.all(color:unread?const Color(0xFFCBE7E3):const Color(0xFFE5ECEF))),
       child:ListTile(
        contentPadding:const EdgeInsets.symmetric(horizontal:14,vertical:7),
        leading:Container(width:46,height:46,decoration:BoxDecoration(color:unread?const Color(0xFFD4EEEA):const Color(0xFFF0F3F5),borderRadius:BorderRadius.circular(15)),
         child:Icon(icon,color:n['type']=='like'?Colors.red:const Color(0xFF087F78))),
        title:Text('$name — $type',style:TextStyle(fontWeight:unread?FontWeight.w900:FontWeight.w600,color:const Color(0xFF173B5E))),
        subtitle:Padding(padding:const EdgeInsets.only(top:4),child:Text(n['message']??'',style:const TextStyle(fontSize:12,height:1.4,color:Color(0xFF61727B)))),
        trailing:unread?const Icon(Icons.circle,size:9,color:Color(0xFF168C91)):const Icon(Icons.check_circle_outline,size:18,color:Color(0xFF9AA8AE)),
        onTap:()=>_markRead(n),
       ),
      );
     }),
    ],
   ),
  ),
 );
}


class AppSettingsPage extends StatefulWidget {
 const AppSettingsPage({super.key});
 @override State<AppSettingsPage> createState()=>_AppSettingsPageState();
}
class _AppSettingsPageState extends State<AppSettingsPage> {
 bool notificationsEnabled=true;
 bool soundEnabled=true;
 @override Widget build(BuildContext context)=>Scaffold(
  backgroundColor:const Color(0xFFF2F6F8),
  appBar:AppBar(backgroundColor:const Color(0xFFF2F6F8),elevation:0,title:const Text('تنظیمات',style:TextStyle(fontWeight:FontWeight.w900,color:Color(0xFF173B5E)))),
  body:ListView(padding:const EdgeInsets.all(16),children:[
   Container(padding:const EdgeInsets.all(20),decoration:BoxDecoration(gradient:const LinearGradient(colors:[Color(0xFF173B5E),Color(0xFF168C91)]),borderRadius:BorderRadius.circular(22)),
    child:const Row(children:[Icon(Icons.tune_rounded,color:Colors.white,size:36),SizedBox(width:14),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('تنظیمات چه خبر؟',style:TextStyle(color:Colors.white,fontSize:20,fontWeight:FontWeight.bold)),Text('مدیریت تجربه استفاده از برنامه',style:TextStyle(color:Colors.white70,fontSize:12))]))])),
   const SizedBox(height:20),
   const Text('اعلان‌ها',style:TextStyle(fontSize:16,fontWeight:FontWeight.w900,color:Color(0xFF173B5E))),
   const SizedBox(height:8),
   _tile(Icons.notifications_active_outlined,'دریافت اعلان‌ها','روشن یا خاموش کردن اعلان‌های داخل برنامه',
    trailing:Switch(value:notificationsEnabled,activeColor:const Color(0xFF168C91),onChanged:(v)=>setState(()=>notificationsEnabled=v))),
   _tile(Icons.volume_up_outlined,'صدای اعلان','کنترل صدای اعلان‌ها',
    trailing:Switch(value:soundEnabled,activeColor:const Color(0xFF168C91),onChanged:(v)=>setState(()=>soundEnabled=v))),
   const SizedBox(height:18),
   const Text('اطلاعات برنامه',style:TextStyle(fontSize:16,fontWeight:FontWeight.w900,color:Color(0xFF173B5E))),
   const SizedBox(height:8),
   _tile(Icons.info_outline_rounded,'درباره چه خبر؟','شبکه اجتماعی چه خبر؟',trailing:const Icon(Icons.chevron_left,color:Color(0xFF8293A1))),
   _tile(Icons.verified_outlined,'نسخه برنامه','نسخه فعلی',trailing:const Text('در حال توسعه',style:TextStyle(color:Color(0xFF087F78),fontSize:12,fontWeight:FontWeight.bold))),
   const SizedBox(height:16),
   const Text('تغییرات این صفحه فعلاً در همین اجرای برنامه اعمال می‌شوند؛ ذخیره دائمی تنظیمات هنوز پیاده‌سازی نشده است.',textAlign:TextAlign.center,style:TextStyle(fontSize:11,color:Colors.black54,height:1.5)),
  ]),
 );
 Widget _tile(IconData icon,String title,String subtitle,{required Widget trailing})=>Container(
  margin:const EdgeInsets.only(bottom:9),decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(17),border:Border.all(color:const Color(0xFFE5ECEF))),
  child:ListTile(contentPadding:const EdgeInsets.symmetric(horizontal:14,vertical:5),
   leading:Container(width:42,height:42,decoration:BoxDecoration(color:const Color(0xFFE5F3F1),borderRadius:BorderRadius.circular(13)),child:Icon(icon,color:const Color(0xFF087F78))),
   title:Text(title,style:const TextStyle(fontWeight:FontWeight.w800,color:Color(0xFF173B5E),fontSize:14)),
   subtitle:Text(subtitle,style:const TextStyle(fontSize:11)),trailing:trailing));
}

class MessagesPage extends StatefulWidget {
  const MessagesPage({super.key});
  @override
  State<MessagesPage> createState() => _MessagesPageState();
}

class _MessagesPageState extends State<MessagesPage> {
  List<Map<String, dynamic>> contacts = [];
  Map<String, String> lastMessages = {};
  bool loading = true;
  String? error;
  String searchQuery = '';

  @override
  void initState() {
    super.initState();
    _loadContacts();
  }

  Future<void> _loadContacts() async {
    final client = Supabase.instance.client;
    final me = client.auth.currentUser;
    if (me == null) return;
    if (mounted) setState(() { loading = true; error = null; });
    try {
      final profileRows = await client.from('profiles')
          .select('id,full_name,avatar_url').neq('id', me.id).order('full_name');
      final myBlocks = await client.from('user_blocks')
          .select('blocked_id').eq('blocker_id', me.id);
      final blockedIds = myBlocks.map((r) => r['blocked_id'].toString()).toSet();
      final messageRows = await client.from('messages')
          .select('sender_id,receiver_id,content,created_at')
          .or('sender_id.eq.${me.id},receiver_id.eq.${me.id}')
          .order('created_at', ascending: false);
      final latest = <String, String>{};
      for (final row in messageRows) {
        final other = row['sender_id'].toString() == me.id
            ? row['receiver_id'].toString()
            : row['sender_id'].toString();
        latest.putIfAbsent(other, () => (row['content'] ?? '').toString());
      }
      final people = List<Map<String, dynamic>>.from(profileRows)
          .where((p) => !blockedIds.contains(p['id'].toString())).toList();
      people.sort((a, b) {
        final aHas = latest.containsKey(a['id'].toString());
        final bHas = latest.containsKey(b['id'].toString());
        if (aHas != bHas) return aHas ? -1 : 1;
        return (a['full_name'] ?? '').toString().compareTo((b['full_name'] ?? '').toString());
      });
      if (!mounted) return;
      setState(() { contacts = people; lastMessages = latest; loading = false; });
    } catch (e) {
      debugPrint('Load messages contacts failed: $e');
      if (mounted) setState(() { loading = false; error = 'دریافت پیام‌ها انجام نشد. اینترنت را بررسی کن.'; });
    }
  }

  Future<void> _openChat(Map<String, dynamic> person) async {
    await Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => DirectChatPage(
        userId: person['id'].toString(),
        userName: (person['full_name'] ?? 'کاربر').toString(),
        avatarUrl: person['avatar_url'] as String?,
      ),
    ));
    if (moun  @override
  Widget build(BuildContext context) {
    final filtered = contacts.where((person) {
      final name = (person['full_name'] ?? 'کاربر').toString().toLowerCase();
      return name.contains(searchQuery.trim().toLowerCase());
    }).toList();
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.fromLTRB(16, 14, 16, 12),
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF142D4E), Color(0xFF087E8B)],
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
            ),
            borderRadius: BorderRadius.circular(23),
          ),
          child: Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('گفت‌وگوها', style: TextStyle(
                      color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                    SizedBox(height: 5),
                    Text('با دوستانت در ارتباط باش',
                      style: TextStyle(color: Colors.white70, fontSize: 12)),
                  ],
                ),
              ),
              IconButton(
                onPressed: () async {
                  await Navigator.of(context).push(MaterialPageRoute(
                    builder: (_) => const GroupChatsPage()));
                  _loadContacts();
                },
                tooltip: 'گروه‌ها',
                icon: const Icon(Icons.groups_rounded, color: Colors.white),
              ),
              IconButton(
                onPressed: _loadContacts,
                tooltip: 'تازه‌سازی',
                icon: const Icon(Icons.refresh_rounded, color: Colors.white),
              ),
              const Icon(Icons.forum_rounded, color: Colors.white, size: 30),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: TextField(
            textAlign: TextAlign.right,
            onChanged: (value) => setState(() => searchQuery = value),
            decoration: InputDecoration(
              hintText: 'جست‌وجوی نام کاربران...',
              prefixIcon: const Icon(Icons.search_rounded),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(vertical: 13),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(color: Color(0xFFE2EAF0)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(color: Color(0xFFE2EAF0)),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(19, 17, 19, 9),
          child: Row(
            children: [
              const Expanded(child: Text('همه کاربران',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,
                  color: Color(0xFF18324F)))),
              Text('${filtered.length} نفر',
                style: const TextStyle(fontSize: 12, color: Colors.black54)),
            ],
          ),
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: _loadContacts,
            child: loading
                ? const Center(child: CircularProgressIndicator())
                : error != null
                    ? ListView(children: [
                        Padding(padding: const EdgeInsets.all(24),
                          child: Text(error!, textAlign: TextAlign.center))
                      ])
                    : filtered.isEmpty
                        ? ListView(children: [
                            Padding(
                              padding: const EdgeInsets.all(34),
                              child: Column(children: [
                                const Icon(Icons.mark_chat_unread_outlined,
                                  size: 48, color: Color(0xFF8CA2B3)),
                                const SizedBox(height: 12),
                                Text(searchQuery.isEmpty
                                  ? 'هنوز کاربر دیگری عضو نشده است.'
                                  : 'کاربری با این نام پیدا نشد.',
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(color: Colors.black54)),
                              ]),
                            )
                          ])
                        : ListView.separated(
                            padding: const EdgeInsets.fromLTRB(14, 2, 14, 18),
                            itemCount: filtered.length,
                            separatorBuilder: (_, __) => const SizedBox(height: 8),
                            itemBuilder: (context, index) {
                              final person = filtered[index];
                              final avatar = person['avatar_url'] as String?;
                              final id = person['id'].toString();
                              final last = lastMessages[id];
                              return Material(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(17),
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(17),
                                  onTap: () => _openChat(person),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 13, vertical: 12),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(17),
                                      border: Border.all(color: const Color(0xFFE6EDF1)),
                                    ),
                                    child: Row(
                                      children: [
                                        CircleAvatar(
                                          radius: 25,
                                          backgroundColor: const Color(0xFFEAF3FC),
                                          backgroundImage: avatar != null && avatar.isNotEmpty
                                              ? NetworkImage(avatar) : null,
                                          child: avatar == null || avatar.isEmpty
                                              ? const Icon(Icons.person, color: Color(0xFF1769AA))
                                              : null,
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text((person['full_name'] ?? 'کاربر').toString(),
                                                maxLines: 1, overflow: TextOverflow.ellipsis,
                                                style: const TextStyle(fontWeight: FontWeight.bold,
                                                  fontSize: 14, color: Color(0xFF18324F))),
                                              const SizedBox(height: 5),
                                              Text(last ?? 'برای شروع گفت‌وگو لمس کن',
                                                maxLines: 1, overflow: TextOverflow.ellipsis,
                                                style: const TextStyle(fontSize: 12,
                                                  color: Colors.black54)),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        const Icon(Icons.chevron_left_rounded,
                                          color: Color(0xFF087E8B)),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
          ),
        ),
      ],
    );
  }           ),
    )),
  ]);
}


class GroupChatsPage extends StatefulWidget {
  const GroupChatsPage({super.key});
  @override
  State<GroupChatsPage> createState() => _GroupChatsPageState();
}

class _GroupChatsPageState extends State<GroupChatsPage> {
  final client = Supabase.instance.client;
  List<Map<String, dynamic>> groups = [];
  bool loading = true;
  bool creating = false;
  RealtimeChannel? channel;

  @override
  void initState() {
    super.initState();
    _loadGroups();
    final me = client.auth.currentUser;
    if (me != null) {
      channel = client.channel('my-group-list-${me.id}')
        .onPostgresChanges(
          event: PostgresChangeEvent.insert,
          schema: 'public',
          table: 'group_chat_messages',
          callback: (_) => _loadGroups(),
        ).subscribe();
    }
  }

  Future<void> _loadGroups() async {
    final me = client.auth.currentUser;
    if (me == null) return;
    try {
      final memberships = await client.from('group_chat_members')
          .select('group_id').eq('user_id', me.id);
      final ids = memberships.map((e) => e['group_id'].toString()).toList();
      if (ids.isEmpty) {
        if (mounted) setState(() { groups = []; loading = false; });
        return;
      }
      final rows = await client.from('group_chats')
          .select('id,name,description,created_at')
          .inFilter('id', ids).order('created_at', ascending: false);
      if (mounted) setState(() { groups = List<Map<String,dynamic>>.from(rows); loading = false; });
    } catch (e) {
      debugPrint('Load groups failed: $e');
      if (mounted) setState(() => loading = false);
    }
  }

  Future<void> _createGroup() async {
    final nameController = TextEditingController();
    final descriptionController = TextEditingController();
    final name = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('ساخت گروه جدید'),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(controller: nameController, maxLength: 80,
            decoration: const InputDecoration(labelText: 'نام گروه')),
          TextField(controller: descriptionController, maxLength: 250,
            decoration: const InputDecoration(labelText: 'توضیحات (اختیاری)')),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext),
            child: const Text('انصراف')),
          FilledButton(onPressed: () => Navigator.pop(dialogContext, nameController.text.trim()),
            child: const Text('ایجاد گروه')),
        ],
      ),
    );
    final description = descriptionController.text.trim();
    nameController.dispose();
    descriptionController.dispose();
    if (name == null || name.trim().isEmpty) return;
    final me = client.auth.currentUser;
    if (me == null || creating) return;
    setState(() => creating = true);
    try {
      final created = await client.from('group_chats').insert({
        'name': name.trim(), 'description': description, 'created_by': me.id,
      }).select('id').single();
      final groupId = created['id'].toString();
      await client.from('group_chat_members').insert({
        'group_id': groupId, 'user_id': me.id, 'role': 'owner',
      });
      await _loadGroups();
      if (!mounted) return;
      final group = {'id': groupId, 'name': name.trim(), 'description': description};
      Navigator.of(context).push(MaterialPageRoute(
        builder: (_) => GroupChatPage(group: group)));
    } catch (e) {
      debugPrint('Create group failed: $e');
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('ساخت گروه انجام نشد. دوباره تلاش کن.')));
    } finally {
      if (mounted) setState(() => creating = false);
    }
  }

  @override
  void dispose() {
    if (channel != null) client.removeChannel(channel!);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('گروه‌های من'), actions: [
      IconButton(tooltip: 'کانال‌ها', onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ChannelHubPage())), icon: const Icon(Icons.campaign_rounded)),
      IconButton(onPressed: _loadGroups, icon: const Icon(Icons.refresh))]),
    floatingActionButton: FloatingActionButton.extended(
      onPressed: creating ? null : _createGroup,
      icon: const Icon(Icons.group_add), label: const Text('ساخت گروه')),
    body: loading ? const Center(child: CircularProgressIndicator())
      : groups.isEmpty ? const Center(child: Text('هنوز عضو هیچ گروهی نیستی. یک گروه بساز.'))
      : RefreshIndicator(onRefresh: _loadGroups,
        child: ListView.separated(
          padding: const EdgeInsets.all(14), itemCount: groups.length,
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemBuilder: (context, index) {
            final group = groups[index];
            return Card(child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.groups_rounded)),
              title: Text(group['name'].toString()),
              subtitle: Text((group['description'] ?? 'گفت‌وگوی گروهی').toString(),
                maxLines: 1, overflow: TextOverflow.ellipsis),
              trailing: const Icon(Icons.chevron_left),
              onTap: () => Navigator.of(context).push(MaterialPageRoute(
                builder: (_) => GroupChatPage(group: group))),
            ));
          },
        )),
  );
}


class ChannelHubPage extends StatefulWidget {
  const ChannelHubPage({super.key});
  @override
  State<ChannelHubPage> createState() => _ChannelHubPageState();
}
class _ChannelHubPageState extends State<ChannelHubPage> {
  final db=Supabase.instance.client;
  List<Map<String,dynamic>> rows=[];
  Set<String> joined={};
  bool loading=true, busy=false;
  String search='';
  @override void initState(){super.initState(); load();}
  Future<void> load() async {
    final me=db.auth.currentUser; if(me==null)return;
    try {
      final ms=await db.from('channel_members').select('channel_id').eq('user_id',me.id);
      final ids=ms.map((e)=>e['channel_id'].toString()).toSet();
      final data=await db.from('channels').select('id,name,description,created_by,is_public,created_at')
        .eq('is_public',true).order('created_at',ascending:false);
      if(mounted) setState(() { joined=ids; rows=List<Map<String,dynamic>>.from(data); loading=false; });
    } catch(e){debugPrint('Channel list: $e');if(mounted)setState(()=>loading=false);}
  }
  Future<void> create() async {
    final n=TextEditingController(), d=TextEditingController();
    final ok=await showDialog<bool>(context:context,builder:(c)=>AlertDialog(
      title:const Text('ساخت کانال'),
      content:Column(mainAxisSize:MainAxisSize.min,children:[
        TextField(controller:n,maxLength:80,decoration:const InputDecoration(labelText:'نام کانال')),
        TextField(controller:d,maxLength:300,decoration:const InputDecoration(labelText:'توضیحات')),
        const Text('کانال عمومی است و همه کاربران می‌توانند آن را پیدا کنند و عضو شوند.',style:TextStyle(fontSize:12))
      ]),
      actions:[TextButton(onPressed:()=>Navigator.pop(c,false),child:const Text('لغو')),
        FilledButton(onPressed:()=>Navigator.pop(c,true),child:const Text('ایجاد'))]));
    final name=n.text.trim(), desc=d.text.trim(); n.dispose();d.dispose();
    final me=db.auth.currentUser;
    if(ok!=true||name.length<2||me==null||busy)return;
    setState(()=>busy=true);
    try {
      final row=await db.from('channels').insert({'name':name,'description':desc,'created_by':me.id,'is_public':true}).select('id').single();
      final id=row['id'].toString();
      await db.from('channel_members').insert({'channel_id':id,'user_id':me.id,'role':'owner'});
      await load();
      if(mounted)Navigator.push(context,MaterialPageRoute(builder:(_)=>ChannelPage(channel:{'id':id,'name':name,'description':desc,'created_by':me.id})));
    } catch(e){debugPrint('Create channel: $e');if(mounted)ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('ساخت کانال انجام نشد.')));}
    finally{if(mounted)setState(()=>busy=false);}
  }
  Future<void> join(Map<String,dynamic> c) async {
    final me=db.auth.currentUser;if(me==null||busy)return;setState(()=>busy=true);
    try{
      await db.from('channel_members').insert({'channel_id':c['id'],'user_id':me.id,'role':'member'});
      await load();if(mounted)Navigator.push(context,MaterialPageRoute(builder:(_)=>ChannelPage(channel:c)));
    }catch(e){debugPrint('Join channel: $e');if(mounted)ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('عضویت انجام نشد.')));}
    finally{if(mounted)setState(()=>busy=false);}
  }
  @override Widget build(BuildContext context){
    final list=rows.where((c)=>c['name'].toString().toLowerCase().contains(search.toLowerCase())).toList();
    final mine=list.where((c)=>joined.contains(c['id'].toString())).toList();
    final discover=list.where((c)=>!joined.contains(c['id'].toString())).toList();
    Widget tile(Map<String,dynamic> c,bool isJoined)=>Card(child:ListTile(
      leading:const CircleAvatar(child:Icon(Icons.campaign_rounded)),
      title:Text(c['name'].toString()),
      subtitle:Text((c['description']??'کانال عمومی').toString(),maxLines:1,overflow:TextOverflow.ellipsis),
      trailing:isJoined?const Icon(Icons.chevron_left):TextButton(onPressed:busy?null:()=>join(c),child:const Text('عضویت')),
      onTap:isJoined?()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>ChannelPage(channel:c))):null));
    return Scaffold(appBar:AppBar(title:const Text('کانال‌ها')),
      floatingActionButton:FloatingActionButton.extended(onPressed:busy?null:create,icon:const Icon(Icons.add),label:const Text('ساخت کانال')),
      body:Column(children:[
        Padding(padding:const EdgeInsets.all(14),child:TextField(onChanged:(v)=>setState(()=>search=v),
          decoration:const InputDecoration(hintText:'جست‌وجوی کانال‌ها',prefixIcon:Icon(Icons.search)))),
        Expanded(child:loading?const Center(child:CircularProgressIndicator()):RefreshIndicator(onRefresh:load,
          child:ListView(padding:const EdgeInsets.fromLTRB(12,0,12,90),children:[
            const Padding(padding:EdgeInsets.all(8),child:Text('کانال‌های من',style:TextStyle(fontSize:17,fontWeight:FontWeight.bold))),
            if(mine.isEmpty)const Padding(padding:EdgeInsets.all(12),child:Text('هنوز عضو کانالی نیستی.')),
            ...mine.map((c)=>tile(c,true)),
            const Padding(padding:EdgeInsets.fromLTRB(8,20,8,8),child:Text('کشف کانال‌ها',style:TextStyle(fontSize:17,fontWeight:FontWeight.bold))),
            if(discover.isEmpty)const Padding(padding:EdgeInsets.all(12),child:Text('کانال عمومی دیگری پیدا نشد.')),
            ...discover.map((c)=>tile(c,false)),
          ])))
      ]));
  }
}

class ChannelPage extends StatefulWidget {
  final Map<String,dynamic> channel;
  const ChannelPage({super.key,required this.channel});
  @override State<ChannelPage> createState()=>_ChannelPageState();
}
class _ChannelPageState extends State<ChannelPage>{
  final db=Supabase.instance.client, controller=TextEditingController();
  List<Map<String,dynamic>> messages=[];
  bool loading=true,sending=false,canPublish=false;
  RealtimeChannel? realtime;
  String get id=>widget.channel['id'].toString();
  @override void initState(){super.initState();load();realtime=db.channel('channel-feed-$id')
    .onPostgresChanges(event:PostgresChangeEvent.insert,schema:'public',table:'channel_messages',
      filter:PostgresChangeFilter(type:PostgresChangeFilterType.eq,column:'channel_id',value:id),callback:(_)=>load()).subscribe();}
  Future<void> load() async {
    try{
      final me=db.auth.currentUser;
      final m=me==null?null:await db.from('channel_members').select('role').eq('channel_id',id).eq('user_id',me.id).maybeSingle();
      final data=await db.from('channel_messages').select('id,sender_id,content,created_at').eq('channel_id',id).order('created_at');
      if(mounted) setState(() { canPublish=m?['role']=='owner'||m?['role']=='admin'; messages=List<Map<String,dynamic>>.from(data); loading=false; });
    }catch(e){debugPrint('Channel feed: $e');if(mounted)setState(()=>loading=false);}
  }
  Future<void> publish() async {
    final text=controller.text.trim(),me=db.auth.currentUser;if(text.isEmpty||me==null||sending||!canPublish)return;
    setState(()=>sending=true);
    try{await db.from('channel_messages').insert({'channel_id':id,'sender_id':me.id,'content':text});controller.clear();await load();}
    catch(e){debugPrint('Publish channel: $e');if(mounted)ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('انتشار مطلب انجام نشد.')));}
    finally{if(mounted)setState(()=>sending=false);}
  }
  Future<void> leave() async {
    final me=db.auth.currentUser;if(me==null)return;
    try{await db.from('channel_members').delete().eq('channel_id',id).eq('user_id',me.id);if(mounted)Navigator.pop(context);}
    catch(e){if(mounted)ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('خروج از کانال انجام نشد.')));}
  }
  @override void dispose(){controller.dispose();if(realtime!=null)db.removeChannel(realtime!);super.dispose();}
  @override Widget build(BuildContext context)=>Scaffold(
    appBar:AppBar(title:Text(widget.channel['name'].toString()),actions:[if(!canPublish)IconButton(tooltip:'خروج از کانال',onPressed:leave,icon:const Icon(Icons.logout))]),
    body:Column(children:[
      if((widget.channel['description']??'').toString().isNotEmpty)Padding(padding:const EdgeInsets.all(12),child:Text(widget.channel['description'].toString())),
      Expanded(child:loading?const Center(child:CircularProgressIndicator()):RefreshIndicator(onRefresh:load,
        child:messages.isEmpty?ListView(children:const [SizedBox(height:100),Center(child:Text('هنوز مطلبی منتشر نشده است.'))]):
        ListView.builder(padding:const EdgeInsets.all(12),itemCount:messages.length,itemBuilder:(_,i)=>Card(child:ListTile(
          leading:const CircleAvatar(child:Icon(Icons.campaign)),title:Text(messages[i]['content'].toString()),subtitle:Text(messages[i]['created_at'].toString())))))),
      if(canPublish)SafeArea(top:false,child:Padding(padding:const EdgeInsets.all(10),child:Row(children:[
        Expanded(child:TextField(controller:controller,minLines:1,maxLines:4,decoration:const InputDecoration(hintText:'انتشار مطلب در کانال...'))),
        IconButton.filled(onPressed:sending?null:publish,icon:sending?const SizedBox(width:18,height:18,child:CircularProgressIndicator(strokeWidth:2)):const Icon(Icons.send))
      ])))
    ]));
}

class GroupChatPage extends StatefulWidget {
  final Map<String, dynamic> group;
  const GroupChatPage({super.key, required this.group});
  @override
  State<GroupChatPage> createState() => _GroupChatPageState();
}

class _GroupChatPageState extends State<GroupChatPage> {
  final client = Supabase.instance.client;
  final controller = TextEditingController();
  final scrollController = ScrollController();
  List<Map<String, dynamic>> messages = [];
  bool loading = true;
  bool sending = false;
  RealtimeChannel? channel;

  String get groupId => widget.group['id'].toString();

  @override
  void initState() {
    super.initState();
    _loadMessages();
    channel = client.channel('group-chat-$groupId')
      .onPostgresChanges(event: PostgresChangeEvent.insert,
        schema: 'public', table: 'group_chat_messages',
        filter: PostgresChangeFilter(type: PostgresChangeFilterType.eq,
          column: 'group_id', value: groupId),
        callback: (_) => _loadMessages())
      .subscribe();
  }

  Future<void> _loadMessages() async {
    try {
      final rows = await client.from('group_chat_messages')
        .select('id,group_id,sender_id,content,media_path,media_type,created_at')
        .eq('group_id', groupId).order('created_at');
      final ids = rows.map((r) => r['sender_id'].toString()).toSet().toList();
      final profiles = ids.isEmpty ? <dynamic>[] : await client.from('profiles')
        .select('id,full_name,avatar_url').inFilter('id', ids);
      final names = <String,String>{for (final p in profiles)
        p['id'].toString(): (p['full_name'] ?? 'کاربر').toString()};
      final hydrated = await Future.wait(rows.map((r) async {
        final item = <String,dynamic>{
          ...Map<String,dynamic>.from(r),
          'sender_name': names[r['sender_id'].toString()] ?? 'کاربر',
        };
        if (r['media_type'] == 'audio' && r['media_path'] != null) {
          try {
            item['audio_url'] = await client.storage.from('group-audio')
              .createSignedUrl(r['media_path'].toString(), 3600);
          } catch (e) {
            debugPrint('Create group audio URL failed: $e');
          }
        }
        return item;
      }));
      if (mounted) setState(() { messages = hydrated; loading = false; });
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (scrollController.hasClients) scrollController.jumpTo(
          scrollController.position.maxScrollExtent);
      });
    } catch (e) {
      debugPrint('Load group messages failed: $e');
      if (mounted) setState(() => loading = false);
    }
  }


  Future<List<Map<String, dynamic>>> _getMembers() async {
    final rows = await client.from('group_chat_members')
      .select('user_id,role,joined_at').eq('group_id', groupId);
    final ids = rows.map((r) => r['user_id'].toString()).toList();
    final profiles = ids.isEmpty ? <dynamic>[] : await client.from('profiles')
      .select('id,full_name,avatar_url').inFilter('id', ids);
    final byId = <String,Map<String,dynamic>>{
      for (final p in profiles) p['id'].toString(): Map<String,dynamic>.from(p)
    };
    return rows.map((r) {
      final id = r['user_id'].toString();
      return <String,dynamic>{
        ...Map<String,dynamic>.from(r),
        'user_id': id,
        'full_name': byId[id]?['full_name'] ?? 'کاربر',
        'avatar_url': byId[id]?['avatar_url'],
      };
    }).toList();
  }

  Future<void> _inviteMembers() async {
    try {
      final members = await _getMembers();
      final memberIds = members.map((m) => m['user_id'].toString()).toSet();
      final me = client.auth.currentUser;
      final profiles = await client.from('profiles')
        .select('id,full_name,avatar_url')
        .neq('id', me?.id ?? '')
        .order('full_name');
      final candidates = List<Map<String,dynamic>>.from(profiles)
        .where((p) => !memberIds.contains(p['id'].toString())).toList();
      if (!mounted) return;
      if (candidates.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('کاربر جدیدی برای افزودن وجود ندارد.')));
        return;
      }
      await showModalBottomSheet(
        context: context, isScrollControlled: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(22))),
        builder: (sheetContext) => SafeArea(
          child: SizedBox(height: MediaQuery.of(sheetContext).size.height * .68,
            child: Column(children: [
              const Padding(padding: EdgeInsets.all(16),
                child: Text('افزودن عضو به گروه',
                  style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold))),
              Expanded(child: ListView.builder(
                itemCount: candidates.length,
                itemBuilder: (context,index) {
                  final person = candidates[index];
                  final avatar = person['avatar_url'] as String?;
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundImage: avatar != null && avatar.isNotEmpty
                        ? NetworkImage(avatar) : null,
                      child: avatar == null || avatar.isEmpty
                        ? const Icon(Icons.person) : null),
                    title: Text((person['full_name'] ?? 'کاربر').toString()),
                    trailing: const Icon(Icons.person_add_alt_1,color: Color(0xFF087E8B)),
                    onTap: () async {
                      try {
                        await client.from('group_chat_members').insert({
                          'group_id': groupId,
                          'user_id': person['id'].toString(),
                          'role': 'member',
                        });
                        if (sheetContext.mounted) Navigator.pop(sheetContext);
                        if (mounted) ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('${person['full_name'] ?? 'کاربر'} به گروه اضافه شد.')));
                      } catch (e) {
                        debugPrint('Invite group member failed: $e');
                        if (mounted) ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('افزودن عضو انجام نشد. دسترسی مدیر گروه را بررسی کن.')));
                      }
                    },
                  );
                },
              )),
            ]),
          ),
        ),
      );
    } catch (e) {
      debugPrint('Load invite candidates failed: $e');
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('فهرست کاربران دریافت نشد.')));
    }
  }

  Future<void> _showMembers() async {
    try {
      final members = await _getMembers();
      if (!mounted) return;
      await showModalBottomSheet(
        context: context, isScrollControlled: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(22))),
        builder: (sheetContext) => SafeArea(
          child: SizedBox(height: MediaQuery.of(sheetContext).size.height * .62,
            child: Column(children: [
              const Padding(padding: EdgeInsets.all(16),
                child: Text('اعضای گروه',
                  style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold))),
              Expanded(child: ListView.builder(
                itemCount: members.length,
                itemBuilder: (context,index) {
                  final member = members[index];
                  final role = member['role'].toString();
                  final isOwnerOrAdmin = role == 'owner' || role == 'admin';
                  final myRole = members.firstWhere(
                    (m) => m['user_id'] == client.auth.currentUser?.id,
                    orElse: () => <String,dynamic>{})['role']?.toString();
                  final canRemove = (myRole == 'owner' || myRole == 'admin')
                    && role == 'member';
                  final avatar = member['avatar_url'] as String?;
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundImage: avatar != null && avatar.isNotEmpty
                        ? NetworkImage(avatar) : null,
                      child: avatar == null || avatar.isEmpty
                        ? const Icon(Icons.person) : null),
                    title: Text((member['full_name'] ?? 'کاربر').toString()),
                    subtitle: Text(role == 'owner' ? 'سازنده گروه'
                      : role == 'admin' ? 'مدیر' : 'عضو'),
                    trailing: myRole == 'owner' && role != 'owner'
                      ? PopupMenuButton<String>(
                          onSelected: (value) {
                            if (value == 'admin') _changeMemberRole(member, 'admin');
                            if (value == 'member') _changeMemberRole(member, 'member');
                            if (value == 'remove') _removeGroupMember(member);
                          },
                          itemBuilder: (_) => [
                            if (role == 'member')
                              const PopupMenuItem(value: 'admin', child: Text('تعیین به‌عنوان مدیر')),
                            if (role == 'admin')
                              const PopupMenuItem(value: 'member', child: Text('برداشتن مدیریت')),
                            if (role == 'member')
                              const PopupMenuItem(value: 'remove', child: Text('حذف از گروه')),
                          ],
                        )
                      : Icon(isOwnerOrAdmin ? Icons.shield_rounded : Icons.person_outline),
                  );
                },
              )),
            ]),
          ),
        ),
      );
    } catch (e) {
      debugPrint('Load group members failed: $e');
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('فهرست اعضا دریافت نشد.')));
    }
  }


  Future<void> _editGroup() async {
    try {
      final me = client.auth.currentUser;
      final membership = await client.from('group_chat_members')
        .select('role').eq('group_id', groupId)
        .eq('user_id', me!.id).maybeSingle();
      final role = membership?['role']?.toString();
      if (role != 'owner' && role != 'admin') {
        if (mounted) ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('فقط مدیران می‌توانند اطلاعات گروه را تغییر دهند.')));
        return;
      }
      final nameController = TextEditingController(
        text: widget.group['name']?.toString() ?? '');
      final descriptionController = TextEditingController(
        text: widget.group['description']?.toString() ?? '');
      final result = await showDialog<bool>(
        context: context,
        builder: (dctx) => AlertDialog(
          title: const Text('ویرایش اطلاعات گروه'),
          content: Column(mainAxisSize: MainAxisSize.min, children: [
            TextField(controller: nameController, maxLength: 80,
              decoration: const InputDecoration(labelText: 'نام گروه')),
            TextField(controller: descriptionController, maxLength: 250,
              decoration: const InputDecoration(labelText: 'توضیحات')),
          ]),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dctx,false),
              child: const Text('انصراف')),
            FilledButton(onPressed: () => Navigator.pop(dctx,true),
              child: const Text('ذخیره')),
          ],
        ));
      if (result == true && nameController.text.trim().isNotEmpty) {
        await client.rpc('update_group_details', params: {
          'p_group_id': groupId,
          'p_name': nameController.text.trim(),
          'p_description': descriptionController.text.trim(),
        });
        if (mounted) setState(() {
          widget.group['name'] = nameController.text.trim();
          widget.group['description'] = descriptionController.text.trim();
        });
      }
      nameController.dispose();
      descriptionController.dispose();
    } catch (e) {
      debugPrint('Edit group details failed: $e');
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('ویرایش اطلاعات گروه انجام نشد.')));
    }
  }


  Future<void> _removeGroupMember(Map<String,dynamic> member) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (dctx) => AlertDialog(
        title: const Text('حذف عضو'),
        content: Text('آیا ${member['full_name']} از گروه حذف شود؟'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dctx,false),
            child: const Text('انصراف')),
          FilledButton(onPressed: () => Navigator.pop(dctx,true),
            child: const Text('حذف')),
        ],
      ));
    if (ok != true) return;
    try {
      await client.from('group_chat_members').delete()
        .eq('group_id', groupId).eq('user_id', member['user_id'].toString());
      if (mounted) {
        Navigator.of(context).pop();
        _showMembers();
      }
    } catch (e) {
      debugPrint('Remove group member failed: $e');
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('حذف عضو انجام نشد.')));
    }
  }

  Future<void> _changeMemberRole(Map<String,dynamic> member, String role) async {
    try {
      await client.rpc('set_group_member_role', params: {
        'p_group_id': groupId,
        'p_user_id': member['user_id'].toString(),
        'p_role': role,
      });
      if (mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(role == 'admin' ? 'عضو به مدیر ارتقا یافت.' : 'دسترسی مدیریت برداشته شد.')));
        _showMembers();
      }
    } catch (e) {
      debugPrint('Change group role failed: $e');
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تغییر سمت عضو انجام نشد.')));
    }
  }


  final AudioRecorder audioRecorder = AudioRecorder();
  bool recordingAudio = false;

  Future<void> _startAudioRecording() async {
    try {
      final allowed = await audioRecorder.hasPermission();
      if (!allowed) {
        if (mounted) ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('برای ضبط پیام صوتی، اجازه میکروفون لازم است.')));
        return;
      }
      final path = '${Directory.systemTemp.path}/group_audio_${DateTime.now().millisecondsSinceEpoch}.m4a';
      await audioRecorder.start(
        const RecordConfig(encoder: AudioEncoder.aacLc, bitRate: 64000, sampleRate: 44100),
        path: path,
      );
      if (mounted) setState(() => recordingAudio = true);
    } catch (e) {
      debugPrint('Start group audio recording failed: $e');
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('شروع ضبط صدا ممکن نشد.')));
    }
  }

  Future<void> _stopAndSendAudio() async {
    if (!recordingAudio) return;
    try {
      final path = await audioRecorder.stop();
      if (mounted) setState(() => recordingAudio = false);
      if (path == null) return;
      final file = File(path);
      if (!await file.exists() || await file.length() < 500) {
        if (await file.exists()) await file.delete();
        return;
      }
      final me = client.auth.currentUser;
      if (me == null) return;
      final objectPath = '$groupId/${me.id}/${DateTime.now().millisecondsSinceEpoch}.m4a';
      await client.storage.from('group-audio').upload(
        objectPath, file,
        fileOptions: const FileOptions(contentType: 'audio/mp4', upsert: false),
      );
      await client.from('group_chat_messages').insert({
        'group_id': groupId,
        'sender_id': me.id,
        'content': 'پیام صوتی',
        'media_path': objectPath,
        'media_type': 'audio',
      });
      await file.delete();
      await _loadMessages();
    } catch (e) {
      debugPrint('Send group audio failed: $e');
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('ارسال پیام صوتی انجام نشد.')));
    }
  }

  Future<void> _send() async {
    final me = client.auth.currentUser;
    final text = controller.text.trim();
    if (me == null || text.isEmpty || sending) return;
    setState(() => sending = true);
    try {
      await client.from('group_chat_messages').insert({
        'group_id': groupId, 'sender_id': me.id, 'content': text,
      });
      controller.clear();
      await _loadMessages();
    } catch (e) {
      debugPrint('Send group message failed: $e');
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('ارسال پیام گروهی انجام نشد.')));
    } finally {
      if (mounted) setState(() => sending = false);
    }
  }

  @override
  void dispose() {
    controller.dispose();
    scrollController.dispose();
    audioRecorder.dispose();
    if (channel != null) client.removeChannel(channel!);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final myId = client.auth.currentUser?.id;
    return Scaffold(
      appBar: AppBar(title: Text(widget.group['name'].toString()),
        actions: [
          IconButton(tooltip: 'ویرایش گروه', onPressed: _editGroup,
            icon: const Icon(Icons.edit_rounded)),
          IconButton(tooltip: 'افزودن عضو', onPressed: _inviteMembers,
            icon: const Icon(Icons.person_add_alt_1)),
          IconButton(tooltip: 'اعضای گروه', onPressed: _showMembers,
            icon: const Icon(Icons.groups_rounded)),
        ]),
      body: Column(children: [
        Expanded(child: loading ? const Center(child: CircularProgressIndicator())
          : messages.isEmpty ? const Center(child: Text('اولین پیام گروه را بفرست!'))
          : ListView.builder(controller: scrollController,
            padding: const EdgeInsets.all(12), itemCount: messages.length,
            itemBuilder: (context, index) {
              final msg = messages[index];
              final mine = msg['sender_id'] == myId;
              return Align(alignment: mine ? Alignment.centerLeft : Alignment.centerRight,
                child: Container(
                  margin: const EdgeInsets.symmetric(vertical: 4),
                  padding: const EdgeInsets.all(12),
                  constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * .78),
                  decoration: BoxDecoration(
                    color: mine ? const Color(0xFFDDF2EF) : Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: const Color(0xFFE2EAF0))),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (!mine) Text(msg['sender_name'].toString(),
                        style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold,
                          color: Color(0xFF087E8B))),
                      if (msg['media_type'] == 'audio')
                        AudioMessageBubble(url: msg['audio_url']?.toString())
                      else
                        Text(msg['content'].toString()),
                    ]),
                ));
            })),
        SafeArea(top: false, child: Padding(
          padding: const EdgeInsets.fromLTRB(10, 6, 10, 8),
          child: Row(children: [
            IconButton(
              tooltip: recordingAudio ? 'پایان ضبط و ارسال' : 'ضبط پیام صوتی',
              onPressed: sending ? null : (recordingAudio ? _stopAndSendAudio : _startAudioRecording),
              color: recordingAudio ? Colors.red : const Color(0xFF087E8B),
              icon: Icon(recordingAudio ? Icons.stop_circle_rounded : Icons.mic_rounded),
            ),
            Expanded(child: TextField(controller: controller, minLines: 1, maxLines: 4,
              decoration: InputDecoration(hintText: recordingAudio ? 'در حال ضبط صدا...' : 'پیام گروه...',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(24))),
              onSubmitted: (_) => _send())),
            const SizedBox(width: 8),
            IconButton.filled(onPressed: sending ? null : _send,
              icon: sending ? const SizedBox(width: 18,height: 18,
                child: CircularProgressIndicator(strokeWidth: 2))
                : const Icon(Icons.send)),
          ]),
        )),
      ]),
    );
  }
}


class AudioMessageBubble extends StatefulWidget {
  final String? url;
  const AudioMessageBubble({super.key, required this.url});
  @override
  State<AudioMessageBubble> createState() => _AudioMessageBubbleState();
}

class _AudioMessageBubbleState extends State<AudioMessageBubble> {
  final AudioPlayer player = AudioPlayer();
  PlayerState state = PlayerState.stopped;
  bool loading = false;
  StreamSubscription<PlayerState>? subscription;

  @override
  void initState() {
    super.initState();
    subscription = player.onPlayerStateChanged.listen((value) {
      if (mounted) setState(() => state = value);
    });
  }

  Future<void> _toggle() async {
    if (widget.url == null || loading) return;
    try {
      if (state == PlayerState.playing) {
        await player.pause();
      } else {
        setState(() => loading = true);
        await player.play(UrlSource(widget.url!));
      }
    } catch (e) {
      debugPrint('Play group audio failed: $e');
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  void dispose() {
    subscription?.cancel();
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Row(mainAxisSize: MainAxisSize.min, children: [
    IconButton(
      visualDensity: VisualDensity.compact,
      onPressed: widget.url == null ? null : _toggle,
      icon: loading ? const SizedBox(width: 18,height: 18,
        child: CircularProgressIndicator(strokeWidth: 2))
        : Icon(state == PlayerState.playing ? Icons.pause_circle_filled
          : Icons.play_circle_fill, size: 34, color: const Color(0xFF087E8B)),
    ),
    const Text('پیام صوتی'),
  ]);
}

class DirectChatPage extends StatefulWidget {
  final String userId;
  final String userName;
  final String? avatarUrl;
  const DirectChatPage({super.key, required this.userId, required this.userName, this.avatarUrl});
  @override
  State<DirectChatPage> createState() => _DirectChatPageState();
}

class _DirectChatPageState extends State<DirectChatPage> {
  final controller = TextEditingController();
  final scrollController = ScrollController();
  List<Map<String, dynamic>> messages = [];
  bool loading = true;
  bool sending = false;
  String? error;
  RealtimeChannel? channel;

  @override
  void initState() {
    super.initState();
    _loadMessages();
    final me = Supabase.instance.client.auth.currentUser;
    if (me != null) {
      channel = Supabase.instance.client.channel('direct-chat-${me.id}-${widget.userId}')
        .onPostgresChanges(
          event: PostgresChangeEvent.insert,
          schema: 'public',
          table: 'messages',
          callback: (payload) {
            final row = payload.newRecord;
            if (row['sender_id'] == me.id || row['sender_id'] == widget.userId) {
              _loadMessages();
            }
          },
        )
        .subscribe();
    }
  }

  Future<void> _loadMessages() async {
    final me = Supabase.instance.client.auth.currentUser;
    if (me == null) return;
    try {
      final rows = await Supabase.instance.client.from('messages')
        .select('id,sender_id,receiver_id,content,media_path,media_type,created_at')
        .or('and(sender_id.eq.${me.id},receiver_id.eq.${widget.userId}),and(sender_id.eq.${widget.userId},receiver_id.eq.${me.id})')
        .order('created_at');
      final hydrated = <Map<String, dynamic>>[];
      for (final raw in rows) {
        final row = Map<String, dynamic>.from(raw);
        final path = row['media_path'] as String?;
        if (path != null && path.isNotEmpty) {
          try {
            final signed = await Supabase.instance.client.storage
              .from('private-messages').createSignedUrl(path, 3600);
            row['media_url'] = signed;
          } catch (e) {
            debugPrint('Create message media URL failed: $e');
          }
        }
        hydrated.add(row);
      }
      if (!mounted) return;
      setState(() { messages = hydrated; loading = false; error = null; });
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (scrollController.hasClients) {
          scrollController.jumpTo(scrollController.position.maxScrollExtent);
        }
      });
    } catch (e) {
      debugPrint('Load direct messages failed: $e');
      if (mounted) setState(() { loading = false; error = 'بارگذاری گفت‌وگو انجام نشد.'; });
    }
  }

  Future<void> _sendMessage({String? mediaPath, String? mediaType}) async {
    final text = controller.text.trim();
    final me = Supabase.instance.client.auth.currentUser;
    if ((text.isEmpty && mediaPath == null) || me == null || sending) return;
    setState(() => sending = true);
    try {
      await Supabase.instance.client.from('messages').insert({
        'sender_id': me.id,
        'receiver_id': widget.userId,
        'content': text,
        'media_path': mediaPath,
        'media_type': mediaType,
      });
      controller.clear();
      await _loadMessages();
    } catch (e) {
      debugPrint('Send direct message failed: $e');
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('ارسال پیام انجام نشد. دوباره تلاش کن.')));
    } finally {
      if (mounted) setState(() => sending = false);
    }
  }

  Future<void> _pickAndSendMedia({required bool video}) async {
    final me = Supabase.instance.client.auth.currentUser;
    if (me == null || sending) return;
    try {
      final picker = ImagePicker();
      final XFile? file = video
          ? await picker.pickVideo(source: ImageSource.gallery, maxDuration: const Duration(minutes: 2))
          : await picker.pickImage(source: ImageSource.gallery, imageQuality: 85);
      if (file == null) return;
      final bytes = await file.length();
      if (bytes > 50 * 1024 * 1024) {
        if (mounted) ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('حجم فایل باید کمتر از ۵۰ مگابایت باشد.')));
        return;
      }
      final extension = file.name.contains('.') ? file.name.split('.').last.toLowerCase() : (video ? 'mp4' : 'jpg');
      final path = '${me.id}/${widget.userId}/${DateTime.now().microsecondsSinceEpoch}.$extension';
      setState(() => sending = true);
      final fileBytes = await file.readAsBytes();
      await Supabase.instance.client.storage.from('private-messages').uploadBinary(
        path, fileBytes,
        fileOptions: FileOptions(
          contentType: file.mimeType ?? (video ? 'video/mp4' : 'image/jpeg'),
          upsert: false,
        ),
      );
      setState(() => sending = false);
      await _sendMessage(mediaPath: path, mediaType: video ? 'video' : 'image');
    } catch (e) {
      debugPrint('Upload message media failed: $e');
      if (mounted) {
        setState(() => sending = false);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('ارسال عکس یا ویدئو انجام نشد.')));
      }
    }
  }

  @override
  void dispose() {
    controller.dispose();
    scrollController.dispose();
    if (channel != null) Supabase.instance.client.removeChannel(channel!);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final myId = Supabase.instance.client.auth.currentUser?.id;
    return Scaffold(
      appBar: AppBar(
        title: Row(children: [
          CircleAvatar(
            radius: 17,
            backgroundImage: widget.avatarUrl != null && widget.avatarUrl!.isNotEmpty ? NetworkImage(widget.avatarUrl!) : null,
            child: widget.avatarUrl == null || widget.avatarUrl!.isEmpty ? const Icon(Icons.person, size: 19) : null,
          ),
          const SizedBox(width: 10),
          Text(widget.userName),
        ]),
        actions: [
          IconButton(
            tooltip: 'تماس صوتی',
            icon: const Icon(Icons.call),
            onPressed: () {
              Navigator.of(context).push(MaterialPageRoute(
                builder: (_) => VoiceCallPage(
                  userId: widget.userId,
                  userName: widget.userName,
                  avatarUrl: widget.avatarUrl,
                ),
              ));
            },
          ),
        ],
      ),
      body: Column(children: [
        Expanded(child: loading
          ? const Center(child: CircularProgressIndicator())
          : error != null
            ? Center(child: Text(error!))
            : messages.isEmpty
              ? const Center(child: Text('هنوز پیامی وجود ندارد. اولین پیام را بفرست!'))
              : ListView.builder(
                  controller: scrollController,
                  padding: const EdgeInsets.all(12),
                  itemCount: messages.length,
                  itemBuilder: (context, index) {
                    final message = messages[index];
                    final mine = message['sender_id'] == myId;
                    return Align(
                      alignment: mine ? Alignment.centerLeft : Alignment.centerRight,
                      child: Container(
                        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.78),
                        margin: const EdgeInsets.symmetric(vertical: 4),
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        decoration: BoxDecoration(
                          color: mine ? const Color(0xFFE4F0FC) : Colors.white,
                          borderRadius: BorderRadius.only(
                            topLeft: const Radius.circular(18),
                            topRight: const Radius.circular(18),
                            bottomLeft: Radius.circular(mine ? 18 : 5),
                            bottomRight: Radius.circular(mine ? 5 : 18),
                          ),
                          border: Border.all(
                            color: mine ? const Color(0xFFD3E5F7) : Colors.blueGrey.shade100,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.blueGrey.withValues(alpha: 0.06),
                              blurRadius: 5,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (message['media_type'] == 'image' && message['media_url'] != null)
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.network(message['media_url'].toString(),
                                  width: (MediaQuery.of(context).size.width * 0.62).clamp(120.0, 220.0),
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => const Text('نمایش عکس ممکن نیست.')),
                              ),
                            if (message['media_type'] == 'video' && message['media_url'] != null)
                              ChatVideoMessage(url: message['media_url'].toString()),
                            if ((message['content'] ?? '').toString().isNotEmpty) ...[
                              if (message['media_path'] != null) const SizedBox(height: 6),
                              Text((message['content'] ?? '').toString()),
                            ],
                            if (message['media_path'] != null && message['media_url'] == null)
                              const Text('پیوست در دسترس نیست.'),
                          ],
                        ),
                      ),
                    );
                  },
                )),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(10, 6, 10, 8),
            child: Row(children: [
              PopupMenuButton<String>(
                enabled: !sending,
                icon: const Icon(Icons.attach_file),
                onSelected: (kind) => _pickAndSendMedia(video: kind == 'video'),
                itemBuilder: (_) => const [
                  PopupMenuItem(value: 'image', child: Text('ارسال عکس')),
                  PopupMenuItem(value: 'video', child: Text('ارسال ویدئو')),
                ],
              ),
              Expanded(child: TextField(
                controller: controller,
                minLines: 1,
                maxLines: 4,
                maxLength: 4000,
                decoration: InputDecoration(
                  hintText: 'پیام بنویس...',
                  counterText: '',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(24)),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                ),
                onSubmitted: (_) => _sendMessage(),
              )),
              const SizedBox(width: 8),
              IconButton.filled(
                onPressed: sending ? null : _sendMessage,
                icon: sending
                  ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                  : const Icon(Icons.send),
              ),
            ]),
          ),
        ),
      ]),
    );
  }
}


class ChatVideoMessage extends StatefulWidget {
  final String url;
  const ChatVideoMessage({super.key, required this.url});
  @override
  State<ChatVideoMessage> createState() => _ChatVideoMessageState();
}

class _ChatVideoMessageState extends State<ChatVideoMessage> {
  late final VideoPlayerController controller;
  @override
  void initState() {
    super.initState();
    controller = VideoPlayerController.networkUrl(Uri.parse(widget.url))
      ..initialize().then((_) { if (mounted) setState(() {}); });
  }
  @override
  void dispose() { controller.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final available = constraints.maxWidth.isFinite
          ? constraints.maxWidth
          : MediaQuery.of(context).size.width * 0.62;
      final videoWidth = available.clamp(120.0, 220.0);
      if (!controller.value.isInitialized) {
        return SizedBox(
          width: videoWidth,
          height: videoWidth * 0.68,
          child: const Center(child: CircularProgressIndicator()),
        );
      }
      return SizedBox(
        width: videoWidth,
        child: Column(children: [
          AspectRatio(aspectRatio: controller.value.aspectRatio,
            child: VideoPlayer(controller)),
          IconButton(
            onPressed: () => setState(() {
              controller.value.isPlaying ? controller.pause() : controller.play();
            }),
            icon: Icon(controller.value.isPlaying ? Icons.pause_circle : Icons.play_circle),
          ),
        ]),
      );
    });
  }
}

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});
  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool loading = true;
  bool saving = false;
  String? fullName;
  String? email;
  String? avatarUrl;
  String? error;
  int followersCount = 0;
  int followingCount = 0;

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
      final row = await Supabase.instance.client
          .from('profiles').select('full_name,avatar_url').eq('id', user.id).maybeSingle();
      if (row != null) {
        fullName = row['full_name'] as String?;
        avatarUrl = row['avatar_url'] as String?;
      } else {
        fullName = user.userMetadata?['full_name'] ??
            user.userMetadata?['name'] ?? user.email?.split('@').first ?? 'کاربر';
        avatarUrl = user.userMetadata?['avatar_url'] ?? user.userMetadata?['picture'];
      }
      final client = Supabase.instance.client;
      final followerRows = await client.from('user_follows').select('follower_id').eq('following_id', user.id);
      final followingRows = await client.from('user_follows').select('following_id').eq('follower_id', user.id);
      followersCount = followerRows.length;
      followingCount = followingRows.length;
    } catch (e) {
      error = 'دریافت اطلاعات پروفایل انجام نشد. اینترنت را بررسی کن.';
    }
    if (mounted) setState(() => loading = false);
  }


  Future<void> _showFollowList({required bool showFollowers}) async {
    final user = Supabase.instance.client.auth.currentUser;
    if (user == null) return;
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) => SafeArea(
        child: SizedBox(
          height: MediaQuery.of(sheetContext).size.height * 0.65,
          child: FutureBuilder<List<Map<String, dynamic>>>(
            future: () async {
              final client = Supabase.instance.client;
              final relationRows = showFollowers
                  ? await client.from('user_follows').select('follower_id').eq('following_id', user.id)
                  : await client.from('user_follows').select('following_id').eq('follower_id', user.id);
              final ids = relationRows.map((r) => (showFollowers ? r['follower_id'] : r['following_id']).toString()).toList();
              if (ids.isEmpty) return <Map<String, dynamic>>[];
              final profiles = await client.from('profiles')
                  .select('id,full_name,avatar_url').inFilter('id', ids).order('full_name');
              return List<Map<String, dynamic>>.from(profiles);
            }(),
            builder: (context, snapshot) {
              final title = showFollowers ? 'دنبال‌کنندگان' : 'دنبال‌شوندگان';
              if (snapshot.hasError) return const Center(child: Text('بارگذاری فهرست انجام نشد.'));
              if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
              final people = snapshot.data!;
              return Column(children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                ),
                Expanded(child: people.isEmpty
                  ? const Center(child: Text('این فهرست هنوز خالی است.'))
                  : ListView.separated(
                      itemCount: people.length,
                      separatorBuilder: (_, __) => const Divider(height: 1),
                      itemBuilder: (context, index) {
                        final person = people[index];
                        final avatar = person['avatar_url'] as String?;
                        return ListTile(
                          leading: CircleAvatar(
                            backgroundImage: avatar != null && avatar.isNotEmpty ? NetworkImage(avatar) : null,
                            child: avatar == null || avatar.isEmpty ? const Icon(Icons.person) : null,
                          ),
                          title: Text((person['full_name'] ?? 'کاربر').toString()),
                        );
                      },
                    )),
              ]);
            },
          ),
        ),
      ),
    );
  }

  Future<void> _saveProfile({String? name, String? avatar}) async {
    final user = Supabase.instance.client.auth.currentUser;
    if (user == null) return;
    setState(() { saving = true; error = null; });
    try {
      final newName = name ?? fullName ?? 'کاربر';
      final newAvatar = avatar ?? avatarUrl;
      await Supabase.instance.client.from('profiles').upsert({
        'id': user.id,
        'email': user.email,
        'full_name': newName,
        'avatar_url': newAvatar,
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      });
      if (mounted) setState(() { fullName = newName; avatarUrl = newAvatar; });
    } catch (e) {
      debugPrint('Profile update failed: $e');
      if (mounted) setState(() => error = 'ذخیره انجام نشد. دوباره تلاش کن.');
    } finally {
      if (mounted) setState(() => saving = false);
    }
  }

  Future<void> _editName() async {
    final controller = TextEditingController(text: fullName ?? '');
    final value = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('ویرایش نام'),
        content: TextField(
          controller: controller,
          autofocus: true,
          maxLength: 40,
          decoration: const InputDecoration(labelText: 'نام نمایشی'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context),
              child: const Text('انصراف')),
          FilledButton(onPressed: () => Navigator.pop(context, controller.text.trim()),
              child: const Text('ذخیره')),
        ],
      ),
    );
    controller.dispose();
    if (value == null || value.trim().isEmpty) return;
    await _saveProfile(name: value.trim());
  }

  Future<void> _changeAvatar() async {
    if (saving) return;
    try {
      final picked = await ImagePicker().pickImage(
        source: ImageSource.gallery, imageQuality: 85, maxWidth: 1200);
      if (picked == null) return;
      setState(() { saving = true; error = null; });
      final user = Supabase.instance.client.auth.currentUser;
      if (user == null) return;
      final bytes = await picked.readAsBytes();
      if (bytes.length > 8 * 1024 * 1024) {
        throw Exception('حجم عکس باید کمتر از ۸ مگابایت باشد.');
      }
      final ext = picked.name.split('.').last.toLowerCase();
      final safeExt = ['jpg', 'jpeg', 'png', 'webp'].contains(ext) ? ext : 'jpg';
      final path = '${user.id}/avatar_${DateTime.now().microsecondsSinceEpoch}.$safeExt';
      await Supabase.instance.client.storage.from('posts').uploadBinary(
        path, bytes,
        fileOptions: FileOptions(
          contentType: picked.mimeType ?? 'image/jpeg', upsert: false));
      final url = Supabase.instance.client.storage.from('posts').getPublicUrl(path);
      await Supabase.instance.client.from('profiles').upsert({
        'id': user.id,
        'email': user.email,
        'full_name': fullName ?? user.email?.split('@').first ?? 'کاربر',
        'avatar_url': url,
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      });
      if (mounted) setState(() { avatarUrl = url; saving = false; });
    } catch (e) {
      debugPrint('Avatar update failed: $e');
      if (mounted) setState(() {
        saving = false;
        error = e.toString().contains('۸ مگابایت')
            ? 'حجم عکس باید کمتر از ۸ مگابایت باشد.'
            : 'تغییر عکس انجام نشد. دوباره تلاش کن.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final name = fullName ?? 'کاربر';
    final isAdmin = (Supabase.instance.client.auth.currentUser?.appMetadata['role'] ?? '') == 'admin';
    return loading
        ? const Center(child: CircularProgressIndicator())
        : SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.fromLTRB(20, 26, 20, 22),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF142D4E), Color(0xFF087E8B)],
                      begin: Alignment.topRight,
                      end: Alignment.bottomLeft,
                    ),
                    borderRadius: BorderRadius.circular(26),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF142D4E).withOpacity(.16),
                        blurRadius: 18,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          'حساب کاربری من',
                          style: TextStyle(color: Colors.white.withOpacity(.82), fontSize: 13),
                        ),
                      ),
                      const SizedBox(height: 18),
                      Stack(
                        alignment: Alignment.bottomRight,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white.withOpacity(.8), width: 2),
                            ),
                            child: CircleAvatar(
                              key: ValueKey(avatarUrl),
                              radius: 48,
                              backgroundColor: const Color(0xFFEAF3FC),
                              backgroundImage: avatarUrl != null && avatarUrl!.isNotEmpty
                                  ? NetworkImage(avatarUrl!) : null,
                              child: avatarUrl == null || avatarUrl!.isEmpty
                                  ? const Icon(Icons.person, size: 48, color: Color(0xFF1769AA))
                                  : null,
                            ),
                          ),
                          Material(
                            color: const Color(0xFFFFA45B),
                            shape: const CircleBorder(),
                            child: IconButton(
                              tooltip: 'تغییر عکس پروفایل',
                              onPressed: saving ? null : _changeAvatar,
                              icon: const Icon(Icons.camera_alt, color: Colors.white, size: 19),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 13),
                      Text(name, style: const TextStyle(
                        color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 5),
                      Text(email ?? '', style: TextStyle(
                        color: Colors.white.withOpacity(.78), fontSize: 12)),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(child: _profileMetric(
                            followersCount.toString(), 'دنبال‌کننده', Icons.people_alt_outlined,
                            () => _showFollowList(showFollowers: true))),
                          const SizedBox(width: 10),
                          Expanded(child: _profileMetric(
                            followingCount.toString(), 'دنبال‌شونده', Icons.person_add_alt_1,
                            () => _showFollowList(showFollowers: false))),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                const Padding(
                  padding: EdgeInsets.only(right: 4, bottom: 10),
                  child: Text('مدیریت حساب', style: TextStyle(
                    fontSize: 17, fontWeight: FontWeight.bold, color: Color(0xFF18324F))),
                ),
                _profileAction(
                  icon: Icons.edit_outlined,
                  title: 'ویرایش نام نمایشی',
                  subtitle: 'نامی که دیگران در چه خبر می‌بینند',
                  onTap: saving ? null : _editName,
                ),
                _profileAction(
                  icon: Icons.photo_camera_back_outlined,
                  title: 'تغییر عکس پروفایل',
                  subtitle: 'انتخاب تصویر تازه از گالری',
                  onTap: saving ? null : _changeAvatar,
                ),
                _profileAction(
                  icon: Icons.settings_rounded,
                  title: 'تنظیمات برنامه',
                  subtitle: 'اعلان‌ها، ظاهر و اطلاعات برنامه',
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const AppSettingsPage()),
                  ),
                ),
                if (isAdmin) ...[
                  const SizedBox(height: 8),
                  _profileAction(
                    icon: Icons.admin_panel_settings_outlined,
                    title: 'پنل مدیریت',
                    subtitle: 'مدیریت و بررسی کاربران برنامه',
                    accent: const Color(0xFF087E8B),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const AdminPanelPage()),
                    ),
                  ),
                ],
                if (saving) ...[
                  const SizedBox(height: 18),
                  const Center(child: CircularProgressIndicator()),
                ],
                if (error != null) ...[
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(.07),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(error!, textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.red)),
                  ),
                ],
              ],
            ),
          );
  }

  Widget _profileMetric(String count, String label, IconData icon, VoidCallback onTap) {
    return Material(
      color: Colors.white.withOpacity(.13),
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          child: Column(
            children: [
              Icon(icon, color: Colors.white, size: 20),
              const SizedBox(height: 5),
              Text(count, style: const TextStyle(
                color: Colors.white, fontSize: 19, fontWeight: FontWeight.bold)),
              Text(label, style: TextStyle(color: Colors.white.withOpacity(.8), fontSize: 11)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _profileAction({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback? onTap,
    Color accent = const Color(0xFF087E8B),
  }) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 10),
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(17),
        side: const BorderSide(color: Color(0xFFE6EDF1)),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
        leading: Container(
          width: 43,
          height: 43,
          decoration: BoxDecoration(
            color: accent.withOpacity(.10),
            borderRadius: BorderRadius.circular(13),
          ),
          child: Icon(icon, color: accent),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
        subtitle: Text(subtitle, style: const TextStyle(fontSize: 11)),
        trailing: const Icon(Icons.chevron_left, color: Color(0xFF8293A1)),
        onTap: onTap,
      ),
    );
  }
}

class StoriesStrip extends StatefulWidget {
 const StoriesStrip({super.key});
 @override State<StoriesStrip> createState()=>_StoriesStripState();
}
class _StoriesStripState extends State<StoriesStrip> {
 List<Map<String,dynamic>> stories=[];
 Map<String,Map<String,dynamic>> people={};
 bool loading=true;
 bool uploading=false;
 @override void initState(){super.initState();_load();}
 Future<void> _load() async {
  try {
   final c=Supabase.instance.client;
   final rows=await c.from('stories').select('id,user_id,media_path,media_type,caption,created_at,expires_at').gt('expires_at',DateTime.now().toUtc().toIso8601String()).order('created_at');
   final data=List<Map<String,dynamic>>.from(rows);
   final ids=data.map((r)=>r['user_id'].toString()).toSet().toList();
   final profiles=<String,Map<String,dynamic>>{};
   if(ids.isNotEmpty){final ps=await c.from('profiles').select('id,full_name,avatar_url').inFilter('id',ids);for(final p in ps){profiles[p['id'].toString()]=Map<String,dynamic>.from(p);}}
   if(mounted)setState(()=>{stories=data,people=profiles,loading=false});
  }catch(e){debugPrint('Load stories failed: $e');if(mounted)setState(()=>loading=false);}
 }
 Future<void> _addStory({required bool video}) async {
  if(uploading)return;
  try {
   final picker=ImagePicker();
   final file=video?await picker.pickVideo(source:ImageSource.gallery,maxDuration:const Duration(seconds:60)):await picker.pickImage(source:ImageSource.gallery,imageQuality:85,maxWidth:1600);
   if(file==null)return;
   final bytes=await file.readAsBytes();
   if(bytes.length>50*1024*1024){if(mounted)ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('حجم فایل باید کمتر از ۵۰ مگابایت باشد.')));return;}
   final user=Supabase.instance.client.auth.currentUser;if(user==null)return;
   setState(()=>uploading=true);
   final ext=file.name.contains('.')?file.name.split('.').last.toLowerCase():(video?'mp4':'jpg');
   final path='${user.id}/${DateTime.now().microsecondsSinceEpoch}.$ext';
   await Supabase.instance.client.storage.from('stories').uploadBinary(path,bytes,fileOptions:FileOptions(contentType:file.mimeType??(video?'video/mp4':'image/jpeg')));
   await Supabase.instance.client.from('stories').insert({'user_id':user.id,'media_path':path,'media_type':video?'video':'image','expires_at':DateTime.now().toUtc().add(const Duration(hours:24)).toIso8601String()});
   await _load();
   if(mounted)ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('داستان تا ۲۴ ساعت منتشر شد.')));
  }catch(e){debugPrint('Add story failed: $e');if(mounted)ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('انتشار داستان انجام نشد. دوباره تلاش کن.')));}
  finally{if(mounted)setState(()=>uploading=false);}
 }
 Future<void> _openStories(String userId) async {
  final list=stories.where((r)=>r['user_id'].toString()==userId).toList();
  final ready=<Map<String,dynamic>>[];
  for(final row in list){try{final url=await Supabase.instance.client.storage.from('stories').createSignedUrl(row['media_path'].toString(),3600);ready.add({...row,'media_url':url});}catch(e){debugPrint('Story URL failed: $e');}}
  if(!mounted||ready.isEmpty)return;
  await Navigator.of(context).push(MaterialPageRoute(builder:(_)=>StoryViewerPage(stories:ready,userName:(people[userId]?['full_name']??'کاربر').toString())));
 }
 @override Widget build(BuildContext context){
  final me=Supabase.instance.client.auth.currentUser?.id;
  final groups=<String>[];for(final row in stories){final id=row['user_id'].toString();if(!groups.contains(id))groups.add(id);}
  return SizedBox(height:112,child:loading
   ?const Center(child:SizedBox(width:22,height:22,child:CircularProgressIndicator(strokeWidth:2)))
   :ListView(scrollDirection:Axis.horizontal,padding:const EdgeInsets.symmetric(horizontal:2),children:[
    GestureDetector(
     onTap:uploading?null:()=>showModalBottomSheet(context:context,backgroundColor:Colors.transparent,builder:(ctx)=>Container(
      decoration:const BoxDecoration(color:Colors.white,borderRadius:BorderRadius.vertical(top:Radius.circular(24))),
      child:SafeArea(child:Wrap(children:[
       const Padding(padding:EdgeInsets.fromLTRB(18,18,18,6),child:Text('داستان تازه بساز',style:TextStyle(fontSize:17,fontWeight:FontWeight.w900,color:Color(0xFF173B5E)))),
       ListTile(leading:const Icon(Icons.photo_outlined,color:Color(0xFF087F78)),title:const Text('انتخاب عکس'),onTap:(){Navigator.pop(ctx);_addStory(video:false);}),
       ListTile(leading:const Icon(Icons.video_library_outlined,color:Color(0xFF087F78)),title:const Text('انتخاب ویدئو'),subtitle:const Text('حداکثر ۶۰ ثانیه'),onTap:(){Navigator.pop(ctx);_addStory(video:true);}),
      ])))),
     child:SizedBox(width:78,child:Column(children:[
      Container(padding:const EdgeInsets.all(3),decoration:BoxDecoration(shape:BoxShape.circle,border:Border.all(color:const Color(0xFFFFA45B),width:2)),
       child:CircleAvatar(radius:27,backgroundColor:const Color(0xFFE5F3F1),child:uploading?const CircularProgressIndicator():const Icon(Icons.add_rounded,size:30,color:Color(0xFF087F78)))),
      const SizedBox(height:6),const Text('داستان شما',style:TextStyle(fontSize:11,fontWeight:FontWeight.w700)),
     ]))),
    ...groups.map((id){
     final profile=people[id]??{};final avatar=profile['avatar_url'] as String?;final name=(profile['full_name']??'کاربر').toString();
     return GestureDetector(onTap:()=>_openStories(id),child:SizedBox(width:78,child:Column(children:[
      Container(padding:const EdgeInsets.all(3),decoration:BoxDecoration(shape:BoxShape.circle,gradient:const LinearGradient(colors:[Color(0xFFFFA45B),Color(0xFF168C91),Color(0xFF173B5E)])),
       child:CircleAvatar(radius:27,backgroundColor:Colors.white,backgroundImage:avatar!=null&&avatar.isNotEmpty?NetworkImage(avatar):null,child:avatar==null||avatar.isEmpty?const Icon(Icons.person_rounded,color:Color(0xFF173B5E)):null)),
      const SizedBox(height:6),Text(id==me?'داستان شما':name,maxLines:1,overflow:TextOverflow.ellipsis,style:const TextStyle(fontSize:11,fontWeight:FontWeight.w600)),
     ])));
    }),
   ]));
 }
}

class StoryViewerPage extends StatefulWidget {
 final List<Map<String,dynamic>> stories;final String userName;
 const StoryViewerPage({super.key,required this.stories,required this.userName});
 @override State<StoryViewerPage> createState()=>_StoryViewerPageState();
}
class _StoryViewerPageState extends State<StoryViewerPage> {
 int index=0;
 VideoPlayerController? video;
 Timer? timer;
 @override void initState(){super.initState();_showCurrent();}
 void _showCurrent(){
  timer?.cancel();
  video?.removeListener(_videoListener);
  video?.dispose();video=null;
  final item=widget.stories[index];
  if(item['media_type']=='video'){
   final c=VideoPlayerController.networkUrl(Uri.parse(item['media_url'].toString()));
   video=c;
   c.addListener(_videoListener);
   c.initialize().then((_){if(mounted){setState((){});c.play();}}).catchError((e){debugPrint('Story video failed: $e');});
  }else{
   timer=Timer(const Duration(seconds:5),_next);
  }
  if(mounted)setState((){});
 }
 void _videoListener(){
  final c=video;
  if(c!=null&&c.value.isInitialized&&c.value.duration>Duration.zero&&c.value.position>=c.value.duration){
   _next();
  }
 }
 Future<void> _next() async {
  if(index+1>=widget.stories.length){if(mounted)Navigator.pop(context);return;}
  setState(()=>index++);
  _showCurrent();
 }
 Future<void> _previous() async {
  if(index==0)return;
  setState(()=>index--);
  _showCurrent();
 }
 @override void dispose(){timer?.cancel();video?.removeListener(_videoListener);video?.dispose();super.dispose();}
 @override Widget build(BuildContext context){
  final item=widget.stories[index];
  final current=video;
  return Scaffold(
   backgroundColor:Colors.black,
   appBar:AppBar(backgroundColor:Colors.black,foregroundColor:Colors.white,title:Text(widget.userName)),
   body:Stack(children:[
    Positioned.fill(child:Center(child:item['media_type']=='video'
     ?(current!=null&&current.value.isInitialized
       ?AspectRatio(aspectRatio:current.value.aspectRatio,child:VideoPlayer(current))
       :const CircularProgressIndicator())
     :Image.network(item['media_url'].toString(),fit:BoxFit.contain,errorBuilder:(_,__,___)=>const Text('نمایش داستان ممکن نیست.',style:TextStyle(color:Colors.white))))),
    Positioned.fill(child:Row(children:[
     Expanded(child:GestureDetector(behavior:HitTestBehavior.opaque,onTap:_previous)),
     Expanded(child:GestureDetector(behavior:HitTestBehavior.opaque,onTap:_next)),
    ])),
    Positioned(top:12,left:12,right:12,child:Row(children:List.generate(widget.stories.length,(i)=>Expanded(child:Container(height:3,margin:const EdgeInsets.symmetric(horizontal:2),decoration:BoxDecoration(color:i<=index?Colors.white:Colors.white38,borderRadius:BorderRadius.circular(4))))))),
   ]),
  );
 }
}

class FeedPage extends StatefulWidget {
 const FeedPage({super.key});
 @override State<FeedPage> createState()=>_FeedPageState();
}
class _FeedPageState extends State<FeedPage>{
 bool loading=true; List<Map<String,dynamic>> posts=[]; String? error;
 Set<String> savedPostIds={};
 final _postSearchController = TextEditingController();
 @override void dispose(){_postSearchController.dispose();super.dispose();}
 @override void initState(){super.initState();_load();}
 Future<void> _load() async {
  try {
   final client=Supabase.instance.client;
   final me=client.auth.currentUser;
   final blockRows=me==null?[]:await client.from('user_blocks')
       .select('blocker_id,blocked_id')
       .or('blocker_id.eq.${me.id},blocked_id.eq.${me.id}');
   final hiddenUsers=<String>{};
   if(me!=null){
    for(final b in blockRows){
     final other=b['blocker_id'].toString()==me.id?b['blocked_id'].toString():b['blocker_id'].toString();
     hiddenUsers.add(other);
    }
   }
   final adminBlockRows=await client.rpc('get_admin_blocked_user_ids');
   final adminBlocked=adminBlockRows.map<String>((r)=>r.toString()).toSet();
   final rows=await client.from('posts').select().order('created_at',ascending:false);
   final visibleRows=List<Map<String,dynamic>>.from(rows)
       .where((p)=>!hiddenUsers.contains(p['user_id'].toString()) &&
                    !adminBlocked.contains(p['user_id'].toString())).toList();
   final savedRows=me==null?[]:await client.from('saved_posts').select('post_id').eq('user_id',me.id);
   if(mounted)setState(() {
    posts=visibleRows;
    savedPostIds=savedRows.map<String>((r)=>r['post_id'].toString()).toSet();
    loading=false; error=null;
   });
  }catch(e){if(mounted)setState(() { loading=false; error='دریافت پست‌ها انجام نشد. اینترنت را بررسی کن.'; });}
 }
 List<Map<String,dynamic>> _filteredPosts(){
  final query=_postSearchController.text.trim().toLowerCase();
  if(query.isEmpty)return posts;
  final normalized=query.startsWith('#')?query.substring(1):query;
  return posts.where((post){
   final content=(post['content']??'').toString().toLowerCase();
   final author=(post['author_name']??'').toString().toLowerCase();
   final tags=RegExp(r'#([\\p{L}\\p{N}_]+)',unicode:true)
    .allMatches(content).map((m)=>m.group(1)!.toLowerCase()).toSet();
   return content.contains(query)||author.contains(query)||tags.contains(normalized);
  }).toList();
 }
 Future<void> _toggleSave(Map<String,dynamic> post) async {
  final client=Supabase.instance.client; final me=client.auth.currentUser;
  if(me==null)return;
  final id=post['id'].toString(); final wasSaved=savedPostIds.contains(id);
  setState((){if(wasSaved){savedPostIds.remove(id);}else{savedPostIds.add(id);}});
  try{
   if(wasSaved){await client.from('saved_posts').delete().eq('user_id',me.id).eq('post_id',id);}
   else{await client.from('saved_posts').insert({'user_id':me.id,'post_id':id});}
   if(mounted)ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text(wasSaved?'پست از ذخیره‌ها حذف شد.':'پست ذخیره شد.')));
  }catch(e){
   if(mounted)setState((){if(wasSaved){savedPostIds.add(id);}else{savedPostIds.remove(id);}});
   if(mounted)ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('ذخیره پست انجام نشد. دوباره تلاش کن.')));
  }
 }
 Future<void> _sharePost(Map<String,dynamic> post) async {
  final author=(post['author_name']??'کاربر').toString();
  final content=(post['content']??'').toString().trim();
  final media=(post['video_url']??post['image_url']??'').toString();
  final postText=StringBuffer('پست از چه خبر؟\nنویسنده: $author');
  if(content.isNotEmpty) postText.write('\n$content');
  if(media.isNotEmpty) postText.write('\n$media');
  try {
   await Share.share(postText.toString(), subject:'اشتراک‌گذاری پست');
  } catch(e) {
   debugPrint('Share post failed: $e');
   if(mounted) ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(content:Text('اشتراک‌گذاری انجام نشد. دوباره تلاش کن.')));
  }
 }
 Future<void> _editPost(Map<String,dynamic> post) async {
  final controller=TextEditingController(text:(post['content']??'').toString());
  final updated=await showDialog<String>(context:context,builder:(ctx)=>AlertDialog(
   title:const Text('ویرایش پست'),
   content:TextField(controller:controller,minLines:3,maxLines:7,maxLength:5000,decoration:const InputDecoration(hintText:'متن پست را ویرایش کن')),
   actions:[TextButton(onPressed:()=>Navigator.pop(ctx),child:const Text('انصراف')),
    FilledButton(onPressed:()=>Navigator.pop(ctx,controller.text.trim()),child:const Text('ذخیره'))],
  ));
  controller.dispose();
  if(updated==null)return;
  try{
   await Supabase.instance.client.from('posts').update({'content':updated}).eq('id',post['id']).eq('user_id',Supabase.instance.client.auth.currentUser!.id);
   if(mounted){setState(()=>post['content']=updated);ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('پست ویرایش شد.')));}
  }catch(e){debugPrint('Edit post failed: $e');if(mounted)ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('ویرایش پست انجام نشد.')));}
 }
 Future<void> _deletePost(Map<String,dynamic> post) async {
  final confirmed=await showDialog<bool>(context:context,builder:(ctx)=>AlertDialog(
   title:const Text('حذف پست'),
   content:const Text('از حذف این پست مطمئنی؟ این کار برگشت‌پذیر نیست.'),
   actions:[TextButton(onPressed:()=>Navigator.pop(ctx,false),child:const Text('انصراف')),
    FilledButton(onPressed:()=>Navigator.pop(ctx,true),child:const Text('حذف'))],
  ));
  if(confirmed!=true)return;
  try{
   await Supabase.instance.client.from('posts').delete().eq('id',post['id']).eq('user_id',Supabase.instance.client.auth.currentUser!.id);
   if(mounted){setState(()=>posts.removeWhere((p)=>p['id']==post['id']));ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('پست حذف شد.')));}
  }catch(e){debugPrint('Delete post failed: $e');if(mounted)ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('حذف پست انجام نشد.')));}
 }
 Future<void> _like(Map<String,dynamic> post) async {
  final c=Supabase.instance.client;final user=c.auth.currentUser;if(user==null)return;
  try{final row=await c.from('post_likes').select('id').eq('post_id',post['id']).eq('user_id',user.id).maybeSingle();
   if(row==null){await c.from('post_likes').insert({'post_id':post['id'],'user_id':user.id});}
   else{await c.from('post_likes').delete().eq('id',row['id']);}
   _load();
  }catch(e){if(mounted)ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('ثبت پسند انجام نشد.')));}
 }
 Future<void> _comments(Map<String,dynamic> post) async {
  final c=Supabase.instance.client;final ctl=TextEditingController();
  await showModalBottomSheet(context:context,isScrollControlled:true,backgroundColor:Colors.transparent,
   builder:(ctx)=>Container(
    height:MediaQuery.of(ctx).size.height*.78,
    decoration:const BoxDecoration(color:Color(0xFFF7FAFB),borderRadius:BorderRadius.vertical(top:Radius.circular(28))),
    child:Padding(
     padding:EdgeInsets.fromLTRB(18,12,18,MediaQuery.of(ctx).viewInsets.bottom+14),
     child:Column(children:[
      Container(width:42,height:4,decoration:BoxDecoration(color:const Color(0xFFD4DFE3),borderRadius:BorderRadius.circular(8))),
      const SizedBox(height:16),
      Row(children:[
       const Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        Text('گفت‌وگو زیر این پست',style:TextStyle(fontSize:19,fontWeight:FontWeight.w900,color:Color(0xFF173B5E))),
        SizedBox(height:3),Text('نظرها و دیدگاه‌های کاربران',style:TextStyle(fontSize:12,color:Color(0xFF71818A))),
       ])),
       IconButton(onPressed:()=>Navigator.pop(ctx),icon:const Icon(Icons.close_rounded)),
      ]),
      const SizedBox(height:10),
      Expanded(child:FutureBuilder<List<Map<String,dynamic>>>(
       future:c.from('post_comments').select().eq('post_id',post['id']).order('created_at'),
       builder:(ctx,s){
        if(s.hasError)return const Center(child:Text('بارگذاری نظرها انجام نشد.'));
        if(!s.hasData)return const Center(child:CircularProgressIndicator());
        final comments=s.data!;
        if(comments.isEmpty)return const Center(child:Column(mainAxisSize:MainAxisSize.min,children:[
         Icon(Icons.chat_bubble_outline_rounded,size:42,color:Color(0xFF168C91)),
         SizedBox(height:10),Text('هنوز نظری نوشته نشده',style:TextStyle(fontWeight:FontWeight.bold,fontSize:15)),
         Text('اولین دیدگاه را تو بنویس.',style:TextStyle(color:Colors.black54,fontSize:12)),
        ]));
        return ListView.separated(itemCount:comments.length,separatorBuilder:(_,__)=>const SizedBox(height:9),
         itemBuilder:(ctx,i){final v=comments[i];return Container(
          padding:const EdgeInsets.all(13),
          decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(16),border:Border.all(color:const Color(0xFFE4ECEF))),
          child:Row(crossAxisAlignment:CrossAxisAlignment.start,children:[
           const CircleAvatar(radius:17,backgroundColor:Color(0xFFE4F3F2),child:Icon(Icons.person_rounded,size:19,color:Color(0xFF087F78))),
           const SizedBox(width:10),
           Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
            Text(v['author_name']??'کاربر',style:const TextStyle(fontWeight:FontWeight.w800,color:Color(0xFF173B5E))),
            const SizedBox(height:4),Text(v['content']??'',style:const TextStyle(height:1.5,color:Color(0xFF344955))),
           ])),
          ]),
         );});
       })),
      const SizedBox(height:12),
      Row(children:[
       Expanded(child:TextField(controller:ctl,minLines:1,maxLines:4,textDirection:TextDirection.rtl,
        decoration:InputDecoration(hintText:'دیدگاهت را بنویس...',filled:true,fillColor:Colors.white,
         border:OutlineInputBorder(borderRadius:BorderRadius.circular(16),borderSide:const BorderSide(color:Color(0xFFDCE7EA))),
         contentPadding:const EdgeInsets.symmetric(horizontal:14,vertical:12)))),
       const SizedBox(width:8),
       Container decoration:BoxDecoration(color:const Color(0xFF168C91),borderRadius:BorderRadius.circular(14)),
       IconButton(color:Colors.white,icon:const Icon(Icons.send_rounded),onPressed:()async{
        final user=c.auth.currentUser;final value=ctl.text.trim();if(user==null||value.isEmpty)return;
        try{
         final p=await c.from('profiles').select('full_name').eq('id',user.id).maybeSingle();
         await c.from('post_comments').insert({'post_id':post['id'],'user_id':user.id,'author_name':p?['full_name']??'کاربر','content':value});
         ctl.clear();if(ctx.mounted){Navigator.pop(ctx);if(mounted)_comments(post);}
        }catch(e){if(ctx.mounted)ScaffoldMessenger.of(ctx).showSnackBar(const SnackBar(content:Text('ارسال نظر انجام نشد.')));}
       }),
      ]),
     ]),
    ),
   ));
  ctl.dispose();
 }
 @override Widget build(BuildContext context)=>RefreshIndicator(
  onRefresh:_load,
  color: const Color(0xFF087F78),
  child: ListView(
   padding: const EdgeInsets.fromLTRB(14, 12, 14, 24),
   children:[
    Container(
     padding: const EdgeInsets.fromLTRB(18,18,18,16),
     decoration: BoxDecoration(
      gradient: const LinearGradient(
       begin: Alignment.topRight,
       end: Alignment.bottomLeft,
       colors:[Color(0xFF173B5E),Color(0xFF087F78)],
      ),
      borderRadius: BorderRadius.circular(24),
      boxShadow:[BoxShadow(color:const Color(0xFF173B5E).withValues(alpha:0.14),blurRadius:18,offset:const Offset(0,8))],
     ),
     child: Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
      Row(children:[
       const Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        Text('دنیای چه خبر؟',style:TextStyle(color:Colors.white,fontSize:21,fontWeight:FontWeight.w900)),
        SizedBox(height:5),
        Text('تازه‌ترین اتفاق‌ها و پست‌های دوستانت',style:TextStyle(color:Color(0xFFDCEFED),fontSize:12)),
       ])),
       Container(width:46,height:46,decoration:BoxDecoration(color:Colors.white.withValues(alpha:0.16),borderRadius:BorderRadius.circular(16)),
        child:const Icon(Icons.dynamic_feed_rounded,color:Colors.white,size:26)),
      ]),
      const SizedBox(height:16),
      Row(children:[
       _feedQuickAction(Icons.add_circle_outline,'پست جدید',()=>Navigator.of(context).push(MaterialPageRoute(builder:(_)=>const CreatePostPage()))),
       const SizedBox(width:9),
       _feedQuickAction(Icons.bookmark_border,'ذخیره‌ها',()=>Navigator.of(context).push(MaterialPageRoute(builder:(_)=>const SavedPostsPage()))),
      ]),
     ]),
    ),
    const SizedBox(height:20),
    Row(children:[
     const Expanded(child:Text('داستان‌ها',style:TextStyle(fontSize:17,fontWeight:FontWeight.w900,color:Color(0xFF173B5E)))),
     TextButton(onPressed:()=>Navigator.of(context).push(MaterialPageRoute(builder:(_)=>const CreatePostPage())),
      child:const Text('افزودن داستان')),
    ]),
    const SizedBox(height:4),
    const StoriesStrip(),
    const SizedBox(height:16),
    TextField(
     controller:_postSearchController,
     onChanged:(_)=>setState((){}),
     decoration:InputDecoration(
      hintText:'جست‌وجوی پست یا هشتگ...',
      prefixIcon:const Icon(Icons.search_rounded),
      suffixIcon:IconButton(
       tooltip:'پاک کردن جست‌وجو',
       onPressed:(){_postSearchController.clear();setState((){});},
       icon:const Icon(Icons.close_rounded),
      ),
     ),
    ),
    const SizedBox(height:16),
    if(loading)const Padding(padding:EdgeInsets.all(28),child:Center(child:CircularProgressIndicator())),
    if(error!=null)Container(
     padding:const EdgeInsets.all(16),
     decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(18)),
     child:Text(error!,style:const TextStyle(color:Color(0xFFB3261E))),
    ),
    if(!loading&&posts.isEmpty)Container(
     padding:const EdgeInsets.all(24),
     decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(20)),
     child:const Column(children:[
      Icon(Icons.forum_outlined,size:42,color:Color(0xFF13A89E)),
      SizedBox(height:10),
      Text('هنوز پستی منتشر نشده',style:TextStyle(fontWeight:FontWeight.bold,fontSize:16)),
      SizedBox(height:5),
      Text('اولین پست را منتشر کن و گفتگو را شروع کن.',textAlign:TextAlign.center),
     ]),
    ),
    if(!loading&&posts.isNotEmpty&&_filteredPosts().isEmpty)
     const Padding(padding:EdgeInsets.all(22),child:Text('پستی با این عبارت یا هشتگ پیدا نشد.',textAlign:TextAlign.center)),
    ..._filteredPosts().map((post)=>FutureBuilder<List<Map<String,dynamic>>>(
     future:Supabase.instance.client.from('post_likes').select('id,user_id').eq('post_id',post['id']).then((r)=>List<Map<String,dynamic>>.from(r)),
     builder:(ctx,s){
      final likes=s.data??[];
      final liked=likes.any((v)=>v['user_id']==Supabase.instance.client.auth.currentUser?.id);
      return Card(
       clipBehavior:Clip.antiAlias,
       elevation:0,
       margin:const EdgeInsets.only(bottom:16),
       color:Colors.white,
       shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(22),side:const BorderSide(color:Color(0xFFE5ECEF))),
       child:Column(crossAxisAlignment:CrossAxisAlignment.stretch,children:[
        Padding(
         padding:const EdgeInsets.fromLTRB(14,12,14,10),
         child:Row(children:[
          Container(padding:const EdgeInsets.all(2),decoration:const BoxDecoration(
           shape:BoxShape.circle,
           gradient:LinearGradient(colors:[Color(0xFF13A89E),Color(0xFF173B5E)])),
           child:CircleAvatar(radius:20,backgroundColor:Colors.white,child:const Icon(Icons.person_rounded,color:Color(0xFF173B5E))),
          ),
          const SizedBox(width:10),
          Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
           Text(post['author_name']??'کاربر',style:const TextStyle(fontWeight:FontWeight.w800,color:Color(0xFF173B5E))),
           const SizedBox(height:2),
           Text(post['created_at']?.toString().substring(0,16).replaceFirst('T',' ')??'',
            style:const TextStyle(fontSize:10,color:Color(0xFF81909A))),
          ])),
          if(post['user_id']==Supabase.instance.client.auth.currentUser?.id)
           PopupMenuButton<String>(
            tooltip:'مدیریت پست',
            onSelected:(v){if(v=='edit')_editPost(post);if(v=='delete')_deletePost(post);},
            itemBuilder:(_)=>const [
             PopupMenuItem(value:'edit',child:ListTile(dense:true,leading:Icon(Icons.edit_outlined),title:Text('ویرایش پست'))),
             PopupMenuItem(value:'delete',child:ListTile(dense:true,leading:Icon(Icons.delete_outline,color:Colors.red),title:Text('حذف پست'))),
            ],
           ),
         ]),
        ),
        if(post['image_url']!=null)Image.network(post['image_url'],fit:BoxFit.cover,errorBuilder:(c,e,s)=>const SizedBox(height:120,child:Center(child:Text('تصویر بارگذاری نشد')))),
        if(post['video_url']!=null)PostVideoPlayer(url:post['video_url']),
        if((post['content']??'').toString().isNotEmpty)
         Padding(padding:const EdgeInsets.fromLTRB(16,14,16,8),child:Text(post['content'],style:const TextStyle(height:1.65,color:Color(0xFF344955)))),
        Padding(
         padding:const EdgeInsets.fromLTRB(8,2,8,6),
         child:Row(children:[
          IconButton(onPressed:()=>_like(post),icon:Icon(liked?Icons.favorite_rounded:Icons.favorite_border_rounded,color:liked?Colors.red:const Color(0xFF536875))),
          Text('${likes.length}',style:const TextStyle(fontWeight:FontWeight.w700,fontSize:12)),
          IconButton(onPressed:()=>_comments(post),icon:const Icon(Icons.mode_comment_outlined,color:Color(0xFF536875))),
          const Spacer(),
          IconButton(tooltip:savedPostIds.contains(post['id'].toString())?'حذف از ذخیره‌ها':'ذخیره پست',
           onPressed:()=>_toggleSave(post),
           icon:Icon(savedPostIds.contains(post['id'].toString())?Icons.bookmark_rounded:Icons.bookmark_border_rounded,color:const Color(0xFF087F78))),
          IconButton(tooltip:'اشتراک‌گذاری پست',onPressed:()=>_sharePost(post),icon:const Icon(Icons.share_outlined,color:Color(0xFF536875))),
          const SizedBox(width:6),
         ]),
        ),
       ]),
      );
     },
    )),
   ],
  ),
 );
 Widget _feedQuickAction(IconData icon,String label,VoidCallback onTap)=>Expanded(
  child:InkWell(
   onTap:onTap,
   borderRadius:BorderRadius.circular(14),
   child:Container(
    padding:const EdgeInsets.symmetric(horizontal:10,vertical:11),
    decoration:BoxDecoration(color:Colors.white.withValues(alpha:0.14),borderRadius:BorderRadius.circular(14),border:Border.all(color:Colors.white.withValues(alpha:0.2))),
    child:Row(mainAxisAlignment:MainAxisAlignment.center,children:[
     Icon(icon,color:Colors.white,size:18),const SizedBox(width:7),
     Text(label,style:const TextStyle(color:Colors.white,fontWeight:FontWeight.w700,fontSize:12)),
    ]),
   ),
  ),
 );

}

class SavedPostsPage extends StatefulWidget {
 const SavedPostsPage({super.key});
 @override State<SavedPostsPage> createState()=>_SavedPostsPageState();
}
class _SavedPostsPageState extends State<SavedPostsPage> {
 bool loading=true; String? error; List<Map<String,dynamic>> posts=[];
 @override void initState(){super.initState();_load();}
 Future<void> _load() async {
  setState(()=>{loading=true,error=null});
  try{
   final c=Supabase.instance.client; final me=c.auth.currentUser;
   if(me==null)throw Exception('ورود لازم است');
   final saved=await c.from('saved_posts').select('post_id,created_at').eq('user_id',me.id).order('created_at',ascending:false);
   final ids=saved.map((r)=>r['post_id'].toString()).toList();
   if(ids.isEmpty){if(mounted)setState(()=>{posts=[],loading=false});return;}
   final rows=await c.from('posts').select().inFilter('id',ids);
   final byId={for(final p in rows)p['id'].toString():Map<String,dynamic>.from(p)};
   final ordered=ids.where(byId.containsKey).map((id)=>byId[id]!).toList();
   if(mounted)setState(()=>{posts=ordered,loading=false});
  }catch(e){if(mounted)setState(()=>{loading=false,error='دریافت پست‌های ذخیره‌شده انجام نشد.'});}
 }
 Future<void> _remove(String postId) async {
  final me=Supabase.instance.client.auth.currentUser;if(me==null)return;
  try{
   await Supabase.instance.client.from('saved_posts').delete().eq('user_id',me.id).eq('post_id',postId);
   if(mounted)setState(()=>posts.removeWhere((p)=>p['id'].toString()==postId));
  }catch(e){if(mounted)ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('حذف از ذخیره‌ها انجام نشد.')));}
 }
 @override Widget build(BuildContext context)=>Scaffold(
  appBar:AppBar(title:const Text('پست‌های ذخیره‌شده')),
  body:RefreshIndicator(onRefresh:_load,child:loading?const Center(child:CircularProgressIndicator())
   :error!=null?ListView(children:[Padding(padding:const EdgeInsets.all(24),child:Text(error!,textAlign:TextAlign.center))])
   :posts.isEmpty?ListView(children:const [Padding(padding:EdgeInsets.all(28),child:Center(child:Text('هنوز پستی ذخیره نکرده‌ای.')))])
   :ListView.builder(padding:const EdgeInsets.all(12),itemCount:posts.length,itemBuilder:(context,index){
    final p=posts[index];
    return Card(clipBehavior:Clip.antiAlias,margin:const EdgeInsets.only(bottom:14),child:Column(crossAxisAlignment:CrossAxisAlignment.stretch,children:[
     ListTile(title:Text(p['author_name']??'کاربر'),trailing:IconButton(tooltip:'حذف از ذخیره‌ها',icon:const Icon(Icons.bookmark),onPressed:()=>_remove(p['id'].toString()))),
     if(p['image_url']!=null)Image.network(p['image_url'],fit:BoxFit.cover,errorBuilder:(c,e,s)=>const SizedBox(height:100,child:Center(child:Text('تصویر بارگذاری نشد')))),
     if(p['video_url']!=null)PostVideoPlayer(url:p['video_url']),
     if((p['content']??'').toString().isNotEmpty)Padding(padding:const EdgeInsets.all(14),child:Text(p['content'])),
    ]));
   })
  ),
 );
}

class CreatePostPage extends StatefulWidget{
 const CreatePostPage({super.key});
 @override State<CreatePostPage> createState()=>_CreatePostPageState();
}
class _CreatePostPageState extends State<CreatePostPage>{
 final controller=TextEditingController();XFile? imageFile;XFile? videoFile;bool uploading=false;
 Future<void> _pick()async{final f=await ImagePicker().pickImage(source:ImageSource.gallery,imageQuality:82,maxWidth:1600);if(f!=null&&mounted)setState(()=>{imageFile=f,videoFile=null});}
 Future<void> _pickVideo()async{final f=await ImagePicker().pickVideo(source:ImageSource.gallery,maxDuration:const Duration(seconds:60));if(f!=null&&mounted)setState(()=>{videoFile=f,imageFile=null});}
 Future<void> _publish()async{
  if(uploading)return;if(controller.text.trim().isEmpty&&imageFile==null&&videoFile==null){ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('متن یا عکس برای پست انتخاب کن.')));return;}
  setState(()=>uploading=true);
  try{
   final c=Supabase.instance.client;final user=c.auth.currentUser!;final p=await c.from('profiles').select('full_name,avatar_url').eq('id',user.id).maybeSingle();
   String? url;String? videoUrl;
   if(videoFile!=null){final file=File(videoFile!.path);final size=await file.length();if(size>50*1024*1024)throw Exception('حجم ویدئو باید کمتر از ۵۰ مگابایت باشد.');final ext=videoFile!.name.split('.').last.toLowerCase();final path='${user.id}/${DateTime.now().microsecondsSinceEpoch}.$ext';final mime=videoFile!.mimeType??(ext=='mov'?'video/quicktime':'video/mp4');await c.storage.from('posts').upload(path,file,fileOptions:FileOptions(contentType:mime,upsert:false));videoUrl=c.storage.from('posts').getPublicUrl(path);}
   if(imageFile!=null){final bytes=await imageFile!.readAsBytes();final ext=imageFile!.name.split('.').last.toLowerCase();final path='${user.id}/${DateTime.now().microsecondsSinceEpoch}.$ext';
    await c.storage.from('posts').uploadBinary(path,bytes,fileOptions:FileOptions(contentType:imageFile!.mimeType??'image/jpeg'));
    url=c.storage.from('posts').getPublicUrl(path);
   }
   await c.from('posts').insert({'user_id':user.id,'author_name':p?['full_name']??user.email?.split('@').first??'کاربر','author_avatar':p?['avatar_url'],'content':controller.text.trim(),'image_url':url,'video_url':videoUrl});
   controller.clear();if(mounted)setState(()=>{imageFile=null,videoFile=null});if(mounted)ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('پست با موفقیت منتشر شد.')));
  }catch(e){debugPrint('Post publish failed: $e');if(mounted)ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('انتشار پست انجام نشد. دوباره تلاش کن.')));}
  finally{if(mounted)setState(()=>uploading=false);}
 }
 @override void dispose(){controller.dispose();super.dispose();}
 @override Widget build(BuildContext context)=>SingleChildScrollView(
  padding:const EdgeInsets.fromLTRB(18,18,18,30),
  child:Column(crossAxisAlignment:CrossAxisAlignment.stretch,children:[
   Container(
    padding:const EdgeInsets.all(20),
    decoration:BoxDecoration(
     gradient:const LinearGradient(colors:[Color(0xFF173B55),Color(0xFF168C91)],begin:Alignment.topRight,end:Alignment.bottomLeft),
     borderRadius:BorderRadius.circular(24)),
    child:const Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
     Icon(Icons.edit_note_rounded,color:Colors.white,size:34),
     SizedBox(height:10),
     Text('یک خبر تازه داری؟',style:TextStyle(color:Colors.white,fontSize:23,fontWeight:FontWeight.bold)),
     SizedBox(height:5),
     Text('لحظه‌ها و اتفاق‌هایت را با دیگران به اشتراک بگذار.',style:TextStyle(color:Colors.white70,fontSize:13)),
    ])),
   const SizedBox(height:20),
   Container(
    padding:const EdgeInsets.all(16),
    decoration:BoxDecoration(color:Theme.of(context).cardColor,borderRadius:BorderRadius.circular(22),border:Border.all(color:Colors.black.withValues(alpha:.06))),
    child:Column(crossAxisAlignment:CrossAxisAlignment.stretch,children:[
     const Text('متن پست',style:TextStyle(fontWeight:FontWeight.bold,fontSize:16)),
     const SizedBox(height:10),
     TextField(controller:controller,minLines:4,maxLines:8,textDirection:TextDirection.rtl,
      decoration:InputDecoration(hintText:'چه خبر؟ اینجا بنویس...',filled:true,fillColor:const Color(0xFFF2F6F8),border:OutlineInputBorder(borderRadius:BorderRadius.circular(16),borderSide:BorderSide.none),contentPadding:const EdgeInsets.all(14))),
    ])),
   const SizedBox(height:18),
   const Text('رسانه پست',style:TextStyle(fontSize:17,fontWeight:FontWeight.bold)),
   const SizedBox(height:10),
   if(imageFile!=null)ClipRRect(borderRadius:BorderRadius.circular(20),child:Image.file(File(imageFile!.path),height:260,fit:BoxFit.cover))
   else if(videoFile!=null)Container(padding:const EdgeInsets.all(18),decoration:BoxDecoration(color:const Color(0xFFE8F4F4),borderRadius:BorderRadius.circular(18)),child:Row(children:[const Icon(Icons.video_file_rounded,color:Color(0xFF168C91),size:34),const SizedBox(width:12),Expanded(child:Text(videoFile!.name,maxLines:2,overflow:TextOverflow.ellipsis)),IconButton(onPressed:()=>setState(()=>videoFile=null),icon:const Icon(Icons.close))]))
   else Container(padding:const EdgeInsets.symmetric(vertical:28,horizontal:16),decoration:BoxDecoration(color:const Color(0xFFF2F6F8),borderRadius:BorderRadius.circular(20),border:Border.all(color:const Color(0xFFDCE7EA))),child:const Column(children:[Icon(Icons.add_photo_alternate_outlined,size:42,color:Color(0xFF168C91)),SizedBox(height:8),Text('هنوز عکس یا ویدئویی انتخاب نکرده‌ای'),Text('می‌توانی از گالری گوشی انتخاب کنی.',style:TextStyle(color:Colors.black54,fontSize:12))])),
   const SizedBox(height:12),
   Row(children:[
    Expanded(child:OutlinedButton.icon(onPressed:uploading?null:_pick,icon:const Icon(Icons.photo_outlined),label:const Text('انتخاب عکس'),style:OutlinedButton.styleFrom(padding:const EdgeInsets.symmetric(vertical:15),shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(14))))),
    const SizedBox(width:10),
    Expanded(child:OutlinedButton.icon(onPressed:uploading?null:_pickVideo,icon:const Icon(Icons.video_library_outlined),label:const Text('انتخاب ویدئو'),style:OutlinedButton.styleFrom(padding:const EdgeInsets.symmetric(vertical:15),shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(14))))),
   ]),
   const Padding(padding:EdgeInsets.only(top:7),child:Text('مدت ویدئو حداکثر ۶۰ ثانیه و حجم آن حداکثر ۵۰ مگابایت است.',style:TextStyle(color:Colors.black54,fontSize:11))),
   const SizedBox(height:20),
   FilledButton.icon(onPressed:uploading?null:_publish,
    icon:uploading?const SizedBox(width:18,height:18,child:CircularProgressIndicator(strokeWidth:2,color:Colors.white)):const Icon(Icons.send_rounded),
    label:Text(uploading?'در حال انتشار...':'انتشار پست'),
    style:FilledButton.styleFrom(backgroundColor:const Color(0xFF168C91),padding:const EdgeInsets.symmetric(vertical:16),shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(16)))),
  ]));
}


class PostVideoPlayer extends StatefulWidget {
 final String url;
 const PostVideoPlayer({super.key,required this.url});
 @override State<PostVideoPlayer> createState()=>_PostVideoPlayerState();
}
class _PostVideoPlayerState extends State<PostVideoPlayer>{
 late final VideoPlayerController controller;
 @override void initState(){super.initState();controller=VideoPlayerController.networkUrl(Uri.parse(widget.url))..initialize().then((_){if(mounted)setState((){});});}
 @override void dispose(){controller.dispose();super.dispose();}
 @override Widget build(BuildContext context){
  if(!controller.value.isInitialized)return const SizedBox(height:220,child:Center(child:CircularProgressIndicator()));
  return AspectRatio(aspectRatio:controller.value.aspectRatio,child:Stack(alignment:Alignment.center,children:[
   VideoPlayer(controller),
   IconButton(onPressed:(){setState(()=>controller.value.isPlaying?controller.pause():controller.play());},icon:Icon(controller.value.isPlaying?Icons.pause_circle:Icons.play_circle,color:Colors.white,size:58))
  ]));
 }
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

class _ProfileStat extends StatelessWidget {
  final int count;
  final String label;
  final VoidCallback onTap;
  const _ProfileStat({required this.count, required this.label, required this.onTap});
  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(12),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Column(children: [
        Text('$count', style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
        const SizedBox(height: 3),
        Text(label, style: const TextStyle(color: Colors.black54)),
      ]),
    ),
  );
}


class AdminPanelPage extends StatefulWidget {
  const AdminPanelPage({super.key});
  @override
  State<AdminPanelPage> createState() => _AdminPanelPageState();
}

class _AdminPanelPageState extends State<AdminPanelPage> {
  bool loading = true;
  String? error;
  int members = 0;
  int posts = 0;
  int reports = 0;
  List<Map<String, dynamic>> recentReports = [];
  List<Map<String, dynamic>> recentPosts = [];
  Set<String> adminBlockedUsers = {};

  bool get _isAdmin =>
      (Supabase.instance.client.auth.currentUser?.appMetadata['role'] ?? '') == 'admin';

  @override
  void initState() {
    super.initState();
    _loadDashboard();
  }

  Future<void> _loadDashboard() async {
    if (!_isAdmin) {
      setState(() { loading = false; error = 'دسترسی مدیر اصلی لازم است.'; });
      return;
    }
    setState(() { loading = true; error = null; });
    try {
      final client = Supabase.instance.client;
      final memberRows = await client.from('profiles').select('id');
      final postRows = await client.from('posts').select('id');
      final recentPostRows = await client.from('posts')
          .select('id,user_id,author_name,content,image_url,video_url,created_at')
          .order('created_at', ascending: false).limit(50);
      final reportRows = await client.from('user_reports')
          .select('id,reporter_id,reported_user_id,reason,details,status,created_at')
          .order('created_at', ascending: false).limit(30);
      final adminBlockRows = await client.rpc('get_admin_blocked_user_ids');
      if (!mounted) return;
      setState(() {
        members = memberRows.length;
        posts = postRows.length;
        reports = reportRows.length;
        recentPosts = List<Map<String, dynamic>>.from(recentPostRows);
        recentReports = List<Map<String, dynamic>>.from(reportRows);
        adminBlockedUsers = adminBlockRows.map<String>((r) => r.toString()).toSet();
        loading = false;
      });
    } catch (e) {
      debugPrint('Admin dashboard load failed: $e');
      if (mounted) setState(() {
        loading = false;
        error = 'اطلاعات پنل دریافت نشد. دسترسی مدیر و اتصال را بررسی کن.';
      });
    }
  }

  Future<void> _changeReportStatus(String id, String status) async {
    try {
      await Supabase.instance.client.from('user_reports')
          .update({'status': status}).eq('id', id);
      await _loadDashboard();
    } catch (e) {
      debugPrint('Admin report status update failed: $e');
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تغییر وضعیت گزارش انجام نشد.')));
    }
  }

  Future<void> _deleteAdminPost(String postId) async {
    if (!_isAdmin) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('حذف پست'),
        content: const Text('این پست از برنامه حذف شود؟ این کار برگشت‌پذیر نیست.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('انصراف')),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('حذف پست')),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      await Supabase.instance.client.from('posts').delete().eq('id', postId);
      await _loadDashboard();
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('پست حذف شد.')));
    } catch (e) {
      debugPrint('Admin delete post failed: $e');
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('حذف پست انجام نشد. دسترسی مدیر را بررسی کن.')));
    }
  }

  Future<void> _toggleAdminBlock(String userId, String reason) async {
    if (!_isAdmin) return;
    if (userId == Supabase.instance.client.auth.currentUser?.id) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('نمی‌توانی حساب مدیر اصلی را محدود کنی.')));
      return;
    }
    final wasBlocked = adminBlockedUsers.contains(userId);
    try {
      if (wasBlocked) {
        await Supabase.instance.client.from('admin_user_blocks')
            .delete().eq('blocked_user_id', userId);
      } else {
        await Supabase.instance.client.from('admin_user_blocks').insert({
          'blocked_user_id': userId,
          'admin_id': Supabase.instance.client.auth.currentUser!.id,
          'reason': reason,
        });
      }
      await _loadDashboard();
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(wasBlocked ? 'محدودیت کاربر برداشته شد.' : 'نمایش محتوای این کاربر محدود شد.')));
    } catch (e) {
      debugPrint('Admin user moderation failed: $e');
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تغییر وضعیت کاربر انجام نشد.')));
    }
  }

  String _reasonLabel(String value) {
    const labels = {
      'spam': 'هرزنامه و تبلیغات',
      'harassment': 'آزار و اذیت',
      'hate': 'توهین و نفرت‌پراکنی',
      'impersonation': 'جعل هویت',
      'inappropriate': 'محتوای نامناسب',
      'other': 'سایر موارد',
    };
    return labels[value] ?? value;
  }

  @override
  Widget build(BuildContext context) {
    if (!_isAdmin) {
      return Scaffold(
        appBar: AppBar(title: const Text('پنل مدیریت')),
        body: const Center(child: Text('این بخش فقط برای مدیر اصلی است.')),
      );
    }
    return Scaffold(
      appBar: AppBar(
        title: const Text('پنل مدیریت'),
        actions: [IconButton(onPressed: _loadDashboard, icon: const Icon(Icons.refresh))],
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : error != null
              ? Center(child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(error!, textAlign: TextAlign.center),
                ))
              : RefreshIndicator(
                  onRefresh: _loadDashboard,
                  child: ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      const Text('خلاصه برنامه', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      Row(children: [
                        Expanded(child: _AdminMetric(title: 'اعضا', count: members, icon: Icons.people_outline)),
                        const SizedBox(width: 8),
                        Expanded(child: _AdminMetric(title: 'پست‌ها', count: posts, icon: Icons.article_outlined)),
                        const SizedBox(width: 8),
                        Expanded(child: _AdminMetric(title: 'گزارش‌ها', count: reports, icon: Icons.flag_outlined)),
                      ]),
                      const SizedBox(height: 24),
                      const Text('مدیریت پست‌ها (۵۰ پست اخیر)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      if (recentPosts.isEmpty)
                        const Padding(
                          padding: EdgeInsets.all(16),
                          child: Text('هنوز پستی ثبت نشده است.'),
                        ),
                      ...recentPosts.map((post) => Card(
                        elevation: 0.8,
                        margin: const EdgeInsets.symmetric(vertical: 5),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                          side: BorderSide(color: Colors.blueGrey.shade50),
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
                          leading: CircleAvatar(
                            backgroundColor: const Color(0xFFEAF3FC),
                            child: Icon(
                              post['video_url'] != null ? Icons.play_circle_outline
                                  : post['image_url'] != null ? Icons.image_outlined
                                  : Icons.article_outlined,
                              color: const Color(0xFF1769AA),
                            ),
                          ),
                          title: Text((post['author_name'] ?? 'کاربر').toString(),
                            style: const TextStyle(fontWeight: FontWeight.w600)),
                          subtitle: Text(
                            (post['content'] ?? '').toString().isEmpty
                                ? 'پست رسانه‌ای'
                                : (post['content'] ?? '').toString(),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          trailing: IconButton(
                            tooltip: 'حذف پست',
                            icon: const Icon(Icons.delete_outline, color: Colors.red),
                            onPressed: () => _deleteAdminPost(post['id'].toString()),
                          ),
                        ),
                      )),
                      const SizedBox(height: 24),
                      const Text('مدیریت گزارش‌ها', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      if (recentReports.isEmpty)
                        const Padding(
                          padding: EdgeInsets.all(20),
                          child: Text('گزارشی ثبت نشده است.'),
                        ),
                      ...recentReports.map((report) => Card(
                        elevation: 0.8,
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                          side: BorderSide(color: Colors.blueGrey.shade50),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('دلیل: ${_reasonLabel(report['reason'].toString())}',
                                  style: const TextStyle(fontWeight: FontWeight.bold)),
                              const SizedBox(height: 6),
                              Text('شناسه کاربر گزارش‌شده: ${report['reported_user_id']}'),
                              if ((report['details'] ?? '').toString().isNotEmpty)
                                Text('توضیحات: ${report['details']}'),
                              Text('وضعیت: ${report['status']}'),
                              const SizedBox(height: 8),
                              OutlinedButton.icon(
                                onPressed: () => _toggleAdminBlock(
                                  report['reported_user_id'].toString(),
                                  'رسیدگی به گزارش: ${_reasonLabel(report['reason'].toString())}',
                                ),
                                icon: Icon(adminBlockedUsers.contains(report['reported_user_id'].toString())
                                    ? Icons.lock_open : Icons.block),
                                label: Text(adminBlockedUsers.contains(report['reported_user_id'].toString())
                                    ? 'برداشتن محدودیت کاربر' : 'محدود کردن نمایش کاربر'),
                              ),
                              const SizedBox(height: 8),
                              Wrap(spacing: 8, children: [
                                OutlinedButton(
                                  onPressed: () => _changeReportStatus(report['id'].toString(), 'reviewing'),
                                  child: const Text('در حال بررسی'),
                                ),
                                OutlinedButton(
                                  onPressed: () => _changeReportStatus(report['id'].toString(), 'resolved'),
                                  child: const Text('رسیدگی شد'),
                                ),
                                OutlinedButton(
                                  onPressed: () => _changeReportStatus(report['id'].toString(), 'rejected'),
                                  child: const Text('رد گزارش'),
                                ),
                              ]),
                            ],
                          ),
                        ),
                      )),
                    ],
                  ),
                ),
    );
  }
}

class _AdminMetric extends StatelessWidget {
  final String title;
  final int count;
  final IconData icon;
  const _AdminMetric({required this.title, required this.count, required this.icon});
  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      child: Column(children: [
        Icon(icon, size: 25),
        const SizedBox(height: 8),
        Text(count.toString(), style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        Text(title, style: const TextStyle(fontSize: 12)),
      ]),
    ),
  );
}


class IncomingVoiceCallPage extends StatelessWidget {
  final String callerName;
  final String? avatarUrl;
  final VoidCallback onAccept;
  final VoidCallback onReject;

  const IncomingVoiceCallPage({
    super.key,
    required this.callerName,
    this.avatarUrl,
    required this.onAccept,
    required this.onReject,
  });

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor:const Color(0xFF102E46),
    body:Container(
     decoration:const BoxDecoration(gradient:LinearGradient(begin:Alignment.topCenter,end:Alignment.bottomCenter,colors:[Color(0xFF173B5E),Color(0xFF087F78),Color(0xFF102E46)])),
     child:SafeArea(child:Padding(padding:const EdgeInsets.all(26),child:Column(children:[
      const SizedBox(height:35),
      const Icon(Icons.graphic_eq_rounded,color:Colors.white70,size:30),
      const SizedBox(height:12),
      const Text('تماس صوتی ورودی',style:TextStyle(color:Colors.white70,fontSize:16)),
      const Spacer(),
      Container(padding:const EdgeInsets.all(6),decoration:BoxDecoration(shape:BoxShape.circle,border:Border.all(color:Colors.white38,width:2)),
       child:CircleAvatar(radius:68,backgroundColor:Colors.white24,backgroundImage:avatarUrl!=null&&avatarUrl!.isNotEmpty?NetworkImage(avatarUrl!):null,
        child:avatarUrl==null||avatarUrl!.isEmpty?const Icon(Icons.person_rounded,size:66,color:Colors.white):null)),
      const SizedBox(height:25),
      Text(callerName,style:const TextStyle(color:Colors.white,fontSize:27,fontWeight:FontWeight.w900)),
      const SizedBox(height:8),
      const Text('در حال تماس با شما...',style:TextStyle(color:Colors.white70,fontSize:14)),
      const Spacer(),
      Row(mainAxisAlignment:MainAxisAlignment.spaceEvenly,children:[
       _incomingAction(icon:Icons.call_end,label:'رد تماس',color:const Color(0xFFE34D59),onTap:onReject),
       _incomingAction(icon:Icons.call,label:'پاسخ',color:const Color(0xFF20B978),onTap:onAccept),
      ]),
      const SizedBox(height:35),
     ]))),
    ),
  );
  Widget _incomingAction({required IconData icon,required String label,required Color color,required VoidCallback onTap})=>Column(children:[
   FloatingActionButton(heroTag:label,backgroundColor:color,foregroundColor:Colors.white,onPressed:onTap,child:Icon(icon,size:27)),
   const SizedBox(height:9),Text(label,style:const TextStyle(color:Colors.white,fontWeight:FontWeight.w600)),
  ]);

}

class VoiceCallPage extends StatefulWidget {
  final String userId;
  final String userName;
  final String? avatarUrl;
  const VoiceCallPage({
    super.key,
    required this.userId,
    required this.userName,
    this.avatarUrl,
  });

  @override
  State<VoiceCallPage> createState() => _VoiceCallPageState();
}

class _VoiceCallPageState extends State<VoiceCallPage> {
  bool speakerOn = false;
  bool muted = false;
  bool callAccepted = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:const Color(0xFF102E46),
      appBar:AppBar(backgroundColor:Colors.transparent,foregroundColor:Colors.white,elevation:0,title:const Text('تماس صوتی',style:TextStyle(fontWeight:FontWeight.bold))),
      body:Container(
       decoration:const BoxDecoration(gradient:LinearGradient(begin:Alignment.topCenter,end:Alignment.bottomCenter,colors:[Color(0xFF173B5E),Color(0xFF087F78),Color(0xFF102E46)])),
       child:SafeArea(child:Center(child:Padding(padding:const EdgeInsets.all(25),child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[
        const Icon(Icons.graphic_eq_rounded,color:Colors.white70,size:32),
        const SizedBox(height:18),
        Container(padding:const EdgeInsets.all(6),decoration:BoxDecoration(shape:BoxShape.circle,border:Border.all(color:Colors.white38,width:2)),
         child:CircleAvatar(radius:68,backgroundColor:Colors.white24,backgroundImage:widget.avatarUrl!=null&&widget.avatarUrl!.isNotEmpty?NetworkImage(widget.avatarUrl!):null,
          child:widget.avatarUrl==null||widget.avatarUrl!.isEmpty?const Icon(Icons.person_rounded,size:66,color:Colors.white):null)),
        const SizedBox(height:24),
        Text(widget.userName,style:const TextStyle(color:Colors.white,fontSize:27,fontWeight:FontWeight.w900)),
        const SizedBox(height:9),
        Text(callAccepted?'در انتظار اتصال صدا...':'در حال فراخوانی...',style:const TextStyle(color:Colors.white70,fontSize:15)),
        const SizedBox(height:55),
        Row(mainAxisAlignment:MainAxisAlignment.spaceEvenly,children:[
         _callControl(icon:muted?Icons.mic_off:Icons.mic,label:'میکروفون',active:muted,onTap:()=>setState(()=>muted=!muted)),
         _callControl(icon:speakerOn?Icons.volume_up:Icons.volume_down,label:'بلندگو',active:speakerOn,onTap:()=>setState(()=>speakerOn=!speakerOn)),
        ]),
        const SizedBox(height:48),
        FloatingActionButton.large(heroTag:'end_voice_call',backgroundColor:const Color(0xFFE34D59),foregroundColor:Colors.white,onPressed:()=>Navigator.of(context).pop(),child:const Icon(Icons.call_end,size:32)),
        const SizedBox(height:15),
       ])))),
      ),
    );
  }

  Widget _callControl({
    required IconData icon,
    required String label,
    required bool active,
    required VoidCallback onTap,
  }) {
    return Column(
      children: [
        IconButton.filled(
          onPressed: onTap,
          style: IconButton.styleFrom(
            backgroundColor: active ? Colors.white : Colors.white24,
            foregroundColor: active ? const Color(0xFF123B63) : Colors.white,
            fixedSize: const Size(58, 58),
          ),
          icon: Icon(icon, size: 25),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(color: Colors.white70)),
      ],
    );
  }
}

