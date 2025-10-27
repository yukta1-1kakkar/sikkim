import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/archive_tab.dart';
import './widgets/audio_guide_tab.dart';
import './widgets/language_selector.dart';
import './widgets/monastery_hero_section.dart';
import './widgets/monastery_tab_content.dart';

class MonasteryDetailScreen extends StatefulWidget {
  const MonasteryDetailScreen({super.key});

  @override
  State<MonasteryDetailScreen> createState() => _MonasteryDetailScreenState();
}

class _MonasteryDetailScreenState extends State<MonasteryDetailScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  String _selectedLanguage = 'English';
  bool _isBookmarked = false;

  final List<String> _availableLanguages = ['English', 'Hindi', 'Nepali'];
  final List<String> _tabTitles = ['Overview', 'Audio Guide', 'Archive'];

  // Mock monastery data
  final Map<String, dynamic> _monasteryData = {
    "id": 1,
    "name": "Rumtek Monastery",
    "location": "Gangtok, Sikkim",
    "fullAddress": "Rumtek, East Sikkim, Sikkim 737135, India",
    "coverImage":
        "https://images.unsplash.com/photo-1724650119072-2a2ad32a55d9",
    "coverImageDescription":
        "Majestic Rumtek Monastery perched on a hillside with traditional Tibetan architecture, golden roofs, and prayer flags against mountain backdrop",
    "mapSnapshot":
        "https://images.unsplash.com/photo-1524077299566-46acc67ca528",
    "descriptions": {
      "English":
          "Rumtek Monastery, also known as the Dharmachakra Centre, is one of the most significant monasteries in Sikkim. Built in the 1960s, it serves as the seat of the Karmapa, the head of the Karma Kagyu lineage of Tibetan Buddhism. The monastery is renowned for its stunning architecture, precious relics, and spiritual significance in preserving Tibetan Buddhist traditions.",
      "Hindi":
          "रुमटेक मठ, जिसे धर्मचक्र केंद्र के नाम से भी जाना जाता है, सिक्किम के सबसे महत्वपूर्ण मठों में से एक है। 1960 के दशक में निर्मित, यह कर्मापा की गद्दी है, जो तिब्बती बौद्ध धर्म की कर्मा कग्यू परंपरा के प्रमुख हैं।",
      "Nepali":
          "रुम्टेक गुम्बा, धर्मचक्र केन्द्र भनेर पनि चिनिन्छ, सिक्किमका सबैभन्दा महत्वपूर्ण गुम्बाहरू मध्ये एक हो। १९६० को दशकमा निर्मित, यो कर्मापाको सिट हो।"
    },
    "culturalSignificance": {
      "English":
          "The monastery houses precious artifacts including the Golden Stupa containing relics of the 16th Karmapa, ancient manuscripts, and traditional thangka paintings. It plays a crucial role in preserving and transmitting Tibetan Buddhist culture and philosophy.",
      "Hindi":
          "मठ में 16वें कर्मापा के अवशेषों वाला स्वर्ण स्तूप, प्राचीन पांडुलिपियां और पारंपरिक थंगका चित्र सहित बहुमूल्य कलाकृतियां हैं।",
      "Nepali":
          "गुम्बामा १६औं कर्मापाका अवशेषहरू भएको सुनको स्तुप, पुराना पाण्डुलिपिहरू र परम्परागत थाङ्का चित्रहरू छन्।"
    },
    "visitingHours": {
      "Monday - Friday": "6:00 AM - 6:00 PM",
      "Saturday - Sunday": "6:00 AM - 7:00 PM",
      "Prayer Times": "6:00 AM, 12:00 PM, 6:00 PM"
    }
  };

  // Mock audio guides data
  final List<Map<String, dynamic>> _audioGuides = [
    {
      "id": 1,
      "title": "Introduction to Rumtek Monastery",
      "description":
          "Learn about the history and significance of this sacred Buddhist site, its founding, and its role in preserving Tibetan culture.",
      "duration": "12:45",
      "narrator": "Lama Tenzin Norbu",
      "language": "English",
      "isDownloaded": true,
      "audioUrl": "https://example.com/audio1.mp3"
    },
    {
      "id": 2,
      "title": "Architecture and Sacred Art",
      "description":
          "Explore the intricate details of Tibetan Buddhist architecture, murals, and sacred symbols found throughout the monastery.",
      "duration": "8:30",
      "narrator": "Dr. Sarah Mitchell",
      "language": "English",
      "isDownloaded": false,
      "audioUrl": "https://example.com/audio2.mp3"
    },
    {
      "id": 3,
      "title": "रुमटेक मठ का परिचय",
      "description":
          "इस पवित्र बौद्ध स्थल के इतिहास और महत्व के बारे में जानें, इसकी स्थापना और तिब्बती संस्कृति के संरक्षण में इसकी भूमिका।",
      "duration": "11:20",
      "narrator": "लामा तेनजिन नोर्बू",
      "language": "Hindi",
      "isDownloaded": true,
      "audioUrl": "https://example.com/audio3.mp3"
    },
    {
      "id": 4,
      "title": "रुम्टेक गुम्बाको परिचय",
      "description":
          "यस पवित्र बौद्ध स्थलको इतिहास र महत्वको बारेमा जान्नुहोस्, यसको स्थापना र तिब्बती संस्कृतिको संरक्षणमा यसको भूमिका।",
      "duration": "10:15",
      "narrator": "लामा तेन्जिन नोर्बु",
      "language": "Nepali",
      "isDownloaded": false,
      "audioUrl": "https://example.com/audio4.mp3"
    }
  ];

  // Mock archive items data
  final List<Map<String, dynamic>> _archiveItems = [
    {
      "id": 1,
      "title": "Ancient Tibetan Manuscript",
      "description":
          "A rare 15th-century manuscript containing Buddhist teachings and philosophical texts written in classical Tibetan script.",
      "category": "Manuscripts",
      "date": "15th Century",
      "thumbnail":
          "https://images.unsplash.com/photo-1716513984582-69fb39547399",
      "thumbnailDescription":
          "Ancient Tibetan manuscript with traditional calligraphy on aged parchment showing Buddhist text",
      "fullImage":
          "https://images.unsplash.com/photo-1716513984582-69fb39547399",
      "fullImageDescription":
          "Detailed view of ancient Tibetan manuscript showing intricate Buddhist calligraphy and traditional script"
    },
    {
      "id": 2,
      "title": "Golden Buddha Statue",
      "description":
          "An exquisite 18th-century golden Buddha statue representing Shakyamuni Buddha in meditation pose.",
      "category": "Artifacts",
      "date": "18th Century",
      "thumbnail":
          "https://images.unsplash.com/photo-1485154337376-948afb0de805",
      "thumbnailDescription":
          "Golden Buddha statue in meditation pose with serene expression and traditional robes",
      "fullImage":
          "https://images.unsplash.com/photo-1485154337376-948afb0de805",
      "fullImageDescription":
          "Close-up view of golden Buddha statue showing detailed craftsmanship and peaceful meditation posture"
    },
    {
      "id": 3,
      "title": "Thangka Painting - Tara",
      "description":
          "A beautiful traditional thangka painting depicting Green Tara, the female bodhisattva of compassion and action.",
      "category": "Paintings",
      "date": "19th Century",
      "thumbnail":
          "https://images.unsplash.com/photo-1653849582010-cf2b6c711c98",
      "thumbnailDescription":
          "Traditional thangka painting showing Green Tara with intricate details and vibrant colors",
      "fullImage":
          "https://images.unsplash.com/photo-1653849582010-cf2b6c711c98",
      "fullImageDescription":
          "Full view of thangka painting depicting Green Tara with traditional Buddhist iconography and symbolic elements"
    },
    {
      "id": 4,
      "title": "Prayer Wheel Collection",
      "description":
          "A collection of traditional Tibetan prayer wheels used in Buddhist meditation and prayer practices.",
      "category": "Artifacts",
      "date": "17th-19th Century",
      "thumbnail":
          "https://images.unsplash.com/photo-1634625483539-5615af25d84f",
      "thumbnailDescription":
          "Collection of ornate Tibetan prayer wheels with traditional engravings and metalwork",
      "fullImage":
          "https://images.unsplash.com/photo-1634625483539-5615af25d84f",
      "fullImageDescription":
          "Detailed view of traditional prayer wheels showing intricate Buddhist mantras and decorative metalwork"
    },
    {
      "id": 5,
      "title": "Stone Carved Stupa",
      "description":
          "An ancient stone-carved miniature stupa representing the enlightened mind of Buddha.",
      "category": "Sculptures",
      "date": "16th Century",
      "thumbnail":
          "https://images.unsplash.com/photo-1658069086241-d026d4af2f57",
      "thumbnailDescription":
          "Ancient stone carved stupa with traditional Buddhist architectural elements",
      "fullImage":
          "https://images.unsplash.com/photo-1658069086241-d026d4af2f57",
      "fullImageDescription":
          "Close-up of stone carved stupa showing detailed Buddhist architectural symbolism and craftsmanship"
    },
    {
      "id": 6,
      "title": "Buddhist Sutra Text",
      "description":
          "A collection of Buddhist sutra texts containing the teachings of Buddha transcribed in traditional format.",
      "category": "Texts",
      "date": "14th Century",
      "thumbnail":
          "https://images.unsplash.com/photo-1571928549991-77fcc5d66994",
      "thumbnailDescription":
          "Ancient Buddhist sutra text with traditional script and religious teachings",
      "fullImage":
          "https://images.unsplash.com/photo-1571928549991-77fcc5d66994",
      "fullImageDescription":
          "Detailed view of Buddhist sutra text showing traditional calligraphy and sacred teachings"
    }
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabTitles.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(),
          SliverToBoxAdapter(
            child: Column(
              children: [
                MonasteryHeroSection(
                  monasteryData: _monasteryData,
                  onStartTour: () {
                    Navigator.pushNamed(context, '/360-tour-player-screen');
                  },
                ),
                LanguageSelector(
                  selectedLanguage: _selectedLanguage,
                  onLanguageChanged: (language) {
                    setState(() {
                      _selectedLanguage = language;
                    });
                  },
                  availableLanguages: _availableLanguages,
                ),
                _buildTabBar(),
              ],
            ),
          ),
          SliverFillRemaining(
            child: TabBarView(
              controller: _tabController,
              children: [
                MonasteryTabContent(
                  monasteryData: _monasteryData,
                  selectedLanguage: _selectedLanguage,
                ),
                AudioGuideTab(
                  audioGuides: _audioGuides,
                  selectedLanguage: _selectedLanguage,
                ),
                ArchiveTab(
                  archiveItems: _archiveItems,
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.pushNamed(context, '/360-tour-player-screen');
        },
        backgroundColor: AppTheme.lightTheme.colorScheme.tertiary,
        foregroundColor: AppTheme.lightTheme.colorScheme.onTertiary,
        icon: CustomIconWidget(
          iconName: 'view_in_ar',
          color: AppTheme.lightTheme.colorScheme.onTertiary,
          size: 20,
        ),
        label: Text(
          '360° Tour',
          style: GoogleFonts.inter(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildSliverAppBar() {
    return SliverAppBar(
      expandedHeight: 0,
      floating: true,
      pinned: true,
      backgroundColor:
          AppTheme.lightTheme.colorScheme.surface.withValues(alpha: 0.95),
      foregroundColor: AppTheme.lightTheme.colorScheme.onSurface,
      elevation: 0,
      leading: IconButton(
        onPressed: () => Navigator.pop(context),
        icon: Container(
          padding: EdgeInsets.all(2.w),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: CustomIconWidget(
            iconName: 'arrow_back_ios',
            color: AppTheme.lightTheme.colorScheme.onSurface,
            size: 20,
          ),
        ),
      ),
      title: Text(
        _monasteryData['name'] ?? 'Monastery Detail',
        style: GoogleFonts.inter(
          fontSize: 18.sp,
          fontWeight: FontWeight.w600,
          color: AppTheme.lightTheme.colorScheme.onSurface,
        ),
      ),
      actions: [
        IconButton(
          onPressed: () {
            // Handle share functionality
          },
          icon: Container(
            padding: EdgeInsets.all(2.w),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: CustomIconWidget(
              iconName: 'share',
              color: AppTheme.lightTheme.colorScheme.onSurface,
              size: 20,
            ),
          ),
        ),
        IconButton(
          onPressed: () {
            setState(() {
              _isBookmarked = !_isBookmarked;
            });
          },
          icon: Container(
            padding: EdgeInsets.all(2.w),
            decoration: BoxDecoration(
              color: _isBookmarked
                  ? AppTheme.lightTheme.colorScheme.primary
                      .withValues(alpha: 0.1)
                  : Colors.black.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: CustomIconWidget(
              iconName: _isBookmarked ? 'bookmark' : 'bookmark_border',
              color: _isBookmarked
                  ? AppTheme.lightTheme.colorScheme.primary
                  : AppTheme.lightTheme.colorScheme.onSurface,
              size: 20,
            ),
          ),
        ),
        SizedBox(width: 2.w),
      ],
    );
  }

  Widget _buildTabBar() {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        border: Border(
          bottom: BorderSide(
            color:
                AppTheme.lightTheme.colorScheme.outline.withValues(alpha: 0.1),
            width: 1,
          ),
        ),
      ),
      child: TabBar(
        controller: _tabController,
        indicatorColor: AppTheme.lightTheme.colorScheme.primary,
        indicatorWeight: 2,
        indicatorSize: TabBarIndicatorSize.label,
        labelColor: AppTheme.lightTheme.colorScheme.primary,
        unselectedLabelColor: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
        labelStyle: GoogleFonts.inter(
          fontSize: 14.sp,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: GoogleFonts.inter(
          fontSize: 14.sp,
          fontWeight: FontWeight.w400,
        ),
        labelPadding: EdgeInsets.symmetric(horizontal: 4.w),
        tabs: _tabTitles.map((title) => Tab(text: title)).toList(),
      ),
    );
  }
}
