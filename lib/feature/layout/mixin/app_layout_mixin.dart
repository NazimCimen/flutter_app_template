import 'package:flutter/material.dart';

mixin AppLayoutMixin {
  late final List<Widget> pages;

  void initPages() {
    pages = [
      const Center(child: Text('Home Page')),
      const Center(child: Text('Offers Page')),
      const Center(child: Text('Packages Page')),
    ];
  }
}
