import 'package:flutter_template/core/utils/size/constant_size.dart';
import 'package:flutter_template/core/utils/size/dynamic_size.dart';
import 'package:flutter_template/feature/onboard/mixin/onboard_mixin.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_template/app/config/localization/string_constants.dart';
import 'package:flutter_template/feature/onboard/view_model/onboard_cubit.dart';
import 'package:flutter_template/feature/onboard/view_model/onboard_state.dart';

part '../widget/onboard_image.dart';
part '../widget/onboard_skip_button.dart';
part '../widget/onboard_page_indicator.dart';
part '../widget/onboard_next_button.dart';
part '../widget/onboard_bottom_card.dart';
part '../widget/onboard_animated_background.dart';

class OnboardView extends StatefulWidget {
  const OnboardView({super.key});

  @override
  State<OnboardView> createState() => _OnboardViewState();
}

class _OnboardViewState extends State<OnboardView> with OnboardMixin {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return BlocProvider(
      create: (context) => OnboardCubit(),
      child: Scaffold(
        backgroundColor: colorScheme.primary,
        body: Stack(
          children: [
            // Animated background elements
            const OnboardAnimatedBackground(),

            // Main content
            SafeArea(
              child: BlocBuilder<OnboardCubit, OnboardState>(
                builder: (context, state) {
                  return Column(
                    children: [
                      // Skip button
                      OnboardSkipButton(onPressed: () => markOnboardAsShown(context)),

                      // Main content area
                      Expanded(
                        child: PageView.builder(
                          controller: pageController,
                          onPageChanged: (index) {
                            context.read<OnboardCubit>().changePage(index);
                          },
                          itemCount: pages.length,
                          itemBuilder: (context, index) {
                            return _OnboardImageWidget(
                              image: pages[index].image,
                              icon: pages[index].icon,
                            );
                          },
                        ),
                      ),

                      // Bottom card
                      OnboardBottomCard(
                        title: pages[state.currentPage].title,
                        subtitle: pages[state.currentPage].subtitle,
                        currentPage: state.currentPage,
                        totalPages: pages.length,
                        onNextPressed: () => nextPage(context),
                        onPreviousPressed: () => previousPage(context),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
