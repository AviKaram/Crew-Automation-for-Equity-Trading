import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MysticApp());
}

class MysticApp extends StatelessWidget {
  const MysticApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mystic Coach',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF3E6D8),
        textTheme: GoogleFonts.playfairDisplayTextTheme().copyWith(
          bodyMedium: GoogleFonts.poppins(),
          bodySmall: GoogleFonts.poppins(),
          labelLarge: GoogleFonts.poppins(),
        ),
        colorScheme: const ColorScheme.light(
          primary: Color(0xFFC8A26E),
          secondary: Color(0xFF947145),
          surface: Color(0xFFF3E6D8),
          onSurface: Color(0xFF3E2A20),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(
            'https://images.unsplash.com/photo-1487412720507-e7ab37603c6f?auto=format&fit=crop&w=1200&q=80',
          ),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.white.withOpacity(0.92),
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: Text(
            'Jaya Karamchandi',
            style: GoogleFonts.playfairDisplay(
              color: const Color(0xFF3E2A20),
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          centerTitle: true,
        ),
        body: const SafeArea(child: HomeBody()),
        bottomNavigationBar: const MysticBottomNav(selectedIndex: 0),
      ),
    );
  }
}

class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SearchBarWidget(),
                const SizedBox(height: 12),
                const Row(
                  children: [
                    Expanded(
                      child: CategoryCard(
                        title: 'Numerology',
                        subtitle: '',
                        imageUrl:
                            'https://images.unsplash.com/photo-1508387028003-4b4d5f1c2ab0?auto=format&fit=crop&w=900&q=80',
                        onTap: CategoryScreen.numerology,
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: CategoryCard(
                        title: 'Astrology',
                        subtitle: '',
                        imageUrl:
                            'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=900&q=80',
                        onTap: CategoryScreen.astrology,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const SectionHeader(title: 'Most Popular This Week'),
                const SizedBox(height: 8),
                SizedBox(
                  height: 170,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.only(right: 18),
                    itemBuilder: (context, index) => const VideoCard(
                      title: 'New Moon Astrology Session',
                      description: 'Step into the Moon',
                      duration: '18:38',
                      thumbnailUrl:
                          'https://images.unsplash.com/photo-1523906834658-6e24ef2386f9?auto=format&fit=crop&w=1200&q=80',
                    ),
                    separatorBuilder: (_, __) => const SizedBox(width: 12),
                    itemCount: 6,
                  ),
                ),
                const SizedBox(height: 10),
                const AdBanner(),
                const SizedBox(height: 10),
                const SectionHeader(title: 'Continue Watching'),
                const SizedBox(height: 8),
                SizedBox(
                  height: 140,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.only(right: 18),
                    itemBuilder: (context, index) => const EpisodeCard(
                      title: 'Faith & Spiritual Astrology',
                      episode: 'Episode 2',
                      duration: '15:36',
                      progress: 0.45,
                      thumbnailUrl:
                          'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?auto=format&fit=crop&w=1200&q=80',
                    ),
                    separatorBuilder: (_, __) => const SizedBox(width: 12),
                    itemCount: 4,
                  ),
                ),
                const SizedBox(height: 10),
                const AdBanner(),
                const SizedBox(height: 16),
                const SectionHeader(title: 'Recommended for you'),
                const SizedBox(height: 8),
                const Text(
                  'Detailed Regular Horoscope',
                  style: TextStyle(
                    color: Color(0xFF6B4D34),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 150,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.only(right: 18),
                    itemBuilder: (context, index) => const VideoCard(
                      title: 'Lunar Astrology',
                      description: 'Moon Reading',
                      duration: '10:38',
                      thumbnailUrl:
                          'https://images.unsplash.com/photo-1544735716-392fe2489ffa?auto=format&fit=crop&w=1200&q=80',
                    ),
                    separatorBuilder: (_, __) => const SizedBox(width: 12),
                    itemCount: 3,
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class SearchBarWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.brown.withOpacity(0.15)),
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.chevron_left),
            onPressed: () {},
          ),
          const Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'How can I help you?',
                border: InputBorder.none,
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.mic_none_outlined),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}

class CategoryCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String imageUrl;
  final void Function(BuildContext) onTap;

  const CategoryCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onTap(context),
      child: Container(
        height: 140,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          image: DecorationImage(
            image: NetworkImage(imageUrl),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.black.withOpacity(0.25),
                Colors.black.withOpacity(0.05),
              ],
            ),
          ),
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 36,
                    width: 36,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white70,
                    ),
                    child: const Icon(Icons.widgets_outlined,
                        color: Color(0xFF8C5E2D)),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    title,
                    style: GoogleFonts.playfairDisplay(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (subtitle.isNotEmpty)
                    Text(
                      subtitle,
                      style: const TextStyle(color: Colors.white70),
                    ),
                ],
              ),
              Align(
                alignment: Alignment.bottomRight,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white70,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Text('Explore'),
                      Icon(Icons.chevron_right, size: 18),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String title;
  const SectionHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: GoogleFonts.playfairDisplay(
            color: const Color(0xFF6B4D34),
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        const Spacer(),
        const Text(
          'See All',
          style: TextStyle(
            color: Color(0xFF9C7A54),
            fontWeight: FontWeight.w600,
          ),
        ),
        const Icon(Icons.chevron_right, color: Color(0xFF9C7A54)),
      ],
    );
  }
}

