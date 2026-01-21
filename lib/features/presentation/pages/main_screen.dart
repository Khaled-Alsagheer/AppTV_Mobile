import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../live_tv/data/repositories/channel_repository.dart';
import '../../live_tv/domain/entities/channel.dart';
import 'channel_player_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  late List<Channel> _channels;
  int _focusedIndex = -1;

  // ألوان الثيم الموحدة
  static const Color primaryColor = Color(0xFF0D47A1); // Deep Blue
  static const Color accentColor = Color(0xFF2979FF); // Bright Blue
  static const Color backgroundColor = Color(0xFF0A0E14); // Dark Navy Black
  static const Color cardColor = Color(0xFF1A222D);

  @override
  void initState() {
    super.initState();
    _channels = ChannelRepository.getChannels();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: Stack(
        children: [
          // خلفية متدرجة ناعمة في الزوايا
          Positioned(
            top: -100,
            right: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: primaryColor.withOpacity(0.15),
              ),
            ),
          ),

          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),
                Expanded(
                  child: CustomScrollView(
                    physics: const BouncingScrollPhysics(),
                    slivers: [
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(24, 10, 24, 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'القنوات المميزة',
                                style: TextStyle(
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  fontFamily: 'Cairo',
                                  letterSpacing: 0.5,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'استمتع بأفضل القنوات العربية المباشرة بجودة عالية',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.white.withOpacity(0.6),
                                  fontFamily: 'Cairo',
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      _buildChannelsGrid(),
                      const SliverToBoxAdapter(child: SizedBox(height: 100)), // مساحة إضافية للتمرير
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Bottom Navigation Bar بتصميم عائم
          Positioned(
            bottom: 20,
            left: 20,
            right: 20,
            child: _buildFloatingBottomBar(),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: primaryColor,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: primaryColor.withOpacity(0.4),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Icon(Icons.live_tv_rounded, color: Colors.white, size: 28),
              ),
              const SizedBox(width: 15),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'APP TV',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                      letterSpacing: 1.2,
                    ),
                  ),
                  Text(
                    'LIVE STREAMING',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: accentColor,
                      letterSpacing: 2,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Row(
            children: [
              _buildHeaderAction(Icons.search_rounded, () {}),
              const SizedBox(width: 12),
              _buildHeaderAction(Icons.notifications_none_rounded, () {}),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderAction(IconData icon, VoidCallback onTap) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.white.withOpacity(0.1)),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: Colors.white, size: 24),
        ),
      ),
    );
  }

  Widget _buildChannelsGrid() {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      sliver: SliverGrid(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,
          childAspectRatio: 0.85, // تعديل النسبة لتناسب المحتوى الجديد
        ),
        delegate: SliverChildBuilderDelegate(
              (context, index) {
            return _buildChannelCard(_channels[index], index);
          },
          childCount: _channels.length,
        ),
      ),
    );
  }

  Widget _buildChannelCard(Channel channel, int index) {
    bool isFocused = _focusedIndex == index;

    return Focus(
      onFocusChange: (hasFocus) {
        setState(() {
          _focusedIndex = hasFocus ? index : -1;
        });
      },
      child: GestureDetector(
        onTap: () => _navigateToPlayer(channel),
        child: AnimatedScale(
          scale: isFocused ? 1.05 : 1.0,
          duration: const Duration(milliseconds: 200),
          child: Container(
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: isFocused ? accentColor : Colors.white.withOpacity(0.05),
                width: 2,
              ),
              boxShadow: [
                if (isFocused)
                  BoxShadow(
                    color: accentColor.withOpacity(0.3),
                    blurRadius: 15,
                    spreadRadius: 2,
                  ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: Stack(
                children: [
                  // محتوى البطاقة
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // حاوية الشعار
                      Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.white.withOpacity(0.1),
                            Colors.white.withOpacity(0.05),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white.withOpacity(0.1),
                        ),
                      ),
                      child: ClipOval(
                        child: Image.network(
                          channel.logoUrl,
                          width: 70,
                          height: 70,
                          fit: BoxFit.cover, // مهم جدًا
                        ),
                      ),
                    ),
                      const SizedBox(height: 16),
                        Text(
                          channel.name,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            fontFamily: 'Cairo',
                          ),
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: primaryColor.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            channel.category,
                            style: const TextStyle(
                              fontSize: 11,
                              color: accentColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // زر المفضلة العلوي
                  Positioned(
                    top: 12,
                    right: 12,
                    child: _buildFavoriteButton(channel),
                  ),

                  // مؤشر "Live"
                  Positioned(
                    top: 12,
                    left: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.red.shade700,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Row(
                        children: [
                          CircleAvatar(radius: 3, backgroundColor: Colors.white),
                          SizedBox(width: 4),
                          Text(
                            'LIVE',
                            style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFavoriteButton(Channel channel) {
    return GestureDetector(
      onTap: () => _toggleFavorite(channel),
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.3),
          shape: BoxShape.circle,
        ),
        child: Icon(
          channel.isFavorite ? Icons.favorite_rounded : Icons.favorite_outline_rounded,
          color: channel.isFavorite ? Colors.redAccent : Colors.white70,
          size: 18,
        ),
      ),
    );
  }

  Widget _buildFloatingBottomBar() {
    return Container(
      height: 70,
      decoration: BoxDecoration(
        color: cardColor.withOpacity(0.95),
        borderRadius: BorderRadius.circular(35),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildBottomNavItem(Icons.grid_view_rounded, 'الرئيسية', true),
          _buildBottomNavItem(Icons.explore_outlined, 'اكتشف', false),
          _buildBottomNavItem(Icons.favorite_outline_rounded, 'المفضلة', false),
          _buildBottomNavItem(Icons.person_outline_rounded, 'حسابي', false),
        ],
      ),
    );
  }

  Widget _buildBottomNavItem(IconData icon, String label, bool isActive) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          icon,
          color: isActive ? accentColor : Colors.white.withOpacity(0.5),
          size: 26,
        ),
        if (isActive)
          Container(

            width: 4,
            height: 4,
            decoration: const BoxDecoration(
              color: accentColor,
              shape: BoxShape.circle,
            ),
          ),
      ],
    );
  }

  void _toggleFavorite(Channel channel) {
    HapticFeedback.lightImpact();

    final bool newValue = !channel.isFavorite;

    setState(() {
      final int index = _channels.indexWhere((c) => c.id == channel.id);
      if (index != -1) {
        _channels[index] = _channels[index].copyWith(
          isFavorite: newValue,
        );
      }
    });

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          newValue ? 'تمت الإضافة للمفضلة' : 'تمت الإزالة من المفضلة',
          style: const TextStyle(fontFamily: 'Cairo', color: Colors.white),
        ),
        behavior: SnackBarBehavior.floating,
        backgroundColor: primaryColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: const Duration(seconds: 2),
      ),
    );
  }


  void _navigateToPlayer(Channel channel) {
    HapticFeedback.mediumImpact();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ChannelPlayerScreen(channel: channel),
      ),
    );
  }
}
