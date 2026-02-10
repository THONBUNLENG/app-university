import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:school_app/config/app_color.dart';
import 'package:school_app/model/model.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class NewsDetailScreen extends StatefulWidget {
  final NewsModel newsItem;

  const NewsDetailScreen({super.key, required this.newsItem});

  @override
  State<NewsDetailScreen> createState() => _NewsDetailScreenState();
}

class _NewsDetailScreenState extends State<NewsDetailScreen> {
   var currentPage = 0;
  late PageController _pageController;
  YoutubePlayerController? _youtubeController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.9);
    if (widget.newsItem.category == 'Videos' &&
        widget.newsItem.link.isNotEmpty) {
      final videoId = YoutubePlayer.convertUrlToId(widget.newsItem.link);
      if (videoId != null) {
        _youtubeController = YoutubePlayerController(
          initialVideoId: videoId,
          flags: const YoutubePlayerFlags(
            autoPlay: false,
            mute: false,
            disableDragSeek: false,
            loop: false,
            isLive: false,
            forceHD: false,
            enableCaption: true,
          ),
        )..addListener(_onYoutubePlayerStateChange);
      }
    }
  }

  void _onYoutubePlayerStateChange() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _pageController.dispose();
    _youtubeController?.dispose();
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    super.dispose();
  }

  Future<void> _launchURL() async {
    final Uri url = Uri.parse(widget.newsItem.link);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      debugPrint("Could not launch $url");
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final item = widget.newsItem;
    return YoutubePlayerBuilder(
      onExitFullScreen: () {
        SystemChrome.setPreferredOrientations(DeviceOrientation.values);
      },
      player: YoutubePlayer(
        controller:
            _youtubeController ?? YoutubePlayerController(initialVideoId: ''),
        showVideoProgressIndicator: true,
        progressIndicatorColor: AppColor.accentGold,
        topActions: [
          const SizedBox(width: 8.0),
          Expanded(
            child: Text(
              _youtubeController?.metadata.title ?? '',
              style: const TextStyle(color: Colors.white, fontSize: 18.0),
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ),
        ],
      ),
      builder: (context, player) {
        return Scaffold(
          backgroundColor: isDark
              ? AppColor.backgroundColor
              : const Color(0xFFFBFBFB),
          appBar: AppBar(
            flexibleSpace: Container(
              decoration: const BoxDecoration(gradient: BrandGradient.luxury),
            ),
            title: const Text(
              'NEWS DETAIL',
              style: TextStyle(
                color: AppColor.lightGold,
                fontWeight: FontWeight.bold,
                fontSize: 16,
                letterSpacing: 1.2,
              ),
            ),
            leading: IconButton(
              icon: const Icon(
                Icons.arrow_back_ios_new,
                color: AppColor.lightGold,
                size: 20,
              ),
              onPressed: () => Navigator.pop(context),
            ),
            centerTitle: true,
            elevation: 0,
          ),
          body: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                item.category == 'Videos' && _youtubeController != null
                    ? player
                    : _buildMainImage(item),

                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          color: isDark ? Colors.white : AppColor.primaryColor,
                          height: 1.3,
                        ),
                      ),
                      const SizedBox(height: 15),
                      _buildMetadata(item),
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 20),
                        child: Divider(
                          height: 1,
                          thickness: 1,
                          color: Colors.black12,
                        ),
                      ),
                      Text(
                        item.description,
                        style: TextStyle(
                          fontSize: 15,
                          height: 1.8,
                          color: isDark ? Colors.white70 : Colors.black87,
                          fontFamily: 'Battambang',
                        ),
                      ),
                      const SizedBox(height: 35),
                      _buildSwipeGallery(context, item, isDark),
                      const SizedBox(height: 40),
                      _buildActionButton(_launchURL),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildMainImage(NewsModel item) {
    String mainImageUrl = item.images.isNotEmpty ? item.images.first : '';
    return Hero(
      tag: 'news_${item.id}',
      child: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black,
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(30),
            bottomRight: Radius.circular(30),
          ),
          child: Image.network(
            mainImageUrl,
            width: double.infinity,
            height: 260,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => Container(
              height: 260,
              color: Colors.grey[200],
              child: const Icon(
                Icons.broken_image,
                size: 50,
                color: Colors.grey,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMetadata(NewsModel item) {
    return Row(
      children: [
        const Icon(
          Icons.calendar_today_rounded,
          size: 14,
          color: AppColor.accentGold,
        ),
        const SizedBox(width: 6),
        Text(
          item.date,
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(width: 20),
        const Icon(Icons.remove_red_eye_rounded, size: 16, color: Colors.grey),
        const SizedBox(width: 6),
        Text(
          '${item.views} views',
          style: const TextStyle(color: Colors.grey, fontSize: 12),
        ),
      ],
    );
  }

  Widget _buildSwipeGallery(BuildContext context, NewsModel item, bool isDark) {
    final List<String> onlyImages = item.images.where((url) {
      return !url.toLowerCase().contains('youtube.com') &&
          !url.toLowerCase().contains('youtu.be');
    }).toList();
    if (onlyImages.length <= 1) return const SizedBox.shrink();
    final galleryList = onlyImages.skip(1).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Icon(
              Icons.photo_library_rounded,
              color: AppColor.accentGold,
              size: 20,
            ),
            SizedBox(width: 8),
            Text(
              "IMAGE GALLERY",
              style: TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 14,
                letterSpacing: 1.0,
              ),
            ),
          ],
        ),
        const SizedBox(height: 15),
        SizedBox(
          height: 220,
          child: PageView.builder(
            controller: _pageController,
            itemCount: galleryList.length,
            onPageChanged: (i) => setState(() => currentPage = i),
            itemBuilder: (context, index) {
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  image: DecorationImage(
                    image: NetworkImage(galleryList[index]),
                    fit: BoxFit.cover,
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton(VoidCallback onPressed) {
    return Container(
      width: double.infinity,
      height: 55,
      decoration: BoxDecoration(
        gradient: BrandGradient.luxury,
        borderRadius: BorderRadius.circular(16),
      ),
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: const Icon(Icons.public_rounded, color: AppColor.lightGold),
        label: const Text(
          "READ FULL ARTICLE",
          style: TextStyle(
            color: AppColor.lightGold,
            fontWeight: FontWeight.bold,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
        ),
      ),
    );
  }
}
