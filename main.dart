import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ProLink – LinkedIn Clone',
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blueGrey,
        brightness: Brightness.dark,
      ),
      home: MainShell(onToggleTheme: _toggleTheme),
    );
  }
}

class MainShell extends StatefulWidget {
  final VoidCallback onToggleTheme;
  const MainShell({super.key, required this.onToggleTheme});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0;
  int _notificationCount = 4;

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeFeedScreen(onNewPost: _onNewPost),
      NetworkScreen(onConnect: _onConnect),
      JobsScreen(onApply: _onApplyForJob),
      MessagesScreen(onOpenChat: _onOpenChat),
      const ProfileScreen(),
    ];

    final titles = [
      'Home',
      'My Network',
      'Jobs',
      'Messages',
      'Profile',
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text('ProLink – ${titles[_selectedIndex]}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.brightness_6),
            tooltip: 'Toggle Light/Dark Mode',
            onPressed: widget.onToggleTheme,
          ),
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.notifications),
                onPressed: _openNotifications,
              ),
              if (_notificationCount > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(3),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      _notificationCount.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people),
            label: 'Network',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.work),
            label: 'Jobs',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_bubble_outline),
            label: 'Messages',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  void _openNotifications() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => NotificationsScreen(
          onClear: () {
            setState(() {
              _notificationCount = 0;
            });
          },
        ),
      ),
    );
  }

  void _onNewPost() {
    setState(() {
      _notificationCount++;
    });
  }

  void _onConnect() {
    setState(() {
      _notificationCount++;
    });
  }

  void _onApplyForJob() {
    setState(() {
      _notificationCount++;
    });
  }

  void _onOpenChat() {
    setState(() {
      _notificationCount++;
    });
  }
}

// ------------------ MODELS ------------------

class Post {
  final String userName;
  final String headline;
  final String timeAgo;
  final String content;
  final String? imageUrl;
  int likes;
  int comments;
  bool liked;

  Post({
    required this.userName,
    required this.headline,
    required this.timeAgo,
    required this.content,
    this.imageUrl,
    this.likes = 0,
    this.comments = 0,
    this.liked = false,
  });
}

class NetworkUser {
  final String name;
  final String headline;
  bool isConnected;

  NetworkUser({
    required this.name,
    required this.headline,
    this.isConnected = false,
  });
}

class JobItem {
  final String title;
  final String company;
  final String location;
  final String type;

  JobItem({
    required this.title,
    required this.company,
    required this.location,
    required this.type,
  });
}

class ChatPreview {
  final String name;
  final String lastMessage;
  final String time;

  ChatPreview({
    required this.name,
    required this.lastMessage,
    required this.time,
  });
}

// ------------------ HOME FEED ------------------

class HomeFeedScreen extends StatefulWidget {
  final VoidCallback onNewPost;
  const HomeFeedScreen({super.key, required this.onNewPost});

  @override
  State<HomeFeedScreen> createState() => _HomeFeedScreenState();
}

class _HomeFeedScreenState extends State<HomeFeedScreen> {
  final List<Post> _posts = [
    Post(
      userName: 'Fatima A.',
      headline: 'Flutter Developer | Learning Every Day',
      timeAgo: '2h',
      content:
          'Just completed my first LinkedIn-style Flutter UI! 🚀 Flutter makes UI building so much fun.',
      likes: 32,
      comments: 5,
    ),
    Post(
      userName: 'Soha',
      headline: 'Student | Future Engineer',
      timeAgo: '5h',
      content:
          'Studying data structures and algorithms. Any recommended resources for beginners?',
      likes: 20,
      comments: 3,
    ),
    Post(
      userName: 'Saleh',
      headline: 'PaperCraft Designer',
      timeAgo: '1d',
      content:
          'Designed a new papercraft robot template. Thinking about turning this into a mini course.',
      likes: 45,
      comments: 7,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () async {
          await Future.delayed(const Duration(milliseconds: 800));
        },
        child: ListView(
          children: [
            _buildCreatePostCard(context),
            const Divider(height: 0),
            ..._posts.map((p) => _buildPostCard(context, p)),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openNewPostSheet(context),
        label: const Text('Post'),
        icon: const Icon(Icons.edit),
      ),
    );
  }

  Widget _buildCreatePostCard(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(12),
      child: ListTile(
        leading: const CircleAvatar(
          child: Icon(Icons.person),
        ),
        title: const Text("Start a post"),
        onTap: () => _openNewPostSheet(context),
        trailing: const Icon(Icons.photo),
      ),
    );
  }