class VideoCard extends StatelessWidget {
  final String title;
  final String description;
  final String duration;
  final String thumbnailUrl;

  const VideoCard({
    super.key,
    required this.title,
    required this.description,
    required this.duration,
    required this.thumbnailUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.brown.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(14)),
                child: Image.network(
                  thumbnailUrl,
                  height: 100,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                bottom: 8,
                right: 8,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.play_arrow, color: Colors.white, size: 18),
                      const SizedBox(width: 4),
                      Text(
                        duration,
                        style: const TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF6B4D34),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(color: Colors.brown.shade400),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class EpisodeCard extends StatelessWidget {
  final String title;
  final String episode;
  final String duration;
  final double progress;
  final String thumbnailUrl;

  const EpisodeCard({
    super.key,
    required this.title,
    required this.episode,
    required this.duration,
    required this.progress,
    required this.thumbnailUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.brown.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
            child: Image.network(
              thumbnailUrl,
              height: 90,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Color(0xFF6B4D34),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Text('...',
                        style: TextStyle(color: Color(0xFF6B4D34))),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      episode,
                      style: TextStyle(color: Colors.brown.shade400),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      duration,
                      style: TextStyle(color: Colors.brown.shade400),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: progress,
                  backgroundColor: Colors.brown.withOpacity(0.15),
                  valueColor: const AlwaysStoppedAnimation(Color(0xFFC8A26E)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class AdBanner extends StatelessWidget {
  const AdBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.brown.withOpacity(0.2)),
        color: Colors.white,
      ),
      child: const Center(
        child: Text(
          'AD BANNER HERE',
          style: TextStyle(
            color: Color(0xFF6B4D34),
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class MysticBottomNav extends StatelessWidget {
  final int selectedIndex;
  const MysticBottomNav({super.key, required this.selectedIndex});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: selectedIndex,
      backgroundColor: Colors.white,
      selectedItemColor: const Color(0xFF6B4D34),
      unselectedItemColor: Colors.brown.withOpacity(0.4),
      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'Home'),
        BottomNavigationBarItem(
            icon: Icon(Icons.grid_view_rounded), label: 'Categories'),
        BottomNavigationBarItem(icon: Icon(Icons.bookmark_border), label: 'Saved'),
        BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
      ],
    );
  }
}

class CategoryScreen extends StatelessWidget {
  final String title;
  final List<CategoryItem> items;
  final String bannerImage;

  const CategoryScreen({
    super.key,
    required this.title,
    required this.items,
    required this.bannerImage,
  });

  static void astrology(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => CategoryScreen(
          title: 'Astrology',
          bannerImage:
              'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=900&q=80',
          items: const [
            CategoryItem('Zodiac Signs', Icons.star_rate_outlined),
            CategoryItem('Forecasts', Icons.auto_graph),
            CategoryItem('Birth Chart', Icons.public),
            CategoryItem('Remedies', Icons.favorite_border),
            CategoryItem('Moon Phases', Icons.brightness_2_outlined),
          ],
        ),
      ),
    );
  }

  static void numerology(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => CategoryScreen(
          title: 'Numerology',
          bannerImage:
              'https://images.unsplash.com/photo-1508387028003-4b4d5f1c2ab0?auto=format&fit=crop&w=900&q=80',
          items: const [
            CategoryItem('Wealth & Money', Icons.savings_outlined),
            CategoryItem('Career Numbers', Icons.cases_outlined),
            CategoryItem('Relationships', Icons.favorite_border),
            CategoryItem('Name Correction', Icons.edit_note_outlined),
            CategoryItem('Forecasts', Icons.explore_outlined),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(
            'https://images.unsplash.com/photo-1487412720507-e7ab37603c6f?auto=format&fit=crop&w=1200&q=80',
          ),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.white.withOpacity(0.92),
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded),
            color: const Color(0xFF6B4D34),
            onPressed: () => Navigator.of(context).pop(),
          ),
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: Text(
            title,
            style: GoogleFonts.playfairDisplay(
              color: const Color(0xFF6B4D34),
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          centerTitle: true,
        ),
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Stack(
                    children: [
                      Image.network(
                        bannerImage,
                        height: 150,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                      Positioned(
                        left: 16,
                        bottom: 14,
                        child: Text(
                          title,
                          style: GoogleFonts.playfairDisplay(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: ListView.builder(
                  itemCount: items.length + 1,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                  itemBuilder: (context, index) {
                    if (index == items.length) {
                      return const Padding(
                        padding: EdgeInsets.symmetric(vertical: 12.0),
                        child: AdBanner(),
                      );
                    }
                    final item = items[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.brown.withOpacity(0.12)),
                        ),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: const Color(0xFFF2D6B3),
                            child: Icon(
                              item.icon,
                              color: const Color(0xFF6B4D34),
                            ),
                          ),
                          title: Text(
                            item.title,
                            style: const TextStyle(
                              color: Color(0xFF6B4D34),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          trailing: const Icon(Icons.chevron_right,
                              color: Color(0xFF6B4D34)),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CategoryItem {
  final String title;
  final IconData icon;

  const CategoryItem(this.title, this.icon);
}
