import 'package:flutter/material.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';
import 'package:get/get.dart';
import 'package:git_note/controller/bottom_navigation_controller.dart';

class BottomNavigationbarWidget extends StatelessWidget {
  const BottomNavigationbarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final bottomNavigationController = Get.find<BottomNavigationController>();

    return Obx(
      () => NavigationBar(
        destinations: [
          NavigationDestination(
            icon: Icon(Icons.book_outlined),
            selectedIcon: Icon(Icons.book),
            label: '首页',
            tooltip: '首页',
          ),
          NavigationDestination(
            icon: Icon(MdiIcons.fileTreeOutline),
            selectedIcon: Icon(MdiIcons.fileTree),
            label: '树',
            tooltip: '树',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: '我',
            tooltip: '我',
          ),
        ],
        onDestinationSelected: (value) {
          bottomNavigationController.changeIndex(value);
        },
        labelBehavior: .onlyShowSelected,
        selectedIndex: bottomNavigationController.currentIndex.value,
      ),
    );
  }
}
