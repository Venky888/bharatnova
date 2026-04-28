import 'package:bharatnova/core/feed_type.dart';
import 'package:bharatnova/core/services/location_service.dart';
import 'package:bharatnova/core/services/permission_service.dart';
import 'package:bharatnova/features/feed/presentation/bloc/feed_bloc.dart';
import 'package:bharatnova/features/feed/presentation/bloc/feed_events.dart';
import 'package:bharatnova/features/feed/presentation/ui/article_screen.dart';
import 'package:bharatnova/features/feed/presentation/ui/news_screen.dart';
import 'package:bharatnova/features/feed/presentation/ui/nova_screen.dart';
import 'package:bharatnova/features/feed/presentation/ui/posts_screen.dart';
import 'package:bharatnova/injection.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BharatNovaHome extends StatefulWidget {
  const BharatNovaHome({super.key});

  @override
  State<BharatNovaHome> createState() => _BharatNovaHomeState();
}

class _BharatNovaHomeState extends State<BharatNovaHome>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  late TabController _tabController;

  int _bottomNavIndex = 0;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final List<String> _tabs = ['Post', 'Nova', 'News', 'Article'];

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _init(); 
    });

    _tabController = TabController(length: _tabs.length, vsync: this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _init(); 
    }
  }

  String city = "Loading..."; 

  void _init() async {
    await PermissionService.requestPermissions(context);

    String fetchedCity = await LocationService.getCity();

    setState(() {
      city = fetchedCity;
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this); 
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Colors.white,
      drawer: const BharatNovaDrawer(),
      appBar: _buildAppBar(),
      body: BlocProvider(
        create: (_) => sl<FeedBloc>()..add(FetchPosts(FeedType.post)),
        child: TabBarView(
          controller: _tabController,
          children: [
            PostsScreen(),
            NovaScreen(),
            NewsScreen(),
            ArticleScreen(),
          ],
        ),
      ),

      
      bottomNavigationBar: _buildBottomNav(),

      
    );
  }

// APP BAR 

  PreferredSizeWidget _buildAppBar() {
    return PreferredSize(
      preferredSize: const Size.fromHeight(kToolbarHeight + 48),
      child: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.black87, size: 26),
          onPressed: () => _scaffoldKey.currentState?.openDrawer(),
        ),
        title: RichText(
          text: const TextSpan(
            children: [
              TextSpan(
                text: 'BHARAT',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextSpan(
                text: 'N',
                style: TextStyle(
                  color: Color(0xFF1565C0),
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextSpan(
                text: 'OVA',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: Row(
              children: [
                Icon(Icons.location_on_outlined, size: 16),
                SizedBox(width: 4),
                Text(city),
              ],
            ),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: _tabs.map((t) => Tab(text: t)).toList(),
          labelColor: const Color(0xFF1565C0),
          unselectedLabelColor: Colors.black54,
          indicatorColor: const Color(0xFF1565C0),
        ),
      ),
    );
  }

  // BOTTOM NAVIGATION WITH FLOATING FAB 

  Widget _buildBottomNav() {
    return SizedBox(
      height: 110,
      child: Stack(
        alignment: Alignment.bottomCenter,
        clipBehavior: Clip.none,
        children: [
          /// 🔵 LAYER 1 → CURVED BACKGROUND
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 100,
              decoration: BoxDecoration(
                color: Colors.grey.withOpacity(0.1),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.0),
                    blurRadius: 20,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
            ),
          ),

          /// ⚪ LAYER 2 → FLAT ICON BAR (SLIGHTLY ABOVE)
          Positioned(
            bottom: 10,
            left: 0,
            right: 0,
            child: Container(
              decoration: BoxDecoration(color: Colors.white),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _navIcon(0, Icons.home, Icons.home_outlined),
                    _navIcon(1, Icons.search, Icons.search_outlined),

                    /// BN CENTER TEXT
                    _bnIcon(),

                    const SizedBox(width: 70),

                    _navIcon(3, Icons.play_circle, Icons.play_circle_outline),
                    _navIcon(4, Icons.notifications, Icons.notifications_none),
                    _profileIcon(5),
                  ],
                ),
              ),
            ),
          ),

          /// 🔥 FAB (BETWEEN BOTH LAYERS)
          Positioned(bottom: 30, child: _buildFAB()),
        ],
      ),
    );
  } // ── FAB ─────────────────

  Widget _buildFAB() {
    return Container(
      height: 64,
      width: 64,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(4),
      child: Container(
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [Color(0xFF283593), Color(0xFF000050)],
            radius: 0.8,
          ),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: () {},
            child: const Center(
              child: Icon(Icons.add, color: Colors.white, size: 30),
            ),
          ),
        ),
      ),
    );
  }

  // NAV ICON 

  Widget _navIcon(int index, IconData active, IconData inactive) {
    final isActive = _bottomNavIndex == index;

    return GestureDetector(
      onTap: () => setState(() => _bottomNavIndex = index),
      child: SizedBox(
        height: 60,
        width: 40,
        child: Icon(
          isActive ? active : inactive,
          size: 26,
          color: isActive ? const Color(0xFF1A237E) : Colors.black45,
        ),
      ),
    );
  }

  //  BN TEXT 

  Widget _bnIcon() {
    return GestureDetector(
      onTap: () => setState(() => _bottomNavIndex = 2),
      child: const Text(
        "BN",
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w900,
          letterSpacing: -1,
          color: Colors.black45,
        ),
      ),
    );
  }

  // PROFILE

  Widget _profileIcon(int index) {
    final isActive = _bottomNavIndex == index;

    return GestureDetector(
      onTap: () => setState(() => _bottomNavIndex = index),
      child: Container(
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: isActive ? const Color(0xFF1A237E) : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: const CircleAvatar(
          radius: 13,
          backgroundColor: Colors.grey,
          child: Icon(Icons.person, size: 18, color: Colors.white),
        ),
      ),
    );
  }
}

//DRAWER 

class BharatNovaDrawer extends StatelessWidget {
  const BharatNovaDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: SafeArea(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: const Color(0xFF1A237E).withOpacity(0.1),
                    child: const Icon(
                      Icons.person,
                      size: 34,
                      color: Color(0xFF1A237E),
                    ),
                  ),
                  const SizedBox(width: 14),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Guest User',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        '@guest_user',
                        style: TextStyle(color: Colors.black54, fontSize: 13),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            _drawerItem(Icons.home_outlined, 'Home', context),
            _drawerItem(Icons.explore_outlined, 'Explore', context),
            _drawerItem(Icons.notifications_outlined, 'Notifications', context),
            _drawerItem(Icons.message_outlined, 'Messages', context),
            _drawerItem(Icons.bookmark_border, 'Bookmarks', context),
            _drawerItem(Icons.person_outline, 'Profile', context),
            const Divider(height: 24),
            _drawerItem(Icons.settings_outlined, 'Settings', context),
            _drawerItem(Icons.help_outline, 'Help & Support', context),
            const Spacer(),
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'BharatNova v1.0.0',
                style: TextStyle(color: Colors.black38, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _drawerItem(IconData icon, String label, BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Colors.black87, size: 22),
      title: Text(
        label,
        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
      ),
      onTap: () => Navigator.pop(context),
      dense: true,
      horizontalTitleGap: 8,
    );
  }
}
