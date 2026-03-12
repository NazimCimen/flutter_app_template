part of '../view/onboard_view.dart';

class OnboardBottomCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final int currentPage;
  final int totalPages;
  final VoidCallback onNextPressed;
  final VoidCallback onPreviousPressed;

  const OnboardBottomCard({
    required this.title,
    required this.subtitle,
    required this.currentPage,
    required this.totalPages,
    required this.onNextPressed,
    required this.onPreviousPressed,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return GestureDetector(
      onPanEnd: (details) {
        if (details.velocity.pixelsPerSecond.dx > 300) {
          HapticFeedback.lightImpact();
          onPreviousPressed();
        } else if (details.velocity.pixelsPerSecond.dx < -300) {
          HapticFeedback.lightImpact();
          onNextPressed();
        }
      },
      child: Container(
        margin: const EdgeInsets.all(20),
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: colorScheme.shadow.withValues(alpha: 0.1),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: colorScheme.primary,
              ),
              textAlign: TextAlign.left,
            ),

            SizedBox(height: context.cSmallValue),

            Text(
              subtitle,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurface.withValues(alpha: 0.7),
                height: 1.6,
              ),
              textAlign: TextAlign.left,
            ),

            SizedBox(height: context.cMediumValue),

            Row(
              children: [
                OnboardPageIndicator(
                  currentPage: currentPage,
                  totalPages: totalPages,
                ),
                const Spacer(),
                if (currentPage > 0)
                  Text(
                    StringConstants.onboardSwipeBack,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurface.withValues(alpha: 0.5),
                      fontSize: 12,
                    ),
                  ),
                if (currentPage > 0) const SizedBox(width: 8),
                OnboardNextButton(
                  onPressed: onNextPressed,
                  isLastPage: currentPage == totalPages - 1,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
