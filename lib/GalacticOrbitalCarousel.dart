import 'package:flutter/material.dart';
import 'dart:math';

class GalacticOrbitalCarousel extends StatefulWidget {
  @override
  _GalacticOrbitalCarouselState createState() => _GalacticOrbitalCarouselState();
}

class _GalacticOrbitalCarouselState extends State<GalacticOrbitalCarousel>
    with SingleTickerProviderStateMixin {
  final PageController _pageController = PageController(viewportFraction: 0.6);
  final List<int> _items = List.generate(8, (i) => i);
  double _currentPage = 0.0;
  late AnimationController _orbitController;

  @override
  void initState() {
    super.initState();
    _pageController.addListener(() {
      setState(() {
        _currentPage = _pageController.page!;
      });
    });

    _orbitController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 20),
    )..repeat();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _orbitController.dispose();
    super.dispose();
  }

  Widget _buildOrbitingElements(int index, double cardAngle) {
    final double normalizedPosition = (_currentPage - index);
    final bool isCenter = normalizedPosition.abs() < 0.3;

    return AnimatedBuilder(
      animation: _orbitController,
      builder: (context, child) {
        final orbitAngle = _orbitController.value * 2 * pi;
        final orbitDistance = isCenter ? 80.0 : 60.0;

        return Stack(
          children: [
            // Orbiting small circles
            for (int i = 0; i < 3; i++)
              Positioned(
                left: cos(orbitAngle + i * 2 * pi / 3) * orbitDistance + 100,
                top: sin(orbitAngle + i * 2 * pi / 3) * orbitDistance + 100,
                child: Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: _getOrbitColor(index, i),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: _getOrbitColor(index, i).withOpacity(0.8),
                        blurRadius: 10,
                        spreadRadius: 2,
                      )
                    ],
                  ),
                ),
              ),

            // Center glow
            if (isCenter)
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        _getCardColor(index).withOpacity(0.4),
                        Colors.transparent,
                      ],
                      stops: [0.1, 0.8],
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _buildCarouselItem(int index) {
    final double distance = (_currentPage - index);
    final double scale = 1 - (distance.abs() * 0.15);
    final double angle = distance * 0.5;
    final double opacity = (1 - distance.abs()).clamp(0.4, 1.0);
    final bool isCenter = distance.abs() < 0.3;
    final double elevation = isCenter ? 30.0 : 10.0;

    return Transform(
      alignment: Alignment.center,
      transform: Matrix4.identity()
        ..setEntry(3, 2, 0.003)
        ..rotateY(angle),
      child: Opacity(
        opacity: opacity,
        child: Transform.scale(
          scale: scale,
          child: Container(
            margin: EdgeInsets.symmetric(vertical: isCenter ? 20 : 50),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: _getCardColor(index).withOpacity(0.5),
                  blurRadius: elevation,
                  spreadRadius: isCenter ? 10 : 5,
                )
              ],
            ),
            child: Stack(
              children: [
                // Main card
                Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        _getCardColor(index),
                        _getCardColor(index).withOpacity(0.7),
                        _getCardColor(index).withOpacity(0.3),
                      ],
                      stops: [0.1, 0.6, 1.0],
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      _getIcon(index),
                      size: 50,
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                ),

                // Orbiting elements
                _buildOrbitingElements(index, angle),

                // Center button
                if (isCenter)
                  Positioned.fill(
                    child: Center(
                      child: Transform.translate(
                        offset: Offset(0, 30),
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: _getCardColor(index),
                            shape: CircleBorder(),
                            padding: EdgeInsets.all(16),
                          ),
                          child: Icon(Icons.explore, size: 24),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _getCardColor(int index) {
    final colors = [
      Color(0xFF6E45E2),
      Color(0xFF88D3CE),
      Color(0xFFF05F57),
      Color(0xFFFAAE56),
      Color(0xFF9D50BB),
      Color(0xFF4776E6),
      Color(0xFF26D0CE),
      Color(0xFFFF758C),
    ];
    return colors[index % colors.length];
  }

  Color _getOrbitColor(int cardIndex, int orbitIndex) {
    final colors = [
      [Colors.cyanAccent, Colors.pinkAccent, Colors.yellowAccent],
      [Colors.purpleAccent, Colors.greenAccent, Colors.blueAccent],
      [Colors.redAccent, Colors.orangeAccent, Colors.purpleAccent],
      [Colors.yellow, Colors.cyan, Colors.pink],
      [Colors.blueAccent, Colors.redAccent, Colors.greenAccent],
      [Colors.tealAccent, Colors.amberAccent, Colors.deepPurpleAccent],
      [Colors.lightGreenAccent, Colors.pinkAccent, Colors.blueAccent],
      [Colors.orangeAccent, Colors.cyanAccent, Colors.purpleAccent],
    ];
    return colors[cardIndex % colors.length][orbitIndex % 3];
  }

  IconData _getIcon(int index) {
    final icons = [
      Icons.rocket,
      Icons.auto_awesome,
      Icons.star,
      Icons.lightbulb,
      Icons.bolt,
      Icons.explore,
      Icons.videogame_asset,
      Icons.music_note,
    ];
    return icons[index % icons.length];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0F0F1E),
      body: Stack(
        children: [
          // Background
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF1A103D),
                    Color(0xFF0A0E28),
                  ],
                ),
              ),
            ),
          ),

          // Content
          Column(
            children: [
              SizedBox(height: 80),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Text(
                  "ORBITAL NAVIGATOR",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Text(
                  "Explore the galaxy of possibilities",
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 16,
                  ),
                ),
              ),
              SizedBox(height: 40),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _items.length,
                  physics: BouncingScrollPhysics(),
                  itemBuilder: (context, index) => _buildCarouselItem(index),
                ),
              ),
              SizedBox(height: 60),
            ],
          ),
        ],
      ),
    );
  }
}