  Widget _buildPostCard(BuildContext context, Post post) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            leading: const CircleAvatar(
              child: Icon(Icons.person),
            ),
            title: Text(post.userName),
            subtitle: Text('${post.headline} • ${post.timeAgo}'),
            trailing: const Icon(Icons.more_vert),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(post.content),
          ),
          if (post.imageUrl != null)
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: AspectRatio(
                aspectRatio: 16 / 9,
                child: Container(
                  color: Colors.grey.shade300,
                  child: const Center(
                    child: Icon(Icons.image, size: 40),
                  ),
                ),
              ),
            ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: DefaultTextStyle(
              style: Theme.of(context)
                  .textTheme
                  .bodySmall!
                  .copyWith(color: Colors.grey),
              child: Row(
                children: [
                  Icon(Icons.thumb_up, size: 14, color: Colors.blue.shade400),
                  const SizedBox(width: 4),
                  Text('${post.likes}'),
                  const Spacer(),
                  Text('${post.comments} comments'),
                ],
              ),
            ),
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              children: [
                _buildPostActionButton(
                  icon: post.liked ? Icons.thumb_up : Icons.thumb_up_outlined,
                  label: 'Like',
                  color: post.liked ? Colors.blue : null,
                  onTap: () {
                    setState(() {
                      post.liked = !post.liked;
                      if (post.liked) {
                        post.likes++;
                      } else {
                        post.likes--;
                      }
                    });
                  },
                ),
                _buildPostActionButton(
                  icon: Icons.mode_comment_outlined,
                  label: 'Comment',
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Comments UI not implemented.'),
                      ),
                    );
                  },
                ),
                _buildPostActionButton(
                  icon: Icons.repeat,
                  label: 'Repost',
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Repost feature coming soon!'),
                      ),
                    );
                  },
                ),
                _buildPostActionButton(
                  icon: Icons.send_outlined,
                  label: 'Share',
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Share feature coming soon!'),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
        ],
      ),
    );
  }

  Widget _buildPostActionButton({
    required IconData icon,
    required String label,
    VoidCallback? onTap,
    Color? color,
  }) {
    return Expanded(
      child: TextButton.icon(
        onPressed: onTap,
        icon: Icon(icon, size: 18, color: color),
        label: Text(
          label,
          style: TextStyle(color: color),
        ),
      ),
    );
  }

  void _openNewPostSheet(BuildContext context) {
    final TextEditingController controller = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom + 16,
            left: 16,
            right: 16,
            top: 16,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Create a post',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: controller,
                maxLines: 5,
                decoration: const InputDecoration(
                  hintText: "What do you want to talk about?",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              Align(
                alignment: Alignment.centerRight,
                child: ElevatedButton(
                  onPressed: () {
                    if (controller.text.trim().isEmpty) return;
                    setState(() {
                      _posts.insert(
                        0,
                        Post(
                          userName: 'You',
                          headline: 'ProLink User',
                          timeAgo: 'Just now',
                          content: controller.text.trim(),
                          likes: 0,
                          comments: 0,
                        ),
                      );
                    });
                    widget.onNewPost();
                    Navigator.of(context).pop();
                  },
                  child: const Text('Post'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// ------------------ NETWORK ------------------

class NetworkScreen extends StatefulWidget {
  final VoidCallback onConnect;
  const NetworkScreen({super.key, required this.onConnect});

  @override
  State<NetworkScreen> createState() => _NetworkScreenState();
}

class _NetworkScreenState extends State<NetworkScreen> {
  final List<NetworkUser> _suggested = [
    NetworkUser(
      name: 'Aisha Khan',
      headline: 'Product Manager | SaaS',
    ),
    NetworkUser(
      name: 'Omar Ali',
      headline: 'Backend Developer | Node.js',
    ),
    NetworkUser(
      name: 'Sara Ahmed',
      headline: 'UI/UX Designer | Mobile Apps',
    ),
    NetworkUser(
      name: 'John Doe',
      headline: 'Cloud Engineer | DevOps',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        const Text(
          'People you may know',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        ..._suggested.map((user) => _buildUserCard(user)),
      ],
    );
  }

  Widget _buildUserCard(NetworkUser user) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        leading: const CircleAvatar(
          child: Icon(Icons.person),
        ),
        title: Text(user.name),
        subtitle: Text(user.headline),
        trailing: ElevatedButton(
          onPressed: () {
            setState(() {
              user.isConnected = !user.isConnected;
            });
            widget.onConnect();
          },
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          ),
          child: Text(user.isConnected ? 'Connected' : 'Connect'),
        ),
      ),
    );
  }
}

// ------------------ JOBS ------------------

class JobsScreen extends StatelessWidget {
  final VoidCallback onApply;
  JobsScreen({super.key, required this.onApply});

  final List<JobItem> _jobs = [
    JobItem(
      title: 'Flutter Developer',
      company: 'SmartNest Tech',
      location: 'Remote',
      type: 'Full-time',
    ),
    JobItem(
      title: 'Product Designer',
      company: 'SoftLeaf Studio',
      location: 'Dubai, UAE',
      type: 'Hybrid',
    ),
    JobItem(
      title: 'Backend Engineer (Node.js)',
      company: 'CloudBridge',
      location: 'Riyadh, KSA',
      type: 'On-site',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _jobs.length,
      padding: const EdgeInsets.all(12),
      itemBuilder: (context, index) {
        final job = _jobs[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 6),
          child: ListTile(
            title: Text(job.title),
            subtitle: Text('${job.company} • ${job.location}\n${job.type}'),
            isThreeLine: true,
            trailing: ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content:
                        Text('Applied for "${job.title}" at ${job.company}'),
                  ),
                );
                onApply();
              },
              child: const Text('Apply'),
            ),
          ),
        );
      },
    );
  }
}

