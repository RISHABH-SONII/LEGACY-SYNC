import 'package:flutter/material.dart';
import 'package:legacy_sync/core/strings/strings.dart';

import '../services/app_service/app_service.dart';

class LegacyCardApp extends StatefulWidget {
  const LegacyCardApp({super.key});

  @override
  LegacyCardAppState createState() => LegacyCardAppState();
}

class LegacyCardAppState extends State<LegacyCardApp>
    with TickerProviderStateMixin {
  late AnimationController _slideController;
  late AnimationController _gridController;
  late AnimationController _cardMoveController;
  late Animation<double> _slideAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _gridSlideAnimation;
  late Animation<double> _gridOpacityAnimation;
  late Animation<double> _cardMoveAnimation;
  late List<AnimationController> _gridItemControllers;
  late List<Animation<double>> _gridItemAnimations;

  bool _showCard = false;
  bool _showCustomization = false;
  int _selectedGradientIndex = 1; // Default to the cyan-pink gradient

  final List<List<Color>> _gradientOptions = [
    [const Color(0xFFFF6B9D), const Color(0xFFC44569)], // Pink to darker pink
    [
      const Color(0xFF00D4AA),
      const Color(0xFFFF6B9D),
    ], // Cyan to pink (default)
    [const Color(0xFFFF9500), const Color(0xFFFF5722)], // Orange to red-orange
    [const Color(0xFFB39DDB), const Color(0xFF7986CB)], // Light purple to blue
    [const Color(0xFF81C784), const Color(0xFF4CAF50)], // Light green to green
    [
      const Color(0xFFFFB74D),
      const Color(0xFFF57C00),
    ], // Light orange to orange
  ];

  @override
  void initState() {
    super.initState();

    // Main card animation
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _slideAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _slideController, curve: Curves.bounceOut),
    );

    _scaleAnimation = Tween<double>(begin: 0.3, end: 1.0).animate(
      CurvedAnimation(parent: _slideController, curve: Curves.elasticOut),
    );

    // Card move up animation for edit mode
    _cardMoveController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _cardMoveAnimation = Tween<double>(
      begin: 0.0,
      end: -0.15, // Move card up by 15% of screen height
    ).animate(
      CurvedAnimation(parent: _cardMoveController, curve: Curves.easeOutBack),
    );

    // Grid animation
    _gridController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _gridSlideAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _gridController, curve: Curves.easeOutCubic),
    );

    _gridOpacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _gridController, curve: Curves.easeInOut),
    );

    // Initialize grid item animations
    _gridItemControllers = List.generate(
      6,
      (index) => AnimationController(
        duration: const Duration(milliseconds: 600),
        vsync: this,
      ),
    );

    _gridItemAnimations =
        _gridItemControllers
            .map(
              (controller) => Tween<double>(begin: 0.0, end: 1.0).animate(
                CurvedAnimation(parent: controller, curve: Curves.bounceOut),
              ),
            )
            .toList();

    // Auto-start the initial animation
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showInitialCard();
    });
  }

  @override
  void dispose() {
    _slideController.dispose();
    _gridController.dispose();
    _cardMoveController.dispose();
    for (var controller in _gridItemControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _showInitialCard() {
    setState(() {
      _showCard = true;
    });
    _slideController.forward();
  }

  void _showCustomizationFungtion() {
    // Move card up and show grid
    setState(() {
      _showCustomization = true;
    });

    // Animate card moving up
    _cardMoveController.forward();

    // Start grid animation
    _gridController.forward();

    // Animate grid items with staggered delay
    for (int i = 0; i < _gridItemControllers.length; i++) {
      Future.delayed(Duration(milliseconds: 100 * i), () {
        if (mounted) {
          _gridItemControllers[i].forward();
        }
      });
    }
  }

  void _hideCustomization() {
    // Reverse all animations
    _cardMoveController.reverse();
    _gridController.reverse();

    // Reset grid items
    for (var controller in _gridItemControllers) {
      controller.reverse();
    }

    // Hide customization after animation
    Future.delayed(const Duration(milliseconds: 400), () {
      if (mounted) {
        setState(() {
          _showCustomization = false;
        });
      }
    });
  }

  void _selectGradient(int index) {
    setState(() {
      _selectedGradientIndex = index;
    });
  }

  Widget _buildLegacyCard({bool isLarge = false}) {
    return Container(
      width: isLarge ? double.infinity : 280,
      height: isLarge ? 200 : 160,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: _gradientOptions[_selectedGradientIndex],
        ),
        boxShadow: [
          BoxShadow(
            color: _gradientOptions[_selectedGradientIndex][0].withValues(
              alpha: 0.3,
            ),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            top: 16,
            left: 16,
            right: 16,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  AppStrings.userArchive
                      .replaceAll("user_name", AppService.userFirstName),
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: isLarge ? 18 : 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (!_showCustomization)
                  GestureDetector(
                    onTap: _showCustomizationFungtion,
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.edit,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Positioned(
            left: 16,
            bottom: isLarge ? 60 : 50,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Wisdom Streak",
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.8),
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "0 Days",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: isLarge ? 32 : 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            left: 16,
            right: 16,
            bottom: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Memories captured",
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.8),
                          fontSize: 12,
                        ),
                      ),
                      const Text(
                        "22",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Legacy started",
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.8),
                          fontSize: 12,
                        ),
                      ),
                      const Text(
                        "07/03",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGradientOption(int index) {
    bool isSelected = index == _selectedGradientIndex;
    return AnimatedBuilder(
      animation: _gridItemAnimations[index],
      builder: (context, child) {
        return Transform.scale(
          scale: _gridItemAnimations[index].value,
          child: GestureDetector(
            onTap: () => _selectGradient(index),
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: _gradientOptions[index],
                ),
                border:
                    isSelected
                        ? Border.all(color: Colors.white, width: 3)
                        : null,
                boxShadow: [
                  BoxShadow(
                    color: _gradientOptions[index][0].withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child:
                  isSelected
                      ? const Icon(Icons.check, color: Colors.white, size: 24)
                      : null,
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1A1A2E), Color(0xFF16213E)],
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              // Main welcome screen
              if (!_showCustomization) ...[
                const Positioned(
                  top: 20,
                  left: 20,
                  child: Icon(Icons.arrow_back, color: Colors.white, size: 24),
                ),
                Column(
                  children: [
                    const SizedBox(height: 80),
                    const Text(
                      "Let's Go!",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40),
                      child: Text(
                        "Welcome ${AppService.userFirstName}. Here's your tracked Legacy card",
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.7),
                          fontSize: 16,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const Spacer(),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40),
                      child: Text(
                        "Crafting your legacy your way.\nNow lets build the app around you.",
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.7),
                          fontSize: 16,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 40),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Container(
                        width: double.infinity,
                        height: 56,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF6C5CE7), Color(0xFFA29BFE)],
                          ),
                          borderRadius: BorderRadius.circular(28),
                        ),
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(28),
                            ),
                          ),
                          child: const Text(
                            "Continue",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ],

              // Animated legacy card
              if (_showCard)
                AnimatedBuilder(
                  animation: Listenable.merge([
                    _slideController,
                    _cardMoveController,
                  ]),
                  builder: (context, child) {
                    double cardPosition =
                        MediaQuery.of(context).size.height * 0.25 +
                        (MediaQuery.of(context).size.height *
                            0.5 *
                            _slideAnimation.value) +
                        (MediaQuery.of(context).size.height *
                            _cardMoveAnimation.value);

                    return Positioned(
                      left: 20,
                      right: 20,
                      top: cardPosition,
                      child: Transform.scale(
                        scale: _scaleAnimation.value,
                        child: _buildLegacyCard(),
                      ),
                    );
                  },
                ),

              // Grid customization overlay
              if (_showCustomization)
                AnimatedBuilder(
                  animation: _gridController,
                  builder: (context, child) {
                    return Positioned(
                      left: 0,
                      right: 0,
                      bottom:
                          -MediaQuery.of(context).size.height *
                          0.5 *
                          _gridSlideAnimation.value,
                      height: MediaQuery.of(context).size.height * 0.5,
                      child: Opacity(
                        opacity: _gridOpacityAnimation.value,
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                const Color(0xFF1A1A2E).withValues(alpha: 0.9),
                                const Color(0xFF16213E),
                              ],
                            ),
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(30),
                              topRight: Radius.circular(30),
                            ),
                          ),
                          child: Column(
                            children: [
                              const SizedBox(height: 20),
                              Container(
                                width: 40,
                                height: 4,
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.3),
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              ),
                              const SizedBox(height: 20),
                              const Text(
                                "Choose your style",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 20),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 30,
                                  ),
                                  child: GridView.builder(
                                    physics: const BouncingScrollPhysics(),
                                    gridDelegate:
                                        const SliverGridDelegateWithFixedCrossAxisCount(
                                          crossAxisCount: 3,
                                          crossAxisSpacing: 20,
                                          mainAxisSpacing: 20,
                                        ),
                                    itemCount: _gradientOptions.length,
                                    itemBuilder: (context, index) {
                                      return _buildGradientOption(index);
                                    },
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(20),
                                child: Container(
                                  width: double.infinity,
                                  height: 56,
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [
                                        Color(0xFF6C5CE7),
                                        Color(0xFFA29BFE),
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(28),
                                  ),
                                  child: ElevatedButton(
                                    onPressed: _hideCustomization,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.transparent,
                                      shadowColor: Colors.transparent,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(28),
                                      ),
                                    ),
                                    child: const Text(
                                      "Done",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}

// // Main app
// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Legacy Card App',
//       theme: ThemeData(primarySwatch: Colors.blue, visualDensity: VisualDensity.adaptivePlatformDensity),
//       home: LegacyCardApp(),
//       debugShowCheckedModeBanner: false,
//     );
//   }
// }

// void main() {
//   runApp(MyApp());
// }
