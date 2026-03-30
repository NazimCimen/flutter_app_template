import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_template/core/di/di_container.dart';
import 'package:flutter_template/feature/layout/cubit/app_layout_cubit.dart';
import 'package:flutter_template/feature/layout/mixin/app_layout_mixin.dart';

part '../widget/bottom_nav_bar.dart';

class AppLayout extends StatefulWidget {
  const AppLayout({super.key});

  @override
  State<AppLayout> createState() => _AppLayoutState();
}

class _AppLayoutState extends State<AppLayout> with AppLayoutMixin {
  @override
  void initState() {
    super.initState();
    initPages();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AppLayoutCubit>(),
      child: BlocBuilder<AppLayoutCubit, AppLayoutState>(
        builder: (context, layoutState) {
          final currentIndex = layoutState is AppLayoutTabChanged ? layoutState.currentIndex : 0;
          return Scaffold(
            body: pages[currentIndex],
            bottomNavigationBar: _CustomBottomNavigationBar(
              currentIndex: currentIndex,
              onNavTap: (index) {
                context.read<AppLayoutCubit>().changeTab(index);
              },
            ),
          );
        },
      ),
    );
  }
}
