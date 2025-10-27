import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/app_export.dart';
import '../../theme/app_theme.dart';
import './widgets/language_selector_modal.dart';
import './widgets/panorama_viewer.dart';
import './widgets/tour_control_bar.dart';
import './widgets/tour_top_controls.dart';
import './widgets/tour_transcript_panel.dart';

class TourPlayerScreen extends StatefulWidget {
  const TourPlayerScreen({super.key});

  @override
  State<TourPlayerScreen> createState() => _TourPlayerScreenState();
}

class _TourPlayerScreenState extends State<TourPlayerScreen>
    with TickerProviderStateMixin {
  bool _isPlaying = false;
  bool _showTranscript = false;
  bool _showHotspots = true;
  bool _isFullscreen = false;
  bool _isDownloaded = false;
  bool _isDownloading = false;
  double _audioProgress = 0.0;
  String _selectedLanguage = 'en';
  String _currentGuideName = 'Lama Tenzin';

  late AnimationController _controlsAnimationController;
  late Animation<double> _controlsOpacity;

  // Mock data for the tour
  final List<Map<String, dynamic>> _tourData = [
    {
      "id": 1,
      "monasteryName": "Rumtek Monastery",
      "panoramaUrl":
          "https://images.unsplash.com/photo-1724650117160-7f91ec25618b",
      "semanticLabel":
          "Interior view of Rumtek Monastery main hall with ornate Buddhist decorations, golden statues, colorful prayer flags, and traditional Tibetan architecture",
      "audioGuides": [
        {
          "language": "en",
          "guideName": "Lama Tenzin",
          "duration": 480.0,
          "transcript":
              "Welcome to Rumtek Monastery, one of the most significant Buddhist monasteries in Sikkim. Built in the 1960s, this monastery serves as the seat of the Karmapa, the head of the Karma Kagyu lineage of Tibetan Buddhism. The main hall you see before you houses precious artifacts and sacred texts that have been preserved for centuries. The golden Buddha statue at the center represents Shakyamuni Buddha, the historical Buddha who founded Buddhism over 2,500 years ago.",
          "segments": [
            {
              "startTime": 0.0,
              "endTime": 30.0,
              "text":
                  "Welcome to Rumtek Monastery, one of the most significant Buddhist monasteries in Sikkim."
            },
            {
              "startTime": 30.0,
              "endTime": 90.0,
              "text":
                  "Built in the 1960s, this monastery serves as the seat of the Karmapa, the head of the Karma Kagyu lineage of Tibetan Buddhism."
            },
            {
              "startTime": 90.0,
              "endTime": 150.0,
              "text":
                  "The main hall you see before you houses precious artifacts and sacred texts that have been preserved for centuries."
            },
            {
              "startTime": 150.0,
              "endTime": 210.0,
              "text":
                  "The golden Buddha statue at the center represents Shakyamuni Buddha, the historical Buddha who founded Buddhism over 2,500 years ago."
            }
          ]
        },
        {
          "language": "hi",
          "guideName": "पंडित राज कुमार",
          "duration": 495.0,
          "transcript":
              "रुमटेक मठ में आपका स्वागत है, जो सिक्किम के सबसे महत्वपूर्ण बौद्ध मठों में से एक है। 1960 के दशक में निर्मित, यह मठ कर्मापा की गद्दी है।",
          "segments": [
            {
              "startTime": 0.0,
              "endTime": 35.0,
              "text":
                  "रुमटेक मठ में आपका स्वागत है, जो सिक्किम के सबसे महत्वपूर्ण बौद्ध मठों में से एक है।"
            }
          ]
        },
        {
          "language": "ne",
          "guideName": "लामा पेम्बा",
          "duration": 510.0,
          "transcript":
              "रुमटेक गुम्बामा तपाईंलाई स्वागत छ, जुन सिक्किमका सबैभन्दा महत्वपूर्ण बौद्ध गुम्बाहरू मध्ये एक हो।",
          "segments": [
            {
              "startTime": 0.0,
              "endTime": 40.0,
              "text":
                  "रुमटेक गुम्बामा तपाईंलाई स्वागत छ, जुन सिक्किमका सबैभन्दा महत्वपूर्ण बौद्ध गुम्बाहरू मध्ये एक हो।"
            }
          ]
        }
      ],
      "hotspots": [
        {
          "id": 1,
          "x": 0.3,
          "y": 0.4,
          "title": "Golden Buddha Statue",
          "description":
              "The main Buddha statue representing Shakyamuni Buddha, crafted with traditional Tibetan techniques.",
          "type": "statue"
        },
        {
          "id": 2,
          "x": 0.7,
          "y": 0.3,
          "title": "Prayer Wheels",
          "description":
              "Sacred prayer wheels containing mantras that devotees spin while circumambulating.",
          "type": "temple"
        },
        {
          "id": 3,
          "x": 0.5,
          "y": 0.6,
          "title": "Thangka Paintings",
          "description":
              "Traditional Tibetan Buddhist paintings depicting various deities and spiritual teachings.",
          "type": "painting"
        },
        {
          "id": 4,
          "x": 0.2,
          "y": 0.7,
          "title": "Ancient Manuscripts",
          "description":
              "Precious Buddhist texts and scriptures preserved in the monastery library.",
          "type": "manuscript"
        }
      ]
    }
  ];

  final List<Map<String, String>> _availableLanguages = [
    {"code": "en", "name": "English", "nativeName": "English"},
    {"code": "hi", "name": "Hindi", "nativeName": "हिन्दी"},
    {"code": "ne", "name": "Nepali", "nativeName": "नेपाली"},
  ];

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _startAudioSimulation();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }

  @override
  void dispose() {
    _controlsAnimationController.dispose();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.dispose();
  }

  void _initializeAnimations() {
    _controlsAnimationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _controlsOpacity = Tween<double>(
      begin: 1.0,
      end: 0.0,
    ).animate(CurvedAnimation(
      parent: _controlsAnimationController,
      curve: Curves.easeInOut,
    ));
  }

  void _startAudioSimulation() {
    // Simulate audio playback progress
    if (_isPlaying) {
      Future.delayed(const Duration(milliseconds: 100), () {
        if (mounted && _isPlaying) {
          setState(() {
            _audioProgress += 0.002;
            if (_audioProgress >= 1.0) {
              _audioProgress = 0.0;
              _isPlaying = false;
            }
          });
          _startAudioSimulation();
        }
      });
    }
  }

  Map<String, dynamic> _getCurrentAudioGuide() {
    final tourData = _tourData.first;
    final audioGuides = tourData['audioGuides'] as List;
    return audioGuides.firstWhere(
      (guide) => guide['language'] == _selectedLanguage,
      orElse: () => audioGuides.first,
    );
  }

  void _togglePlayPause() {
    setState(() {
      _isPlaying = !_isPlaying;
    });
    if (_isPlaying) {
      _startAudioSimulation();
    }
  }

  void _toggleTranscript() {
    setState(() {
      _showTranscript = !_showTranscript;
    });
  }

  void _toggleHotspots() {
    setState(() {
      _showHotspots = !_showHotspots;
    });
  }

  void _toggleFullscreen() {
    setState(() {
      _isFullscreen = !_isFullscreen;
    });

    if (_isFullscreen) {
      _controlsAnimationController.forward();
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);
    } else {
      _controlsAnimationController.reverse();
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    }
  }

  void _exitTour() {
    Navigator.pop(context);
  }

  void _downloadTour() {
    if (_isDownloaded || _isDownloading) return;

    setState(() {
      _isDownloading = true;
    });

    // Simulate download process
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _isDownloading = false;
          _isDownloaded = true;
        });
      }
    });
  }

  void _shareTour() {
    // Implement share functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Tour link copied to clipboard'),
        backgroundColor: AppTheme.lightTheme.colorScheme.primary,
      ),
    );
  }

  void _selectLanguage() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => LanguageSelectorModal(
        selectedLanguage: _selectedLanguage,
        availableLanguages: _availableLanguages,
        onLanguageSelected: (language) {
          setState(() {
            _selectedLanguage = language;
            final audioGuide = _getCurrentAudioGuide();
            _currentGuideName = audioGuide['guideName'] as String;
            _audioProgress = 0.0;
            _isPlaying = false;
          });
        },
      ),
    );
  }

  void _onHotspotTap(String title, String description, String type) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          title,
          style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        content: Text(
          description,
          style: AppTheme.lightTheme.textTheme.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tourData = _tourData.first;
    final currentAudioGuide = _getCurrentAudioGuide();
    final currentPosition =
        _audioProgress * (currentAudioGuide['duration'] as double);

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // 360° Panorama viewer
          PanoramaViewer(
            imageUrl: tourData['panoramaUrl'] as String,
            hotspots: tourData['hotspots'] as List<Map<String, dynamic>>,
            showHotspots: _showHotspots,
            onHotspotTap: _onHotspotTap,
          ),

          // Top controls
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: AnimatedBuilder(
              animation: _controlsOpacity,
              builder: (context, child) {
                return Opacity(
                  opacity: 1.0 - _controlsOpacity.value,
                  child: TourTopControls(
                    monasteryName: tourData['monasteryName'] as String,
                    onClose: _exitTour,
                    onDownload: _downloadTour,
                    onShare: _shareTour,
                    onFullscreen: _toggleFullscreen,
                    isFullscreen: _isFullscreen,
                    isDownloaded: _isDownloaded,
                    isDownloading: _isDownloading,
                  ),
                );
              },
            ),
          ),

          // Bottom control bar
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: AnimatedBuilder(
              animation: _controlsOpacity,
              builder: (context, child) {
                return Opacity(
                  opacity: 1.0 - _controlsOpacity.value,
                  child: TourControlBar(
                    isPlaying: _isPlaying,
                    showTranscript: _showTranscript,
                    showHotspots: _showHotspots,
                    onPlayPause: _togglePlayPause,
                    onTranscriptToggle: _toggleTranscript,
                    onHotspotsToggle: _toggleHotspots,
                    onExit: _exitTour,
                    audioProgress: _audioProgress,
                    currentGuideName: _currentGuideName,
                    selectedLanguage: _availableLanguages.firstWhere(
                      (lang) => lang['code'] == _selectedLanguage,
                    )['name']!,
                    onLanguageSelect: _selectLanguage,
                  ),
                );
              },
            ),
          ),

          // Transcript panel
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: TourTranscriptPanel(
              isVisible: _showTranscript,
              transcript: currentAudioGuide['transcript'] as String,
              currentPosition: currentPosition,
              transcriptSegments:
                  currentAudioGuide['segments'] as List<Map<String, dynamic>>,
              onClose: _toggleTranscript,
            ),
          ),

          // Tap to show/hide controls in fullscreen
          if (_isFullscreen)
            Positioned.fill(
              child: GestureDetector(
                onTap: () {
                  if (_controlsOpacity.value > 0.5) {
                    _controlsAnimationController.reverse();
                  } else {
                    _controlsAnimationController.forward();
                  }
                },
                child: Container(
                  color: Colors.transparent,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
