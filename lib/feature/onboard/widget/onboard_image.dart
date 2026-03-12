part of '../view/onboard_view.dart';

class _OnboardImageWidget extends StatelessWidget {
  final String? image;
  final IconData icon;

  const _OnboardImageWidget({
    this.image,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    
    return Center(
      child: Container(
        padding: const EdgeInsets.all(40),
        decoration: BoxDecoration(
          color: colorScheme.surface.withAlpha(50),
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          size: context.dynamicWidht(0.4),
          color: colorScheme.onPrimary,
        ),
      )
          .animate()
          .fadeIn(
            duration: 600.ms,
            curve: Curves.easeOut,
            delay: 300.ms,
          )
          .scale(
            begin: const Offset(0.8, 0.8),
            duration: 600.ms,
            curve: Curves.easeOutBack,
            delay: 300.ms,
          ),
    );
  }
}
