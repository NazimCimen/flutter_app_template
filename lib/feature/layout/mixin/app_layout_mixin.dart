import 'package:flutter/material.dart';
import 'package:flutter_template/feature/layout/view/app_layout.dart';

mixin AppLayoutMixin on State<AppLayout> {
  late final List<Widget> pages;
  @override
  void initState() {
    super.initState();
    initPages();
  }

  void initPages() {
    pages = [
      const Center(child: Text('Home Page')),
      const Center(child: Text('Offers Page')),
      const Center(child: Text('Packages Page')),
    ];
  }
}