// ------------------ MESSAGES ------------------

class MessagesScreen extends StatelessWidget {
  final VoidCallback onOpenChat;
  MessagesScreen({super.key, required this.onOpenChat});

  final List<ChatPreview> _chats = [
    ChatPreview(
      name: 'Aisha Khan',
      lastMessage: 'Sure, let’s schedule a call tomorrow.',
      time: '10:24',
    ),
    ChatPreview(
      name: 'Omar Ali',
      lastMessage: 'I pushed the latest changes to GitHub.',
      time: 'Yesterday',
    ),
    ChatPreview(
      name: 'Recruiter – SoftLeaf',
      lastMessage: 'Can you share your portfolio link?',
      time: '2d',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _chats.length,
      itemBuilder: (context, index) {
        final chat = _chats[index];
        return ListTile(
          leading: const CircleAvatar(
            child: Icon(Icons.person),
          ),
          title: Text(chat.name),
          subtitle: Text(chat.lastMessage),
          trailing: Text(
            chat.time,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          onTap: () {
            onOpenChat();
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => ChatScreen(chatName: chat.name),
              ),
            );
          },
        );
      },
    );
  }
}

class ChatScreen extends StatelessWidget {
  final String chatName;
  ChatScreen({super.key, required this.chatName});

  final List<String> _dummyMessages = const [
    'Hi! Thank you for connecting.',
    'I really like your recent Flutter project.',
    'Do you have experience with Firebase and APIs?',
    'Yes, I have built a few apps with them.',
  ];

  @override
  Widget build(BuildContext context) {
    final TextEditingController controller = TextEditingController();
    return Scaffold(
      appBar: AppBar(
        title: Text(chatName),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: _dummyMessages.length,
              itemBuilder: (context, index) {
                final isMe = index.isOdd;
                return Align(
                  alignment:
                      isMe ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: isMe
                          ? Theme.of(context).colorScheme.primaryContainer
                          : Theme.of(context).colorScheme.surfaceVariant,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(_dummyMessages[index]),
                  ),
                );
              },
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: SafeArea(
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: controller,
                      decoration: const InputDecoration(
                        hintText: 'Write a message...',
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.send),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                              'Sending real messages not implemented in this demo.'),
                        ),
                      );
                      controller.clear();
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ------------------ PROFILE ------------------

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final skills = [
      'Flutter',
      'Dart',
      'Firebase',
      'REST APIs',
      'UI/UX',
    ];

    final experiences = [
      {
        'role': 'Flutter Developer',
        'company': 'SmartNest Studio',
        'time': '2024 – Present',
        'desc':
            'Building learning apps and prototypes using Flutter and Firebase.'
      },
      {
        'role': 'Student Developer',
        'company': 'Self-Learning',
        'time': '2022 – 2024',
        'desc':
            'Practicing mobile UI clones (WhatsApp, LinkedIn, Chat apps) to learn Flutter.'
      },
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 32,
                    child: Icon(Icons.person, size: 32),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Your Name',
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Flutter Developer | Learning & Building Daily',
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Riyadh, Saudi Arabia',
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'About',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'I am a Flutter learner building clone apps to practice UI, state management, and basic app structure. This profile section is just demo data – you can customize it later based on your real experience.',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Skills',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: skills
                        .map(
                          (s) => Chip(
                            label: Text(s),
                          ),
                        )
                        .toList(),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Experience',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  ...experiences.map(
                    (exp) => Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            exp['role']!,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            '${exp['company']} • ${exp['time']}',
                            style: const TextStyle(
                                fontSize: 12, color: Colors.grey),
                          ),
                          const SizedBox(height: 4),
                          Text(exp['desc']!),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ------------------ NOTIFICATIONS ------------------

class NotificationsScreen extends StatelessWidget {
  final VoidCallback onClear;
  const NotificationsScreen({super.key, required this.onClear});

  @override
  Widget build(BuildContext context) {
    final notifications = [
      'Aisha accepted your connection request.',
      'New job alert: Flutter Developer at SmartNest Tech.',
      'Your post is getting attention! 10 new views.',
      'Omar sent you a message.',
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          TextButton(
            onPressed: () {
              onClear();
              Navigator.of(context).pop();
            },
            child: const Text(
              'Clear',
              style: TextStyle(color: Colors.redAccent),
            ),
          ),
        ],
      ),
      body: ListView.separated(
        itemCount: notifications.length,
        separatorBuilder: (_, __) => const Divider(height: 0),
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.notifications),
            title: Text(notifications[index]),
          );
        },
      ),
    );
  }
}
