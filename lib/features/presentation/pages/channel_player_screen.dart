import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:better_player/better_player.dart';
import '../../live_tv/domain/entities/channel.dart';

class ChannelPlayerScreen extends StatefulWidget {
  final Channel channel;

  const ChannelPlayerScreen({super.key, required this.channel});

  @override
  State<ChannelPlayerScreen> createState() => _ChannelPlayerScreenState();
}

class _ChannelPlayerScreenState extends State<ChannelPlayerScreen> {
  BetterPlayerController? _playerController;
  bool _showControls = true;
  bool _isBuffering = true;
  bool _isMuted = false;
  String? _error;

  static const Color accentColor = Color(0xFF2979FF);

  @override
  void initState() {
    super.initState();
    // إعدادات الشاشة: السماح بالوضع الرأسي والعرضي معاً، والبدء بالوضع الطبيعي
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    _initPlayer();
  }

  Future<void> _initPlayer() async {
    final String urlToPlay = widget.channel.streamUrl;

    const BetterPlayerConfiguration config = BetterPlayerConfiguration(
      autoPlay: true,
      fit: BoxFit.contain,
      aspectRatio: 16 / 9,
      handleLifecycle: true,
      // إعدادات التدوير التلقائي عند الضغط على زر ملء الشاشة
      fullScreenByDefault: false,
      allowedScreenSleep: false,
      controlsConfiguration: BetterPlayerControlsConfiguration(
        showControls: false, // نستخدم واجهتنا المخصصة
        enableQualities: true,
      ),
    );

    final BetterPlayerDataSource dataSource = BetterPlayerDataSource(
      BetterPlayerDataSourceType.network,
      urlToPlay,
      liveStream: true,
    );

    _playerController = BetterPlayerController(config);

    try {
      await _playerController!.setupDataSource(dataSource);
      if (!mounted) return;

      _playerController!.addEventsListener((event) {
        if (!mounted) return;
        if (event.betterPlayerEventType == BetterPlayerEventType.bufferingStart) {
          setState(() => _isBuffering = true);
        } else if (event.betterPlayerEventType == BetterPlayerEventType.bufferingEnd ||
            event.betterPlayerEventType == BetterPlayerEventType.play) {
          setState(() {
            _isBuffering = false;
            _error = null;
          });
        } else if (event.betterPlayerEventType == BetterPlayerEventType.exception) {
          setState(() {
            _isBuffering = false;
            _error = "حدث خطأ في البث المباشر.";
          });
        }
      });

      setState(() {
        _isBuffering = false;
        _error = null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isBuffering = false;
        _error = "تعذر الاتصال بالبث.";
      });
    }
  }

  @override
  void dispose() {
    _playerController?.dispose();
    // استعادة الوضع الرأسي فقط عند الخروج من الشاشة
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.dispose();
  }

  void _toggleControls() {
    setState(() {
      _showControls = !_showControls;
    });
  }

  void _retry() {
    setState(() {
      _isBuffering = true;
      _error = null;
    });
    _playerController?.dispose();
    _playerController = null;
    _initPlayer();
  }

