import 'package:esante/pages/accueil.dart';
import 'package:esante/pages/auth/login.dart';
import 'package:flutter/material.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    // Initialisation du contrôleur d'animation
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );

    // Animation de fade-in
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    ));

    // Animation de scale (agrandissement)
    _scaleAnimation = Tween<double>(
      begin: 0.5,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.elasticOut,
    ));

    // Animation de slide-up pour le texte
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));

    // Démarrer l'animation
    _controller.forward();

    // Redirection après 3 secondes
    Future.delayed(const Duration(seconds: 5), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const LoginPage()),
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.only(left: 20, right: 20),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo avec animations fade-in et scale
              FadeTransition(
                opacity: _fadeAnimation,
                child: ScaleTransition(
                  scale: _scaleAnimation,
                  child: Image.asset(
                    'assets/images/logo.png',
                    width: 400,
                    height: 400,
                  ),
                ),
              ),
              const SizedBox(height: 40),
              // Texte avec animation slide-up et fade-in
              SlideTransition(
                position: _slideAnimation,
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: const Text(
                    textAlign: TextAlign.center,
                    'Votre carnet de santé digital simple et accessible a toutes les mamans !',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Inter',
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),
              // Points indicateurs animés
              _AnimatedDots(controller: _controller),
            ],
          ),
        ),
      ),
    );
  }
}

// Widget pour les points indicateurs animés avec effet de chargement
class _AnimatedDots extends StatefulWidget {
  final AnimationController controller;

  const _AnimatedDots({required this.controller});

  @override
  State<_AnimatedDots> createState() => _AnimatedDotsState();
}

class _AnimatedDotsState extends State<_AnimatedDots> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _LoadingDot(index: 0),
        const SizedBox(width: 12),
        _LoadingDot(index: 1),
        const SizedBox(width: 12),
        _LoadingDot(index: 2),
      ],
    );
  }
}

// Widget pour un point de chargement animé
class _LoadingDot extends StatefulWidget {
  final int index;

  const _LoadingDot({required this.index});

  @override
  State<_LoadingDot> createState() => _LoadingDotState();
}

class _LoadingDotState extends State<_LoadingDot>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _colorAnimation;

  @override
  void initState() {
    super.initState();
    // Animation de 3 secondes (1 seconde par point, cycle complet)
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    )..repeat();

    // Créer une animation qui va de 0 à 1 en boucle
    _colorAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.linear,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _colorAnimation,
      builder: (context, child) {
        // Calculer la position dans le cycle pour ce point spécifique
        // Chaque point a un décalage basé sur son index (0, 1/3, 2/3)
        final cyclePosition = (_colorAnimation.value + (widget.index / 3)) % 1.0;
        
        // Le point est actif (vert) pendant ~1/3 du cycle
        // Avec des transitions douces d'allumage/extinction
        double colorValue;
        if (cyclePosition < 0.25) {
          // Phase d'allumage (0 à 0.25)
          colorValue = (cyclePosition / 0.25).clamp(0.0, 1.0);
        } else if (cyclePosition < 0.5) {
          // Phase active maximale (0.25 à 0.5)
          colorValue = 1.0;
        } else if (cyclePosition < 0.75) {
          // Phase d'extinction (0.5 à 0.75)
          colorValue = (1.0 - ((cyclePosition - 0.5) / 0.25)).clamp(0.0, 1.0);
        } else {
          // Phase inactive (0.75 à 1.0)
          colorValue = 0.0;
        }

        // Interpoler entre gris et vert selon la valeur de l'animation
        final color = Color.lerp(
          Colors.grey[400]!,
          const Color(0xFF0A7A33),
          colorValue,
        );

        // Agrandir légèrement le point quand il est actif
        final scale = 1.0 + (colorValue * 0.4);

        return Transform.scale(
          scale: scale,
          child: Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
        );
      },
    );
  }
}
