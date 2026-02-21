import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:git2dart/git2dart.dart';
import 'package:git_note/controller/check_controller.dart';
import 'package:path_provider/path_provider.dart';

class GitController extends GetxController {
  final checkController = Get.find<CheckController>();

  Future<void> clone() async {
    final appDir = await getApplicationDocumentsDirectory();
    Map userData = await checkController.getConfig();
    final repoPath = '${appDir.path}/my-repo';
    debugPrint(
      '${userData['domain']}${userData['user']}/${userData['repo']}.git',
    );
    try {
      final repo = Repository.clone(
        url: '${userData['domain']}${userData['user']}/${userData['repo']}.git',
        localPath: repoPath,
      );
    } catch (e) {
      print(e);
    }
  }
}