  @override
  Widget build(BuildContext context) {
    // التحقق من اتجاه الشاشة الحالي
    final isLandscape = MediaQuery.of(context).orientation == Orientation.landscape;

    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        onTap: _toggleControls,
        behavior: HitTestBehavior.opaque,
        child: Stack(
          children: [
            // 1. الفيديو (يتوسط الشاشة)
            Center(
              child: AspectRatio(
                aspectRatio: 16 / 9,
                child: _error != null
                    ? _buildError(_error!)
                    : (_playerController != null
                    ? BetterPlayer(controller: _playerController!)
                    : _buildLoading()),
              ),
            ),

            // 2. مؤشر التحميل
            if (_isBuffering && _error == null)
              Positioned.fill(child: _buildLoading()),

            // 3. طبقة التعتيم وأدوات التحكم
            if (_showControls && _error == null) ...[
              Positioned.fill(child: Container(color: Colors.black45)),

              // أدوات التحكم العلوية
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: _buildTopBar(),
              ),

              // أزرار التحكم المركزية
              Center(child: _buildCenterControls()),

              // أدوات التحكم السفلية
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: _buildBottomBar(isLandscape),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Container(
      height: 50,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.black.withOpacity(0.8), Colors.transparent],
        ),
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
            onPressed: () => Navigator.pop(context),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              widget.channel.name,
              style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w500, fontFamily: 'Cairo'),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          IconButton(
            icon: Icon(_isMuted ? Icons.volume_off : Icons.volume_up, color: Colors.white),
            onPressed: () {
              setState(() {
                _isMuted = !_isMuted;
                _playerController?.setVolume(_isMuted ? 0 : 1);
              });
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings, color: Colors.white),
            onPressed: _openQualitySheet,
          ),
        ],
      ),
    );
  }


  Widget _buildCenterControls() {
    final bool isPlaying = _playerController?.isPlaying() ?? false;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          icon: const Icon(Icons.replay_10, color: Colors.white, size: 40),
          onPressed: () => _playerController?.seekTo(
            _playerController!.videoPlayerController!.value.position - const Duration(seconds: 10),
          ),
        ),
        const SizedBox(width: 40),
        GestureDetector(
          onTap: () {
            setState(() {
              if (isPlaying) {
                _playerController?.pause();
              } else {
                _playerController?.play();
              }
            });
          },
          child: Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(color: Colors.black54, shape: BoxShape.circle, border: Border.all(color: Colors.white24)),
            child: Icon(isPlaying ? Icons.pause : Icons.play_arrow, color: Colors.white, size: 50),
          ),
        ),
        const SizedBox(width: 40),
        IconButton(
          icon: const Icon(Icons.forward_10, color: Colors.white, size: 40),
          onPressed: () => _playerController?.seekTo(
            _playerController!.videoPlayerController!.value.position + const Duration(seconds: 10),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomBar(bool isLandscape) {
    return Container(
      height: 80,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          colors: [Colors.black.withOpacity(0.8), Colors.transparent],
        ),
      ),
      child: Row(
        children: [
          const Text("LIVE", style: TextStyle(color: Color(0xFF0D47A1), fontWeight: FontWeight.bold, fontSize: 14)),
          const SizedBox(width: 12),
          Expanded(
            child: Container(
              height: 2,
              color: Colors.white24,
              child: Align(
                alignment: Alignment.centerLeft,
                child: Container(width: double.infinity, height: 2, color: Color(0xFF0D47A1)),
              ),
            ),
          ),
          const SizedBox(width: 12),
          IconButton(
            icon: Icon(isLandscape ? Icons.fullscreen_exit : Icons.fullscreen, color: Colors.white, size: 30),
            onPressed: () {
              if (isLandscape) {
                SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
              } else {
                SystemChrome.setPreferredOrientations([
                  DeviceOrientation.landscapeLeft,
                  DeviceOrientation.landscapeRight,
                ]);
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildLoading() {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircularProgressIndicator(color: accentColor, strokeWidth: 3),
          SizedBox(height: 16),
          Text('جارٍ التحميل...', style: TextStyle(color: Colors.white, fontFamily: 'Cairo', fontSize: 14)),
        ],
      ),
    );
  }

  Widget _buildError(String msg) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.error_outline, color: Colors.white54, size: 60),
          const SizedBox(height: 16),
          Text(msg, style: const TextStyle(color: Colors.white70, fontSize: 16), textAlign: TextAlign.center),
          const SizedBox(height: 24),
          ElevatedButton(onPressed: _retry, child: const Text('إعادة المحاولة')),
        ],
      ),
    );
  }

  void _openQualitySheet() {
    final tracks = _playerController?.betterPlayerAsmsTracks ?? [];

    if (tracks.isEmpty) {
      // غالباً الرابط ليس Master multi-bitrate أو لا يدعم ASMS
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('لا توجد جودات متعددة لهذا البث.')),
      );
      return;
    }

    // حذف التكرارات (حسب الارتفاع) + ترتيب
    final unique = <int, BetterPlayerAsmsTrack>{};
    for (final t in tracks) {
      if (t.height != null && t.height! > 0) {
        unique[t.height!] = t;
      }
    }
    final list = unique.entries.toList()
      ..sort((a, b) => a.key.compareTo(b.key));

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.black87,
      builder: (_) {
        return SafeArea(
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const ListTile(
                  title: Text('اختيار الجودة', style: TextStyle(color: Colors.white)),
                ),
            
                // Auto: الرجوع للـ master.m3u8 (اختيار تلقائي)
                ListTile(
                  leading: const Icon(Icons.auto_awesome, color: Colors.white),
                  title: const Text('تلقائي (Auto)', style: TextStyle(color: Colors.white)),
                  onTap: () {
                    Navigator.pop(context);
                    // الرجوع للرابط الأساسي (master) يعطي اختيار تلقائي
                    _playerController?.setResolution(widget.channel.streamUrl);
                  },
                ),
            
                ...list.map((e) {
                  final h = e.key;
                  final t = e.value;
                  return ListTile(
                    leading: const Icon(Icons.hd_outlined, color: Colors.white),
                    title: Text('${h}p', style: const TextStyle(color: Colors.white)),
                    subtitle: Text(
                      '${((t.bitrate ?? 0) / 1000).toStringAsFixed(0)} kbps',
                      style: const TextStyle(color: Colors.white70),
                    ),
                    onTap: () {
                      Navigator.pop(context);
                      _playerController?.setTrack(t);
                    },
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }
}