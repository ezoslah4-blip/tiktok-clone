import 'package:flutter/material.dart';

void main() {
  runApp(const TikTokApp());
}

class TikTokApp extends StatelessWidget {
  const TikTokApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TikTok Clone',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        colorScheme: ColorScheme.dark(
          primary: Colors.white,
          secondary: Colors.redAccent,
        ),
        useMaterial3: true,
      ),
      home: const MainScreen(),
    );
  }
}

class VideoItem {
  final String id;
  final String userName;
  final String userAvatar;
  final String videoUrl;
  final int likes;
  final int comments;
  final int shares;

  VideoItem({
    required this.id,
    required this.userName,
    required this.userAvatar,
    required this.videoUrl,
    this.likes = 0,
    this.comments = 0,
    this.shares = 0,
  });
}

final List<VideoItem> demoVideos = [
  VideoItem(
    id: 'v1',
    userName: 'أحمد العلوم',
    userAvatar: 'https://i.pravatar.cc/150?u=1',
    videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
    likes: 1250,
    comments: 84,
    shares: 32,
  ),
  VideoItem(
    id: 'v2',
    userName: 'سارة التقنية',
    userAvatar: 'https://i.pravatar.cc/150?u=2',
    videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4',
    likes: 3420,
    comments: 210,
    shares: 115,
  ),
  VideoItem(
    id: 'v3',
    userName: 'محمد السفر',
    userAvatar: 'https://i.pravatar.cc/150?u=3',
    videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4',
    likes: 890,
    comments: 56,
    shares: 28,
  ),
];

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          VideoFeedPage(controller: _pageController),
          const Center(child: Text('البحث', style: TextStyle(color: Colors.white))),
          const Center(child: Text('رفع فيديو', style: TextStyle(color: Colors.white))),
          const Center(child: Text('الإشعارات', style: TextStyle(color: Colors.white))),
          const ProfilePage(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.video_library),
            label: 'المتابعة',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'بحث',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle_outline),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'إشعارات',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'ملفي',
          ),
        ],
      ),
    );
  }
}

class VideoFeedPage extends StatefulWidget {
  final PageController controller;
  const VideoFeedPage({super.key, required this.controller});

  @override
  State<VideoFeedPage> createState() => _VideoFeedPageState();
}

class _VideoFeedPageState extends State<VideoFeedPage> {
  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: widget.controller,
      scrollDirection: Axis.vertical,
      itemCount: demoVideos.length,
      itemBuilder: (context, index) {
        final video = demoVideos[index];
        return VideoCard(video: video);
      },
    );
  }
}
class VideoCard extends StatefulWidget {
  final VideoItem video;
  const VideoCard({super.key, required this.video});

  @override
  State<VideoCard> createState() => _VideoCardState();
}

class _VideoCardState extends State<VideoCard> {
  bool _isLiked = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onDoubleTap: () {
        setState(() {
          _isLiked = !_isLiked;
        });
      },
      child: Stack(
        children: [
          Container(
            color: Colors.grey[900],
            child: const Center(
              child: Icon(
                Icons.play_circle_fill,
                size: 80,
                color: Colors.white38,
              ),
            ),
          ),
          Positioned(
            right: 20,
            bottom: 80,
            child: Column(
              children: [
                _InteractionButton(
                  icon: _isLiked ? Icons.favorite : Icons.favorite_border,
                  color: _isLiked ? Colors.red : Colors.white,
                  label: '${widget.video.likes}',
                  onTap: () {
                    setState(() {
                      _isLiked = !_isLiked;
                    });
                  },
                ),
                const SizedBox(height: 20),
                _InteractionButton(
                  icon: Icons.mode_comment_outlined,
                  color: Colors.white,
                  label: '${widget.video.comments}',
                  onTap: () {},
                ),
                const SizedBox(height: 20),
                _InteractionButton(
                  icon: Icons.share,
                  color: Colors.white,
                  label: '${widget.video.shares}',
                  onTap: () {},
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 20,
            left: 20,
            right: 20,
            child: Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  child: const Icon(Icons.person, size: 20),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        widget.video.userName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'فيديو ممتع للمشاهدة على تيك توك كليون #تجربة',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (_isLiked)
            const Center(
              child: Icon(
                Icons.favorite,
                color: Colors.red,
                size: 100,
              ),
            ),
        ],
      ),
    );
  }
}

class _InteractionButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String label;
  final VoidCallback onTap;

  const _InteractionButton({
    required this.icon,
    required this.color,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 32),
          const SizedBox(height: 6),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            floating: false,
            pinned: true,
            backgroundColor: Colors.black,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                color: Colors.grey[900],
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const CircleAvatar(
                      radius: 50,
                      child: Icon(Icons.person, size: 50),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'أحمد العلوم',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '@ahmed_tech',
                      style: TextStyle(
                        color: Colors.grey[400],
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                childAspectRatio: 1,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) => Container(
                  color: Colors.grey[800],
                  child: const Center(
                    child: Icon(
                      Icons.videocam,
                      color: Colors.white54,
                    ),
                  ),
                ),
                childCount: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
