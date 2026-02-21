import 'package:flutter/material.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';
import 'package:get/get.dart';
import 'package:git_note/controller/bottom_navigation_controller.dart';
import 'package:git_note/controller/check_controller.dart';
import 'package:git_note/controller/git_controller.dart';
import 'package:git_note/page/index_page.dart';
import 'package:git_note/page/me_page.dart';
import 'package:git_note/page/setup_page.dart';
import 'package:git_note/page/tree_page.dart';
import 'package:git_note/widget/bottom_navigationbar_widget.dart';
import 'package:git_note/widget/drawer_widget.dart';

class WidgetTree extends StatefulWidget {
  const WidgetTree({super.key});

  @override
  State<WidgetTree> createState() => _WidgetTreeState();
}

class _WidgetTreeState extends State<WidgetTree> {
  final pageList = <Widget>[IndexPage(), TreePage(), MePage()];
  final bottomNavigationController = Get.put(BottomNavigationController());
  final checkController = Get.put(CheckController());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (checkController.notFirst.value) {
        final gitController = Get.put(GitController());
        gitController.clone();
        return Scaffold(
          appBar: AppBar(
            actions: [
              PopupMenuButton(
                icon: Icon(MdiIcons.sourceFork),
                itemBuilder: (context) {
                  return [
                    PopupMenuItem(child: Text("fork_1")),
                    PopupMenuItem(child: Text("fork_2")),
                  ];
                },
              ),
            ],
          ),
          drawer: DrawerWidget(),
          bottomNavigationBar: BottomNavigationbarWidget(),
          body: SafeArea(
            child: pageList[bottomNavigationController.currentIndex.value],
          ),
        );
      } else {
        return SetupPage();
      }
    });
  }
}
