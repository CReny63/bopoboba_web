
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static const Color coffeeBrown = Color(0xFFD2B48C); // light coffee brown

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BOPO Boba',
      theme: ThemeData(
        colorScheme: ColorScheme.light(
          primary: coffeeBrown,
          onPrimary: Colors.white,
          background: Colors.white,
        ),
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: coffeeBrown,
          foregroundColor: Colors.white,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: coffeeBrown,
            foregroundColor: Colors.white,
          ),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final VideoPlayerController _videoController;
  bool _videoReady = false;
  static const subscribeUrl = 'https://buy.stripe.com/test_bJe00k5UoaQIfFB3l808g00';

  @override
  void initState() {
    super.initState();
    // Ensure asset name matches pubspec (bopo.mp4)
    _videoController = VideoPlayerController.asset('assets/bopo.mp4');
    _videoController.initialize().then((_) {
      _videoController
        ..setLooping(true)
        ..play();
      setState(() => _videoReady = true);
    }).catchError((e) {
      debugPrint('Video load error: $e');
    });
  }

  @override
  void dispose() {
    _videoController.dispose();
    super.dispose();
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('BOPO'),
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset('assets/capy_boba_square.png'),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.attach_money),
            onPressed: () => _launchUrl(subscribeUrl),
            tooltip: 'Free 14-day trial',
          ),
        ],
      ),
      body: Column(
        children: [
          // Hero - flexible to avoid overflow
          Expanded(
            flex: 4,
            child: Stack(
              fit: StackFit.expand,
              children: [
             if (_videoReady)
  Padding(
    padding: const EdgeInsets.only(top: 100), // ← push the video down 20px
    child: FittedBox(
      fit: BoxFit.cover,
      child: SizedBox(
        width: _videoController.value.size.width,
        height: _videoController.value.size.height,
        child: VideoPlayer(_videoController),
      ),
    ),
  )

                else
                  Container(color: theme.colorScheme.primary),
                Container(color: Colors.black45),
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(5),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          'Drive Foot Traffic to Your Boba Shop',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'BOPO rewards customers with mystery boxes and collectible Capybara stickers for each visit, turning new patrons into loyal fans.',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 20),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ElevatedButton.icon(
  onPressed: () => _launchUrl(
    'https://apps.apple.com/us/app/bopo-boba/id6748178556'
  ),
  icon: const Icon(Icons.download),
  label: const Text('Get the Free App'),
),

                            const SizedBox(width: 8),
                            ElevatedButton.icon(
                              onPressed: () => _launchUrl(subscribeUrl),
                              icon: const Icon(Icons.attach_money),
                              label: const Text('Free 14-day trial'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Content scrollable
          Expanded(
            flex: 6,
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    'Key Features',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 16,
                    runSpacing: 16,
                    children: const [
                      _FeatureCard(
                        icon: Icons.analytics,
                        title: 'Real-Time Analytics',
                        description: 'Monitor unique visits and customer behavior in your live merchant portal.',
                      ),
                      _FeatureCard(
                        icon: Icons.card_giftcard,
                        title: 'Customer Rewards',
                        description: 'Incentivize repeat business with mystery boxes and collectible stickers.',
                      ),
                      _FeatureCard(
                        icon: Icons.campaign,
                        title: 'Promotional Tools',
                        description: 'The BOPO app recommends your store to nearby users and incentivizes visits with location-based in-app rewards.',
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'About BOPO',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'BOPO is a mobile platform that drives new and repeat foot traffic to local boba shops by rewarding customers with mystery boxes and collectible Capybara stickers every time they visit. Customers discover BOPO through in-app referrals, in-store signage, and social media, and enjoy the free consumer app to find nearby shops and earn rewards. Shop owners subscribe for \$9.99/month to our hosted merchant portal, where they access real-time visit tracking, customer insights, and promotional tools to grow their business.',
                    style: TextStyle(fontSize: 14, height: 1.5),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: () => _launchUrl(subscribeUrl),
                    icon: const Icon(Icons.attach_money),
                    label: const Text('Free 14-day trial'),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    '© 2025 BOPO, Inc. — bopoboba.com',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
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

class _FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 180,
      child: Column(
        children: [
          Icon(icon, size: 64, color: Theme.of(context).colorScheme.primary),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6),
          Text(
            description,
            style: const TextStyle(fontSize: 12, height: 1.4),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
