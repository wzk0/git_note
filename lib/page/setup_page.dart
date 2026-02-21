import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:git_note/controller/check_controller.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class SetupPage extends StatefulWidget {
  const SetupPage({super.key});

  @override
  State<SetupPage> createState() => _SetupPageState();
}

class _SetupPageState extends State<SetupPage> {
  final page = PageController();
  final domain = TextEditingController();
  final user = TextEditingController();
  final repo = TextEditingController();
  final email = TextEditingController();
  final branch = TextEditingController();
  final token = TextEditingController();
  bool localFirst = true;
  bool copySuccess = false;
  final checkController = Get.find<CheckController>();
  String selected = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              SmoothPageIndicator(
                controller: page,
                count: 6,
                effect: ExpandingDotsEffect(dotHeight: 8, dotWidth: 8),
              ),
              Expanded(
                child: PageView(
                  controller: page,
                  children: [
                    _buildPage([
                      Text(
                        '欢迎使用 GitNote ——\n又一个基于 git 的笔记软件',
                        style: Theme.of(context).textTheme.titleMedium,
                        textAlign: .center,
                      ),
                      const SizedBox(height: 15),
                      FilledButton.tonal(
                        onPressed: () {
                          page.nextPage(
                            duration: Duration(milliseconds: 160),
                            curve: Curves.easeIn,
                          );
                        },
                        child: const Text('开始配置'),
                      ),
                    ]),
                    _buildPage([
                      Text(
                        '远端设置',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 15),
                      Icon(
                        MdiIcons.link,
                        size: 160,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30),
                        child: TextField(
                          textInputAction: .next,
                          controller: domain,
                          decoration: InputDecoration(
                            labelText: '远端网址, 如: github.com',
                            icon: Icon(Icons.web),
                            prefix: Text('https://'),
                            suffix: Text('/'),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30),
                        child: TextField(
                          textInputAction: .done,
                          controller: token,
                          decoration: InputDecoration(
                            labelText: '该远端的 Token',
                            icon: Icon(MdiIcons.formTextboxPassword),
                          ),
                        ),
                      ),
                      const SizedBox(height: 15),
                      Wrap(
                        runSpacing: 3,
                        spacing: 4,
                        children: [
                          FilledButton.tonalIcon(
                            onPressed: () {
                              domain.text = 'github.com';
                            },
                            icon: Icon(MdiIcons.github),
                            label: Text('GitHub'),
                          ),
                          FilledButton.tonalIcon(
                            onPressed: () {
                              domain.text = 'gitlab.com';
                            },
                            icon: Icon(MdiIcons.gitlab),
                            label: Text('GitLab'),
                          ),
                          FilledButton.tonalIcon(
                            onPressed: () {
                              domain.text = 'gitee.com';
                            },
                            icon: SvgPicture.asset(
                              'assets/icon/gitee.svg',
                              semanticsLabel: 'Dart Logo',
                              width: 16,
                              height: 16,
                            ),
                            label: Text('Gitee'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 50),
                      FilledButton.tonal(
                        onPressed: () {
                          page.nextPage(
                            duration: Duration(milliseconds: 160),
                            curve: Curves.easeIn,
                          );
                        },
                        child: Text('下一步'),
                      ),
                    ]),
                    _buildPage([
                      Text(
                        '仓库设置',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 15),
                      Icon(
                        MdiIcons.git,
                        size: 160,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30),
                        child: TextField(
                          autofocus: true,
                          textInputAction: .next,
                          controller: user,
                          decoration: InputDecoration(
                            labelText: '用户名(非昵称)',
                            icon: Icon(Icons.person_outline_rounded),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30),
                        child: TextField(
                          textInputAction: .next,
                          controller: repo,
                          decoration: InputDecoration(
                            labelText: '远端存在的仓库名',
                            icon: Icon(MdiIcons.sourceRepository),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30),
                        child: TextField(
                          textInputAction: .done,
                          controller: branch,
                          decoration: InputDecoration(
                            labelText: '该仓库存在的分支名: 如: main',
                            icon: Icon(MdiIcons.sourceBranch),
                          ),
                        ),
                      ),
                      const SizedBox(height: 50),
                      FilledButton.tonal(
                        onPressed: () {
                          page.nextPage(
                            duration: Duration(milliseconds: 160),
                            curve: Curves.easeIn,
                          );
                        },
                        child: Text('下一步'),
                      ),
                    ]),
                    _buildPage([
                      Text(
                        '优先设置',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 15),
                      Icon(
                        MdiIcons.cloudOffOutline,
                        size: 160,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 30,
                          vertical: 15,
                        ),
                        child: Row(
                          mainAxisAlignment: .spaceBetween,
                          children: [
                            Text('是否本地优先'),
                            Switch(
                              value: localFirst,
                              onChanged: (value) {
                                setState(() {
                                  localFirst = value;
                                });
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 50),
                      FilledButton.tonal(
                        onPressed: () {
                          page.nextPage(
                            duration: Duration(milliseconds: 160),
                            curve: Curves.easeIn,
                          );
                        },
                        child: Text('下一步'),
                      ),
                    ]),
                    _buildPage([
                      Text(
                        '储存路径设置',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 15),
                      Icon(
                        MdiIcons.folderWrenchOutline,
                        size: 160,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 30,
                          vertical: 15,
                        ),
                        child: Row(
                          mainAxisAlignment: .spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: .start,
                              children: [
                                Text('选择一个文件夹作为储存路径'),
                                if (selected != '')
                                  SizedBox(
                                    width: 220,
                                    child: Text(
                                      overflow: TextOverflow.ellipsis,
                                      '当前路径: $selected',
                                      style: TextStyle(fontSize: 10),
                                    ),
                                  ),
                              ],
                            ),
                            IconButton(
                              onPressed: () => pickEmptyDirectory(),
                              icon: Icon(Icons.folder_open_rounded),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 50),
                      FilledButton.tonal(
                        onPressed: () {
                          Map<String, dynamic> data = {
                            'domain': 'https://${domain.text.trim()}/',
                            'user': user.text.trim(),
                            'email': email.text.trim(),
                            'repo': repo.text.trim(),
                            'branch': branch.text.trim(),
                            'path': selected,
                            'token': token.text.trim(),
                            'localFirst': localFirst,
                          };
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              scrollable: true,
                              title: Text('确认'),
                              content: Column(
                                children: data.entries.map((entry) {
                                  return ListTile(
                                    title: Text(entry.key),
                                    subtitle: Text(entry.value.toString()),
                                  );
                                }).toList(),
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () async {
                                    checkController.setNotFirst();
                                    await checkController.saveConfig(data);
                                    if (context.mounted) {
                                      Navigator.of(context).pop();
                                    }
                                  },
                                  child: Text('完成'),
                                ),
                              ],
                            ),
                          );
                        },
                        child: Text('确认'),
                      ),
                    ]),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPage(List<Widget> children) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Center(
        child: SingleChildScrollView(
          scrollDirection: .vertical,
          child: Column(children: children),
        ),
      ),
    );
  }

  Future<void> pickEmptyDirectory() async {
    var status = await Permission.storage.status;
    if (!status.isGranted) {
      status = await Permission.storage.request();
    }
    String? selectedDirectory = await FilePicker.platform.getDirectoryPath();
    if (selectedDirectory == null) {
      return;
    }
    final dir = Directory(selectedDirectory);
    try {
      List<FileSystemEntity> files = dir.listSync();
      if (files.isEmpty) {
        setState(() {
          selected = selectedDirectory;
        });
      } else {
        Fluttertoast.showToast(msg: "请选择一个空文件夹");
      }
    } catch (e) {
      Fluttertoast.showToast(msg: "无法访问该文件夹: $e");
    }
  }
}
