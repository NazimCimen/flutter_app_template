part of '../view/onboard_view.dart';

class OnboardAnimatedBackground extends StatelessWidget {
  const OnboardAnimatedBackground({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Stack(
      children: _buildAnimatedElements(colorScheme),
    );
  }

  List<Widget> _buildAnimatedElements(ColorScheme colorScheme) {
    return [
      _buildAnimatedElement(
        top: 50,
        left: -50,
        size: 200,
        color: colorScheme.onPrimary.withValues(alpha: 0.1),
        moveY: -40,
        duration: 2500,
      ),
      _buildAnimatedElement(
        top: 100,
        right: -30,
        size: 150,
        color: colorScheme.primary.withValues(alpha: 0.2),
        moveX: 30,
        duration: 3000,
      ),
      _buildAnimatedElement(
        top: 300,
        left: -40,
        size: 120,
        color: colorScheme.secondary.withValues(alpha: 0.15),
        moveX: 25,
        duration: 3200,
      ),
      _buildAnimatedElement(
        top: 400,
        right: -60,
        size: 180,
        color: colorScheme.tertiary.withValues(alpha: 0.12),
        moveY: -30,
        duration: 2800,
      ),
      _buildAnimatedElement(
        bottom: 300,
        left: -80,
        size: 250,
        color: colorScheme.primaryContainer.withValues(alpha: 0.18),
        moveY: 40,
        duration: 3500,
      ),
      _buildAnimatedElement(
        bottom: 150,
        right: -100,
        size: 300,
        color: colorScheme.secondaryContainer.withValues(alpha: 0.12),
        moveX: -35,
        duration: 4000,
      ),
      _buildAnimatedElement(
        bottom: 50,
        left: 50,
        size: 200,
        color: colorScheme.tertiaryContainer.withValues(alpha: 0.15),
        moveY: 60,
        duration: 3000,
      ),
    ];
  }

  Widget _buildAnimatedElement({
    required double size,
    required Color color,
    required int duration,
    double? top,
    double? bottom,
    double? left,
    double? right,
    double? moveX,
    double? moveY,
  }) {
    Widget animatedWidget = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );

    // Apply animations based on movement type
    if (moveX != null) {
      animatedWidget = animatedWidget
          .animate(onPlay: (controller) => controller.repeat())
          .moveX(
            begin: 0,
            end: moveX,
            duration: duration.ms,
            curve: Curves.easeInOut,
          )
          .then()
          .moveX(
            begin: moveX,
            end: 0,
            duration: duration.ms,
            curve: Curves.easeInOut,
          );
    } else if (moveY != null) {
      animatedWidget = animatedWidget
          .animate(onPlay: (controller) => controller.repeat())
          .moveY(
            begin: 0,
            end: moveY,
            duration: duration.ms,
            curve: Curves.easeInOut,
          )
          .then()
          .moveY(
            begin: moveY,
            end: 0,
            duration: duration.ms,
            curve: Curves.easeInOut,
          );
    }

    return Positioned(
      top: top,
      bottom: bottom,
      left: left,
      right: right,
      child: animatedWidget,
    );
  }
}
