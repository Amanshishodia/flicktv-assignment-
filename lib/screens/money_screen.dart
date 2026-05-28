import 'package:flutter/material.dart';
import 'dart:math';

import '../widgets/add_money_button.dart';
import '../widgets/circle_icon_button.dart';
import '../widgets/claim_gift_card.dart';
import '../widgets/confetti_painter.dart';
import '../widgets/dot_pattern_painter.dart';
import '../widgets/feature_card.dart';
import '../widgets/wallet.dart';


class MoneyScreen extends StatefulWidget {
  const MoneyScreen({super.key});

  @override
  State<MoneyScreen> createState() => _MoneyScreenState();
}

class _MoneyScreenState extends State<MoneyScreen>
    with TickerProviderStateMixin {
  // Key to locate the wallet widget on screen so we can position confetti around it
  final GlobalKey _walletKey = GlobalKey();

  late AnimationController _walletController;
  late AnimationController _textController;
  late AnimationController _moneyTextController;
  late AnimationController _cardsController;
  late AnimationController _bottomController;
  late AnimationController _dotFadeController;
  late AnimationController _confettiController;
  late AnimationController _walletBounceController;
  late AnimationController _bgController;

  late Animation<double> _walletScale;
  late Animation<double> _walletRotation;
  late Animation<double> _walletOpacity;

  late Animation<double> _textOpacity;
  late Animation<Offset> _textSlide;

  late Animation<double> _moneyTextOpacity;
  late Animation<Offset> _moneyTextSlide;

  late Animation<double> _card1Opacity;
  late Animation<Offset> _card1Slide;
  late Animation<double> _card2Opacity;
  late Animation<Offset> _card2Slide;
  late Animation<double> _card3Opacity;
  late Animation<Offset> _card3Slide;

  late Animation<double> _bottomOpacity;
  late Animation<Offset> _bottomSlide;

  late Animation<double> _dotFade;

  late Animation<double> _walletBounceScale;
  late Animation<double> _walletBounceRotation;

  late Animation<double> _bgAnimation;

  final List<ConfettiPiece> _confettiPieces = [];
  final Random _random = Random();
  bool _showConfetti = false;

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _startEntryAnimations();
  }

  void _setupAnimations() {
    // Slower dot fade
    _dotFadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _dotFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _dotFadeController, curve: Curves.easeIn),
    );

    // Slower wallet entrance animation
    _walletController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    );
    _walletScale = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: 1.2), weight: 60),
      TweenSequenceItem(tween: Tween(begin: 1.2, end: 0.9), weight: 20),
      TweenSequenceItem(tween: Tween(begin: 0.9, end: 1.0), weight: 20),
    ]).animate(CurvedAnimation(
      parent: _walletController,
      curve: Curves.easeOut,
    ));
    _walletRotation = Tween<double>(begin: -0.3, end: 0.0).animate(
      CurvedAnimation(parent: _walletController, curve: Curves.elasticOut),
    );
    _walletOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _walletController,
        curve: const Interval(0.0, 0.3, curve: Curves.easeIn),
      ),
    );

    // When wallet animation completes, show the triangle confetti around it
    _walletController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _onWalletArrived();
      }
    });

    // Slower text fade/slide
    _textController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _textOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _textController, curve: Curves.easeIn),
    );
    _textSlide = Tween<Offset>(begin: const Offset(0, 0.4), end: Offset.zero)
        .animate(
      CurvedAnimation(parent: _textController, curve: Curves.easeOutCubic),
    );

    // Slower MONEY text animation
    _moneyTextController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _moneyTextOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _moneyTextController, curve: Curves.easeIn),
    );
    _moneyTextSlide =
        Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
          CurvedAnimation(
              parent: _moneyTextController, curve: Curves.easeOutCubic),
        );

    // Slower cards entrance
    _cardsController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    );
    _card1Opacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _cardsController,
        curve: const Interval(0.0, 0.45, curve: Curves.easeIn),
      ),
    );
    _card1Slide =
        Tween<Offset>(begin: const Offset(0, 0.5), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _cardsController,
            curve: const Interval(0.0, 0.45, curve: Curves.easeOutCubic),
          ),
        );
    _card2Opacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _cardsController,
        curve: const Interval(0.25, 0.7, curve: Curves.easeIn),
      ),
    );
    _card2Slide =
        Tween<Offset>(begin: const Offset(0, 0.5), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _cardsController,
            curve: const Interval(0.25, 0.7, curve: Curves.easeOutCubic),
          ),
        );
    _card3Opacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _cardsController,
        curve: const Interval(0.5, 1.0, curve: Curves.easeIn),
      ),
    );
    _card3Slide =
        Tween<Offset>(begin: const Offset(0, 0.5), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _cardsController,
            curve: const Interval(0.5, 1.0, curve: Curves.easeOutCubic),
          ),
        );

    // Slower bottom CTA reveal
    _bottomController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _bottomOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _bottomController, curve: Curves.easeIn),
    );
    _bottomSlide =
        Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
          CurvedAnimation(parent: _bottomController, curve: Curves.easeOutCubic),
        );

    _confettiController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 50),
    )..addListener(_updateConfetti);

    // Slightly slower bounce to feel more pronounced
    _walletBounceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _walletBounceScale = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.7), weight: 20),
      TweenSequenceItem(tween: Tween(begin: 0.7, end: 1.3), weight: 40),
      TweenSequenceItem(tween: Tween(begin: 1.3, end: 0.95), weight: 20),
      TweenSequenceItem(tween: Tween(begin: 0.95, end: 1.0), weight: 20),
    ]).animate(CurvedAnimation(
      parent: _walletBounceController,
      curve: Curves.easeInOut,
    ));
    _walletBounceRotation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: -0.15), weight: 25),
      TweenSequenceItem(tween: Tween(begin: -0.15, end: 0.15), weight: 50),
      TweenSequenceItem(tween: Tween(begin: 0.15, end: 0.0), weight: 25),
    ]).animate(CurvedAnimation(
      parent: _walletBounceController,
      curve: Curves.easeInOut,
    ));

    _bgController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
    _bgAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(_bgController);
  }

  void _startEntryAnimations() async {
    // Start dot fade a bit earlier and make following steps slower
    _dotFadeController.forward();

    await Future.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;
    _walletController.forward();

    await Future.delayed(const Duration(milliseconds: 1200));
    if (!mounted) return;
    _textController.forward();

    await Future.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;
    _moneyTextController.forward();

    await Future.delayed(const Duration(milliseconds: 800));
    if (!mounted) return;
    _cardsController.forward();

    await Future.delayed(const Duration(milliseconds: 1700));
    if (!mounted) return;
    _bottomController.forward();
  }

  void _generateConfetti(Size size) {
    _confettiPieces.clear();
    final colors = [
      Colors.red,
      Colors.blue,
      Colors.green,
      Colors.yellow,
      Colors.pink,
      Colors.cyan,
      Colors.orange,
      Colors.purple,
    ];
    for (int i = 0; i < 80; i++) {
      _confettiPieces.add(ConfettiPiece(
        x: size.width / 2 + _random.nextDouble() * 100 - 50,
        y: size.height * 0.45,
        vx: (_random.nextDouble() - 0.5) * 12,
        vy: -(_random.nextDouble() * 18 + 8),
        rotation: _random.nextDouble() * 2 * pi,
        rotationSpeed: (_random.nextDouble() - 0.5) * 0.3,
        color: colors[_random.nextInt(colors.length)],
        width: _random.nextDouble() * 10 + 6,
        height: _random.nextDouble() * 6 + 3,
      ));
    }
  }

  void _updateConfetti() {
    if (!_showConfetti) return;
    setState(() {
      for (final piece in _confettiPieces) {
        piece.x += piece.vx;
        piece.y += piece.vy;
        piece.vy += 0.5;
        piece.rotation += piece.rotationSpeed;
        piece.vx *= 0.99;
      }
    });
  }

  // Called once wallet animation completes; finds wallet position and emits confetti in a triangle
  void _onWalletArrived() {
    if (!mounted) return;

    // Ensure layout is complete so we can read the RenderBox
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final ctx = _walletKey.currentContext;
      if (ctx == null) return;
      final renderBox = ctx.findRenderObject() as RenderBox?;
      if (renderBox == null || !renderBox.hasSize) return;

      final topLeft = renderBox.localToGlobal(Offset.zero);
      final size = renderBox.size;
      final center = topLeft + Offset(size.width / 2, size.height / 2);

      // Start a small bounce and emit triangle confetti around the wallet
      _walletBounceController.forward(from: 0);
      setState(() {
        _showConfetti = true;
      });
      _generateTriangleConfetti(center, max(size.width, size.height) * 1.6);
      _confettiController.repeat();

      // Stop confetti after a while
      Future.delayed(const Duration(milliseconds: 2800), () {
        if (mounted) {
          _confettiController.stop();
          setState(() => _showConfetti = false);
        }
      });
    });
  }

  // Generate confetti pieces positioned along the edges of a triangle around [center].
  void _generateTriangleConfetti(Offset center, double radius) {
    _confettiPieces.clear();
    // Triangle vertices (equilateral, pointing up)
    final a = center + Offset(0, -radius / 1.2);
    final b = center + Offset(radius * 0.9, radius / 2.2);
    final c = center + Offset(-radius * 0.9, radius / 2.2);

    final colors = [
      Colors.red,
      Colors.blue,
      Colors.green,
      Colors.yellow,
      Colors.pink,
      Colors.cyan,
      Colors.orange,
      Colors.purple,
    ];

    // Place pieces along the three edges
    int piecesPerEdge = 26; // total ~78 pieces
    for (int i = 0; i < piecesPerEdge; i++) {
      double t = i / (piecesPerEdge - 1);
      // edge AB
      final pAB = Offset.lerp(a, b, t)!;
      _confettiPieces.add(ConfettiPiece(
        x: pAB.dx + (_random.nextDouble() - 0.5) * 6,
        y: pAB.dy + (_random.nextDouble() - 0.5) * 6,
        vx: (_random.nextDouble() - 0.5) * 8,
        vy: -(_random.nextDouble() * 10 + 2),
        rotation: _random.nextDouble() * 2 * pi,
        rotationSpeed: (_random.nextDouble() - 0.5) * 0.3,
        color: colors[_random.nextInt(colors.length)],
        width: _random.nextDouble() * 10 + 6,
        height: _random.nextDouble() * 6 + 3,
      ));

      // edge BC
      final pBC = Offset.lerp(b, c, t)!;
      _confettiPieces.add(ConfettiPiece(
        x: pBC.dx + (_random.nextDouble() - 0.5) * 6,
        y: pBC.dy + (_random.nextDouble() - 0.5) * 6,
        vx: (_random.nextDouble() - 0.5) * 8,
        vy: -(_random.nextDouble() * 10 + 2),
        rotation: _random.nextDouble() * 2 * pi,
        rotationSpeed: (_random.nextDouble() - 0.5) * 0.3,
        color: colors[_random.nextInt(colors.length)],
        width: _random.nextDouble() * 10 + 6,
        height: _random.nextDouble() * 6 + 3,
      ));

      // edge CA
      final pCA = Offset.lerp(c, a, t)!;
      _confettiPieces.add(ConfettiPiece(
        x: pCA.dx + (_random.nextDouble() - 0.5) * 6,
        y: pCA.dy + (_random.nextDouble() - 0.5) * 6,
        vx: (_random.nextDouble() - 0.5) * 8,
        vy: -(_random.nextDouble() * 10 + 2),
        rotation: _random.nextDouble() * 2 * pi,
        rotationSpeed: (_random.nextDouble() - 0.5) * 0.3,
        color: colors[_random.nextInt(colors.length)],
        width: _random.nextDouble() * 10 + 6,
        height: _random.nextDouble() * 6 + 3,
      ));
    }
  }

  @override
  void dispose() {
    _walletController.dispose();
    _textController.dispose();
    _moneyTextController.dispose();
    _cardsController.dispose();
    _bottomController.dispose();
    _dotFadeController.dispose();
    _confettiController.dispose();
    _walletBounceController.dispose();
    _bgController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: AnimatedBuilder(
        animation: _bgAnimation,
        builder: (context, child) {
          return Container(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(0, -0.4),
                radius: 1.2,
                colors: [
                  Color.lerp(
                    const Color(0xFF3D3000),
                    const Color(0xFF4A3A00),
                    _bgAnimation.value,
                  )!,
                  const Color(0xFF1A1500),
                  const Color(0xFF0A0A0A),
                ],
                stops: const [0.0, 0.55, 1.0],
              ),
            ),
            child: child,
          );
        },
        child: Stack(
          children: [
            AnimatedBuilder(
              animation: _dotFadeController,
              builder: (context, _) {
                return Opacity(
                  opacity: _dotFade.value,
                  child: CustomPaint(
                    size: MediaQuery.of(context).size,
                    painter: const DotPatternPainter(),
                  ),
                );
              },
            ),
            SafeArea(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CircleIconButton(
                          icon: Icons.arrow_back_ios_new_rounded,
                          onTap: () => Navigator.maybePop(context),
                        ),
                        AnimatedBuilder(
                          animation: _bottomOpacity,
                          builder: (_, __) => Opacity(
                            opacity: _bottomOpacity.value,
                            child: CircleIconButton(
                              icon: Icons.settings_outlined,
                              onTap: () {},
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        children: [
                          AnimatedBuilder(
                            animation: Listenable.merge([
                              _walletController,
                              _walletBounceController,
                            ]),
                            builder: (context, child) {
                              double scale = _walletScale.value;
                              double rotation = _walletRotation.value;
                              if (_walletBounceController.isAnimating ||
                                  _walletBounceController.value > 0) {
                                scale *= _walletBounceScale.value;
                                rotation += _walletBounceRotation.value;
                              }
                              return Opacity(
                                opacity: _walletOpacity.value,
                                child: Transform.scale(
                                  scale: scale,
                                  child: Transform.rotate(
                                    angle: rotation,
                                    child: child,
                                  ),
                                ),
                              );
                            },
                            child: WalletIcon(key: _walletKey),
                          ),
                          const SizedBox(height: 20),
                          FadeTransition(
                            opacity: _textOpacity,
                            child: SlideTransition(
                              position: _textSlide,
                              child: Text(
                                'blinkit',
                                style: TextStyle(
                                  color: Colors.white.withAlpha((0.9 * 255).round()),
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),
                          ),
                          FadeTransition(
                            opacity: _moneyTextOpacity,
                            child: SlideTransition(
                              position: _moneyTextSlide,
                              child: const Text(
                                'MONEY',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 42,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 2,
                                  height: 1.0,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 28),
                          FadeTransition(
                            opacity: _card1Opacity,
                            child: SlideTransition(
                              position: _card1Slide,
                              child: FeatureCard(
                                icon: Icons.payment,
                                iconColor: Colors.white,
                                title: 'Single tap payments',
                                subtitle:
                                'Enjoy seamless payments without the wait for OTPs',
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          FadeTransition(
                            opacity: _card2Opacity,
                            child: SlideTransition(
                              position: _card2Slide,
                              child: FeatureCard(
                                icon: Icons.wifi_tethering,
                                iconColor: Colors.white,
                                title: 'Zero failures',
                                subtitle:
                                'Zero payment failures ensure you never miss an order',
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          FadeTransition(
                            opacity: _card3Opacity,
                            child: SlideTransition(
                              position: _card3Slide,
                              child: FeatureCard(
                                icon: Icons.money,
                                iconColor: Colors.white,
                                title: 'Real-time refunds',
                                subtitle:
                                'No need to wait for refunds. Blinkit Money refunds are instant!',
                              ),
                            ),
                          ),
                          const SizedBox(height: 24),
                          FadeTransition(
                            opacity: _bottomOpacity,
                            child: SlideTransition(
                              position: _bottomSlide,
                              child: AddMoneyButton(
                                onTap: (){},
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          FadeTransition(
                            opacity: _bottomOpacity,
                            child: SlideTransition(
                              position: _bottomSlide,
                              child: const ClaimGiftCard(),
                            ),
                          ),
                          FadeTransition(
                            opacity: _bottomOpacity,
                            child: Padding(
                              padding: const EdgeInsets.only(
                                  top: 24, bottom: 8),
                              child: Text(
                                'Enjoy seamless\none tap payments',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white.withAlpha((0.08 * 255).round()),
                                   fontSize: 28,
                                   fontWeight: FontWeight.w900,
                                   height: 1.1,
                                 ),
                               ),
                             ),
                          ),
                          const SizedBox(height: 16),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (_showConfetti)
              Positioned.fill(
                child: IgnorePointer(
                  child: CustomPaint(
                    painter: ConfettiPainter(pieces: _confettiPieces),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
