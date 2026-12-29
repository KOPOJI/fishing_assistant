import 'dart:math' as math;
import 'package:fishing_assistant/core/theme/app_theme.dart';
import 'package:fishing_assistant/l10n/l10n_extension.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

/// Сплэш на время сеяния каталога и прогрева ML-модели.
final class StartupSplashScreen extends StatelessWidget {
  const StartupSplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.bgScreen,
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(gradient: context.colors.splashGradient),
          child: Stack(
            children: [
              // 1. Волны строго вверху по ширине экрана
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: SvgPicture.asset('assets/images/waves.svg'),
              ),

              // 2. Нижний водоем с рыбками строго прижат к низу экрана
              const Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: _AnimatedWaterScene(),
              ),

              // 3. Основной контент поверх фона (по центру/сверху)
              SizedBox(
                width: double.infinity,
                child: // 3. Основной контент поверх фона
                LayoutBuilder(
                  builder: (context, constraints) {
                    // Вычисляем реальную высоту водоема на текущем экране (по ширине / aspectRatio)
                    final waterHeight = constraints.maxWidth / (375 / 160);

                    return Padding(
                      // Резервируем место снизу, чтобы текст загрузки никогда не залез на воду
                      padding: EdgeInsets.only(bottom: waterHeight + 16),
                      child: Column(
                        children: [
                          const SizedBox(height: 12),
                          Icon(
                            Icons.phishing_rounded,
                            size: 45,
                            color: context.colors.iconAccent,
                          ),

                          // Гибкий отступ сверху (1 часть свободного места)
                          const Spacer(flex: 1),

                          SvgPicture.asset('assets/images/aquarium.svg'),
                          Transform.translate(
                            offset: const Offset(0, -30),
                            child: Text.rich(
                              TextSpan(
                                text: 'Fishing ',
                                style: context.typo.screenTitle.copyWith(
                                  color: context.colors.textPrimary,
                                ),
                                children: [
                                  TextSpan(
                                    text: 'Assistant',
                                    style: context.typo.screenTitle.copyWith(
                                      color: context.colors.iconAccent,
                                    ),
                                  ),
                                ],
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),

                          // Гибкий отступ перед спиннером (2 части свободного места — аналог 150px на больших экранах)
                          const Spacer(flex: 2),

                          SizedBox(
                            width: 30,
                            height: 30,
                            child: CircularProgressIndicator(
                              strokeWidth: 3,
                              color: context.colors.iconAccent,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            context.translations.startupPreparing,
                            style: context.typo.body,
                          ),

                          // Небольшой буфер до кромки воды
                          const Spacer(flex: 1),
                        ],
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

/// Анимированная сцена с водой, тремя рыбками и пузырьками
class _AnimatedWaterScene extends StatefulWidget {
  const _AnimatedWaterScene();

  @override
  State<_AnimatedWaterScene> createState() => _AnimatedWaterSceneState();
}

class _AnimatedWaterSceneState extends State<_AnimatedWaterScene>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    // Общий цикл на 14 секунд — плавное сквозное движение
    _controller = AnimationController(
      duration: const Duration(seconds: 14),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, waterChild) {
        final t = _controller.value;

        // Плавное колыхание воды
        final waterWaveY = math.sin(t * 2 * math.pi * 4) * 3.5;

        // Прогресс сквозного проплывания (от 0.0 до 1.0)
        final whiteProgress = (t * 1.2 + 0.15) % 1.0;
        final blueProgress = (t + 0.45) % 1.0;
        final orangeProgress = (t * 1.1 + 0.75) % 1.0;

        // Фазы вертикальных волн для виляния носом
        final whitePhase = t * 2 * math.pi * 6;
        final bluePhase = t * 2 * math.pi * 5;
        final orangePhase = t * 2 * math.pi * 6;

        return Stack(
          alignment: Alignment.bottomCenter,
          clipBehavior: Clip.none,
          children: [
            // 1. Фон воды
            Transform.translate(
              offset: Offset(0, waterWaveY + 4),
              child: Transform.scale(scale: 1.04, child: waterChild),
            ),

            // 2. Всплывающие пузырьки воздуха
            _buildBubble(
              progress: (t * 4) % 1.0,
              xAlign: -0.65,
              maxRise: 135,
              size: 7,
            ),
            _buildBubble(
              progress: (t * 3 + 0.3) % 1.0,
              xAlign: -0.25,
              maxRise: 120,
              size: 5,
            ),
            _buildBubble(
              progress: (t * 5 + 0.7) % 1.0,
              xAlign: 0.15,
              maxRise: 140,
              size: 8,
            ),
            _buildBubble(
              progress: (t * 3 + 0.5) % 1.0,
              xAlign: 0.55,
              maxRise: 115,
              size: 6,
            ),
            _buildBubble(
              progress: (t * 4 + 0.15) % 1.0,
              xAlign: 0.80,
              maxRise: 130,
              size: 5,
            ),

            // 3. Белая рыбка (плывет слева направо)
            _buildSwimmingFish(
              assetPath: 'assets/images/fish_white.svg',
              progress: whiteProgress,
              bottomOffset: 90,
              waveY: math.sin(whitePhase) * 3.5,
              tiltAngle: math.cos(whitePhase) * 0.14,
              width: 34,
              leftToRight: true,
              svgFacesRightByDefault: true,
            ),

            // 4. Синяя рыбка (плывет справа налево)
            _buildSwimmingFish(
              assetPath: 'assets/images/fish_blue.svg',
              progress: blueProgress,
              bottomOffset: 50,
              waveY: math.cos(bluePhase) * 6,
              tiltAngle: -math.sin(bluePhase) * 0.15,
              width: 48,
              leftToRight: false,
              svgFacesRightByDefault: true,
            ),

            // 5. Оранжевая рыбка (плывет справа налево на переднем плане)
            _buildSwimmingFish(
              assetPath: 'assets/images/fish_orange.svg',
              progress: orangeProgress,
              bottomOffset: 25,
              waveY: math.sin(orangePhase) * 6,
              tiltAngle: math.cos(orangePhase) * 0.18,
              width: 56,
              leftToRight: false,
              svgFacesRightByDefault: false,
            ),
          ],
        );
      },
      child: AspectRatio(
        aspectRatio: 375 / 160,
        child: SvgPicture.asset(
          'assets/images/fish_water.svg',
          fit: BoxFit.fill,
        ),
      ),
    );
  }

  /// Рыбка, плавно проплывающая экран насквозь без разворота
  Widget _buildSwimmingFish({
    required String assetPath,
    required double progress,
    required double bottomOffset,
    required double waveY,
    required double tiltAngle,
    required double width,
    required bool leftToRight,
    required bool svgFacesRightByDefault,
  }) {
    // От -1.4 до 1.4, чтобы рыбка полностью уходила за края экрана перед следующим появлением
    final xAlign = leftToRight
        ? -1.4 + (progress * 2.8)
        : 1.4 - (progress * 2.8);

    final shouldFlip = leftToRight != svgFacesRightByDefault;
    final directionalAngle = leftToRight ? -tiltAngle : tiltAngle;

    return Positioned(
      left: 0,
      right: 0,
      bottom: bottomOffset + waveY,
      child: Align(
        alignment: Alignment(xAlign, 0),
        child: Transform.rotate(
          angle: directionalAngle,
          child: Transform.flip(
            flipX: shouldFlip,
            child: SvgPicture.asset(assetPath, width: width),
          ),
        ),
      ),
    );
  }

  /// Всплывающий пузырек с покачиванием и растворением у поверхности
  Widget _buildBubble({
    required double progress,
    required double xAlign,
    required double maxRise,
    required double size,
  }) {
    final currentBottom = 20 + (progress * maxRise);
    final wobble = math.sin(progress * 4 * math.pi) * 0.03;

    double opacity = 0.45;
    if (progress < 0.15) {
      opacity = (progress / 0.15) * 0.45;
    } else if (progress > 0.75) {
      opacity = ((1.0 - progress) / 0.25) * 0.45;
    }

    return Positioned(
      left: 0,
      right: 0,
      bottom: currentBottom,
      child: Align(
        alignment: Alignment(xAlign + wobble, 0),
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white.withValues(alpha: opacity * 0.35),
            border: Border.all(
              color: Colors.white.withValues(alpha: opacity),
              width: 1.0,
            ),
          ),
        ),
      ),
    );
  }
}
