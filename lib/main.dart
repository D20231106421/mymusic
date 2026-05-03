import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MyMusicApp());
}

class MyMusicApp extends StatelessWidget {
  const MyMusicApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Music',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF8E949B),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF111315),
        useMaterial3: true,
      ),
      home: const FavoriteMusicPage(),
    );
  }
}

class FavoriteSong {
  const FavoriteSong({
    required this.title,
    required this.artist,
    required this.coverAsset,
    required this.youtubeUrl,
  });

  final String title;
  final String artist;
  final String coverAsset;
  final String youtubeUrl;
}

const songs = [
  FavoriteSong(
    title: 'How Did They Know',
    artist: 'Kilu',
    coverAsset: 'assets/covers/Kilu.png',
    youtubeUrl:
        'https://youtu.be/4Xggoc7ABmU?si=SMvZkO60a0X9mjCC',
  ),
  FavoriteSong(
    title: 'Waste Of Time',
    artist: 'Oh Well',
    coverAsset: 'assets/covers/Well.jfif',
    youtubeUrl:
        'https://youtu.be/m5MK_Cew2Bc?si=Z4ZS1hHPgvPg8eia',
  ),
  FavoriteSong(
    title: 'Swim',
    artist: 'Chase Atlantic',
    coverAsset: 'assets/covers/Swim.jpg',
    youtubeUrl:
        'https://youtu.be/mC9v5FaLt84?si=QrzVe8uUkCF9K6nk',
  ),
  FavoriteSong(
    title: 'Dazed In Time',
    artist: 'Eemrun Feat Lucidrari',
    coverAsset: 'assets/covers/Dazed.jpg',
    youtubeUrl:
        'https://youtu.be/P3p12CBQCVU?si=R_pIksequ-QdwV4g',
  ),
  FavoriteSong(
    title: 'Aku Bukan Narsisis',
    artist: 'Hazama',
    coverAsset: 'assets/covers/Narsisis.jpg',
    youtubeUrl:
        'https://youtu.be/G20SDVTIHi4?si=oJ01TboyBjP7J6H3',
  ),
  FavoriteSong(
    title: 'Kecewa',
    artist: 'Tuah Adzmi',
    coverAsset: 'assets/covers/Kecewa.jpg',
    youtubeUrl:
        'https://youtu.be/cMuSckx4v-Q?si=Mq9cCxmDtJzR4J0l',
  ),
];

class FavoriteMusicPage extends StatelessWidget {
  const FavoriteMusicPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _Header(),
              const SizedBox(height: 24),
              Expanded(
                child: GridView.builder(
                  itemCount: songs.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 14,
                    crossAxisSpacing: 14,
                    childAspectRatio: 0.73,
                  ),
                  itemBuilder: (context, index) {
                    return SongCard(song: songs[index]);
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

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: const Color(0xFF252A2E),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: const Color(0xFF3A4046)),
          ),
          child: const Icon(
            Icons.library_music_rounded,
            color: Color(0xFFE6E8EA),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'My Music',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: const Color(0xFFF3F4F5),
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              const Text(
                'Favourite songs collection',
                style: TextStyle(color: Color(0xFF9BA1A6), fontSize: 12),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class SongCard extends StatelessWidget {
  const SongCard({required this.song, super.key});

  final FavoriteSong song;

  Future<void> _openYoutube(BuildContext context) async {
    final uri = Uri.parse(song.youtubeUrl);
    final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);

    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not open ${song.title} on YouTube')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: () => _openYoutube(context),
        child: Ink(
          decoration: BoxDecoration(
            color: const Color(0xFF1A1D20),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: const Color(0xFF2F353A)),
            boxShadow: const [
              BoxShadow(
                color: Color(0x33000000),
                blurRadius: 14,
                offset: Offset(0, 8),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Image.asset(
                    song.coverAsset,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        song.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Color(0xFFF3F4F5),
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        song.artist,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Color(0xFFAEB4BA),
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
