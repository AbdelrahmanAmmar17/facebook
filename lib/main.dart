import 'dart:async';
import 'package:flutter/material.dart';

void main() => runApp(const RouteSocialApp());

const Color fbBlue = Color(0xFF1877F2);
const Color appGray = Color(0xFF898F9C);
const Color appBlack = Color(0xFF242527);
const Color pageGray = Color(0xFFF0F2F5);

class RouteSocialApp extends StatelessWidget {
  const RouteSocialApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Route Social',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: false,
        scaffoldBackgroundColor: Colors.white,
        primaryColor: fbBlue,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(seedColor: fbBlue),
      ),
      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 2), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const LoginScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const Spacer(),
            Center(child: FacebookMark(size: 104)),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.only(bottom: 28),
              child: Column(
                children: [
                  const Text('From', style: TextStyle(color: appGray, fontSize: 12)),
                  const SizedBox(height: 3),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.all_inclusive, color: fbBlue, size: 25),
                      SizedBox(width: 5),
                      Text('Meta', style: TextStyle(color: appGray, fontSize: 22, fontWeight: FontWeight.w500)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FacebookMark extends StatelessWidget {
  final double size;
  const FacebookMark({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: fbBlue, width: 2),
      ),
      alignment: Alignment.center,
      child: Text('f', style: TextStyle(
        fontFamily: 'Arial',
        fontSize: size * .83,
        height: 1.05,
        fontWeight: FontWeight.bold,
        color: fbBlue,
      )),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _hidePassword = true;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _login() {
    if (_formKey.currentState!.validate()) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    }
  }

  InputDecoration _decoration(String hint, {Widget? suffix}) => InputDecoration(
    hintText: hint,
    hintStyle: const TextStyle(color: appGray, fontSize: 14),
    filled: true,
    fillColor: const Color(0xFFF5F6F7),
    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(9), borderSide: BorderSide.none),
    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(9), borderSide: const BorderSide(color: Color(0xFFD8DDE3))),
    focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(9), borderSide: const BorderSide(color: fbBlue, width: 1.4)),
    errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(9), borderSide: const BorderSide(color: Colors.red)),
    focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(9), borderSide: const BorderSide(color: Colors.red)),
    suffixIcon: suffix,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 410),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    const SizedBox(height: 8),
                    const FacebookMark(size: 90),
                    const SizedBox(height: 30),
                    TextFormField(
                      controller: _email,
                      keyboardType: TextInputType.emailAddress,
                      decoration: _decoration('Mobile Number or Email address'),
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) return 'Please enter your email or mobile number';
                        if (!v.contains('@') && v.trim().length < 8) return 'Enter a valid email or mobile number';
                        if (v.contains('@') && !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v.trim())) return 'Enter a valid email address';
                        return null;
                      },
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _password,
                      obscureText: _hidePassword,
                      decoration: _decoration(
                        'Password',
                        suffix: IconButton(
                          tooltip: _hidePassword ? 'Show password' : 'Hide password',
                          icon: Icon(_hidePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined, color: appGray, size: 20),
                          onPressed: () => setState(() => _hidePassword = !_hidePassword),
                        ),
                      ),
                      validator: (v) => (v == null || v.isEmpty) ? 'Please enter your password' : v.length < 6 ? 'Password must be at least 6 characters' : null,
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      width: double.infinity,
                      height: 46,
                      child: ElevatedButton(
                        onPressed: _login,
                        style: ElevatedButton.styleFrom(backgroundColor: fbBlue, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
                        child: const Text('Login', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                      ),
                    ),
                    TextButton(
                      onPressed: () => _message(context, 'Password recovery is a UI demo.'),
                      child: const Text('Forgotten Password?', style: TextStyle(color: appGray, fontSize: 13)),
                    ),
                    const SizedBox(height: 18),
                    OutlinedButton(
                      onPressed: () => _message(context, 'Create Account flow is not connected to a backend.'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: fbBlue,
                        side: const BorderSide(color: Color(0xFFB7C9E2)),
                        minimumSize: const Size(double.infinity, 45),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: const Text('Create Account', style: TextStyle(fontWeight: FontWeight.w600)),
                    ),
                    const SizedBox(height: 14),
                    Row(mainAxisAlignment: MainAxisAlignment.center, children: const [
                      Icon(Icons.all_inclusive, color: fbBlue, size: 22),
                      SizedBox(width: 4),
                      Text('Meta', style: TextStyle(color: appGray, fontSize: 18)),
                    ]),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

void _message(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message), behavior: SnackBarBehavior.floating));
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _tab = 0;
  final List<PostData> _posts = [
    PostData(
      name: 'Route',
      time: '8h',
      text: 'Enjoying the little moments. Have a great day!',
      image: 'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?w=900',
      avatar: 'R',
      likes: 24,
    ),
    PostData(
      name: 'Sara Adel',
      time: '1d',
      text: 'A beautiful day with amazing people ❤️',
      image: 'https://images.unsplash.com/photo-1470770841072-f978cf4d019e?w=900',
      avatar: 'S',
      likes: 16,
    ),
  ];

  void _createPost() {
    final controller = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(18))),
      builder: (ctx) => Padding(
        padding: EdgeInsets.fromLTRB(18, 18, 18, MediaQuery.of(ctx).viewInsets.bottom + 20),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const Text('Create post', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: appBlack)),
          const Divider(height: 24),
          TextField(controller: controller, maxLines: 4, decoration: const InputDecoration(hintText: "What's on your mind?", border: InputBorder.none)),
          SizedBox(width: double.infinity, child: ElevatedButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                setState(() => _posts.insert(0, PostData(name: 'You', time: 'now', text: controller.text.trim(), avatar: 'Y')));
                Navigator.pop(ctx);
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: fbBlue),
            child: const Text('Post'),
          )),
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: pageGray,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        titleSpacing: 16,
        title: const Text('Facebook', style: TextStyle(color: fbBlue, fontSize: 27, fontWeight: FontWeight.bold, letterSpacing: -.7)),
        actions: [
          _topAction(Icons.add, () => _message(context, 'Create menu')),
          _topAction(Icons.search, () => _message(context, 'Search')),
          _topAction(Icons.chat_bubble, () => _message(context, 'Messenger')),
          const SizedBox(width: 7),
        ],
      ),
      body: IndexedStack(
        index: _tab == 0 ? 0 : 1,
        children: [
          _feed(),
          Center(child: Text(_tab == 1 ? 'Video' : 'Your profile', style: const TextStyle(color: appBlack, fontSize: 20))),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _tab,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: fbBlue,
        unselectedItemColor: appGray,
        backgroundColor: Colors.white,
        onTap: (i) => setState(() => _tab = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.ondemand_video_outlined), label: 'Video'),
          BottomNavigationBarItem(icon: Icon(Icons.storefront_outlined), label: 'Marketplace'),
          BottomNavigationBarItem(icon: Icon(Icons.people_outline), label: 'Groups'),
          BottomNavigationBarItem(icon: Icon(Icons.notifications_none), label: 'Notifications'),
          BottomNavigationBarItem(icon: Icon(Icons.menu), label: 'Menu'),
        ],
      ),
    );
  }

  Widget _topAction(IconData icon, VoidCallback onTap) => Padding(
    padding: const EdgeInsets.only(left: 5),
    child: CircleAvatar(
      radius: 18,
      backgroundColor: pageGray,
      child: IconButton(padding: EdgeInsets.zero, icon: Icon(icon, color: appBlack, size: 20), onPressed: onTap),
    ),
  );

  Widget _feed() {
    return ListView(
      children: [
        Container(
          color: Colors.white,
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 10),
          child: Column(children: [
            Row(children: [
              const UserAvatar(label: 'Y', size: 42, color: Color(0xFF356C9B)),
              const SizedBox(width: 10),
              Expanded(
                child: InkWell(
                  onTap: _createPost,
                  borderRadius: BorderRadius.circular(25),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
                    decoration: BoxDecoration(border: Border.all(color: const Color(0xFFE0E3E7)), borderRadius: BorderRadius.circular(25)),
                    child: const Text("What's on your mind?", style: TextStyle(color: appBlack, fontSize: 15)),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              IconButton(onPressed: _createPost, icon: const Icon(Icons.photo_library, color: Color(0xFF45BD62))),
            ]),
            const Divider(height: 18),
            Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
              _composerAction(Icons.videocam, 'Live', const Color(0xFFF3425F)),
              _composerAction(Icons.photo_library, 'Photo', const Color(0xFF45BD62)),
              _composerAction(Icons.video_call, 'Room', const Color(0xFF9360D5)),
            ]),
          ]),
        ),
        const SizedBox(height: 8),
        _stories(),
        const SizedBox(height: 8),
        ..._posts.asMap().entries.map((e) => _postCard(e.key, e.value)),
      ],
    );
  }

  Widget _composerAction(IconData icon, String label, Color color) => InkWell(
    onTap: _createPost,
    child: Row(children: [Icon(icon, color: color, size: 21), const SizedBox(width: 6), Text(label, style: const TextStyle(color: appGray, fontWeight: FontWeight.w500))]),
  );

  Widget _stories() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(
        vertical: 12,
        horizontal: 8,
      ),
      child: Image.asset(
        'assets/images/stories_group.png',
        width: double.infinity,
        height: 145,
        fit: BoxFit.contain,
      ),
    );
  }

  Widget _postCard(int index, PostData post) {
    return Container(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.only(top: 12),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Row(children: [
            UserAvatar(label: post.avatar, size: 42),
            const SizedBox(width: 9),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(post.name, style: const TextStyle(color: appBlack, fontWeight: FontWeight.w700, fontSize: 14)),
              const SizedBox(height: 2),
              Row(children: [Text(post.time, style: const TextStyle(color: appGray, fontSize: 12)), const Text(' · ', style: TextStyle(color: appGray)), const Icon(Icons.public, size: 12, color: appGray)]),
            ])),
            IconButton(onPressed: () => _message(context, 'More post options'), icon: const Icon(Icons.more_horiz, color: appGray)),
          ]),
        ),
        if (post.text.isNotEmpty)
          Padding(padding: const EdgeInsets.fromLTRB(14, 10, 14, 12), child: Text(post.text, style: const TextStyle(color: appBlack, fontSize: 14, height: 1.35))),
        if (post.image != null)
          SizedBox(
            width: double.infinity,
            height: 230,
            child: Image.network(post.image!, fit: BoxFit.cover, errorBuilder: (_, __, ___) => Container(color: const Color(0xFFE5EAF0), child: const Center(child: Icon(Icons.image_outlined, size: 48, color: appGray)))),
          ),
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 9, 14, 8),
          child: Row(children: [
            const CircleAvatar(radius: 9, backgroundColor: fbBlue, child: Icon(Icons.thumb_up, size: 11, color: Colors.white)),
            const SizedBox(width: 5),
            Text('${post.likes}', style: const TextStyle(color: appGray, fontSize: 12)),
            const Spacer(),
            Text('${post.comments} comments  ·  ${post.shares} shares', style: const TextStyle(color: appGray, fontSize: 12)),
          ]),
        ),
        const Divider(height: 1, indent: 12, endIndent: 12),
        Row(children: [
          Expanded(child: _postAction(post.liked ? Icons.thumb_up : Icons.thumb_up_outlined, 'Like', post.liked ? fbBlue : appGray, () => setState(() { post.liked = !post.liked; post.likes += post.liked ? 1 : -1; }))),
          Expanded(child: _postAction(Icons.mode_comment_outlined, 'Comment', appGray, () => _comment(post))),
          Expanded(child: _postAction(Icons.share_outlined, 'Share', appGray, () => setState(() => post.shares++))),
          IconButton(onPressed: () => setState(() => post.saved = !post.saved), icon: Icon(post.saved ? Icons.bookmark : Icons.bookmark_border, color: post.saved ? fbBlue : appGray)),
        ]),
      ]),
    );
  }

  Widget _postAction(IconData icon, String label, Color color, VoidCallback onTap) => TextButton.icon(
    onPressed: onTap,
    icon: Icon(icon, size: 19, color: color),
    label: Text(label, style: TextStyle(color: color, fontSize: 13, fontWeight: FontWeight.w600)),
    style: TextButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 4)),
  );

  void _comment(PostData post) {
    final controller = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(18))),
      builder: (ctx) => Padding(
        padding: EdgeInsets.fromLTRB(16, 18, 16, MediaQuery.of(ctx).viewInsets.bottom + 18),
        child: Row(children: [
          Expanded(child: TextField(controller: controller, decoration: const InputDecoration(hintText: 'Write a comment...', border: OutlineInputBorder(), isDense: true))),
          IconButton(icon: const Icon(Icons.send, color: fbBlue), onPressed: () {
            if (controller.text.trim().isNotEmpty) setState(() => post.comments++);
            Navigator.pop(ctx);
          }),
        ]),
      ),
    );
  }
}

class UserAvatar extends StatelessWidget {
  final String label;
  final double size;
  final Color color;
  const UserAvatar({super.key, required this.label, this.size = 40, this.color = fbBlue});

  @override
  Widget build(BuildContext context) => CircleAvatar(
    radius: size / 2,
    backgroundColor: color,
    child: Text(label.isEmpty ? '?' : label[0].toUpperCase(), style: TextStyle(color: Colors.white, fontSize: size * .43, fontWeight: FontWeight.bold)),
  );
}

class PostData {
  final String name;
  final String time;
  final String text;
  final String avatar;
  final String? image;
  int likes;
  int comments;
  int shares;
  bool liked;
  bool saved;

  PostData({
    required this.name,
    required this.time,
    required this.text,
    required this.avatar,
    this.image,
    this.likes = 0,
    this.comments = 0,
    this.shares = 0,
    this.liked = false,
    this.saved = false,
  });
}
