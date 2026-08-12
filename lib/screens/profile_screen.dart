import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:tasky/core/theme/custom_svg_pic.dart';
import 'package:tasky/screens/welcomepage.dart';
import '../core/services/preferences.dart';
import '../core/theme/theme_controller.dart';
import 'edit_user_details.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late final String userName;
  late final String motivationQuote;
 String? user_image_path;

  bool isLoading = true;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _LoadData();
  }

  @override
  Widget build(BuildContext context) {
    return isLoading
        ? Center(
            child: CircularProgressIndicator(
              color: themeController.isDark() ? Colors.white : Colors.black,
            ),
          )
        : SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.only(left: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(
                      "My Profile",
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                  ),

                  Center(
                    child: Column(
                      children: [
                        SizedBox(height: 16),
                        Stack(
                          alignment: Alignment.bottomRight,
                          children: [
                            CircleAvatar(
                              backgroundImage: user_image_path == null
                                  ? AssetImage("lib/assist/person.png")
                                  : FileImage(File(user_image_path!)),
                              backgroundColor: Colors.transparent,
                              radius: 60,
                            ),
                            GestureDetector(
                              onTap: () async {
                                _showImageSourceDialog(context, (XFile file) {
                                  _saveImage(file);
                                  setState(() {
                                    user_image_path = file.path;
                                  });
                                });
                              },
                              child: Container(
                                width: 45,
                                height: 45,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(100),
                                  border: Border.all(
                                    color: themeController.isDark()
                                        ? Colors.transparent
                                        : Color(0xffD1DAD6),
                                  ),
                                  // color: Color(0xff282828),
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.primaryContainer,
                                ),
                                child: Icon(
                                  Icons.camera_alt,
                                  color: themeController.isDark()
                                      ? Color(0xffFFFCFC)
                                      : Color(0xff161F1B),
                                  size: 25,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 8),
                        Text(
                          userName,
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                        Text(
                          motivationQuote,
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 24),
                  Row(
                    children: [
                      Text(
                        "Profile Info",
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                    ],
                  ),
                  SizedBox(height: 7),
                  ListTile(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => EditUserDetails(
                            MotivationQuote: motivationQuote,
                            UserName: userName,
                          ),
                        ),
                      );
                    },
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      "User Details",
                      // style: Theme.of(context).listTileTheme.titleTextStyle,
                    ),
                    leading: CustomSvgPic(path: "lib/assist/person.svg"),
                    trailing: IconButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => EditUserDetails(
                              MotivationQuote: motivationQuote,
                              UserName: userName,
                            ),
                          ),
                        );
                      },
                      icon: Icon(
                        Icons.arrow_forward_outlined,
                        // color: Color(0xffC6C6C6),
                      ),
                    ),
                  ),
                  Divider(thickness: 1),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      "Dark Mode",
                      // style: Theme.of(context).listTileTheme.titleTextStyle,
                    ),
                    leading: CustomSvgPic(path: "lib/assist/DarkMood.svg"),

                    trailing: ValueListenableBuilder(
                      valueListenable: themeController.themeNotifier,
                      builder: (BuildContext context, value, Widget? child) {
                        return Switch(
                          //
                          value: value == ThemeMode.dark,
                          onChanged: (bool value) async {
                            themeController.toggleTheme();
                            await PreferencesManager().setBool("theme", value);
                          },
                          //
                        );
                      },
                    ),
                  ),
                  Divider(thickness: 1),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    onTap: () {
                      _LogOut(context);
                    },
                    title: Text(
                      "Log Out",
                      // style: Theme.of(context).listTileTheme.titleTextStyle,
                    ),
                    leading: CustomSvgPic(path: "lib/assist/logOut.svg"),

                    trailing: IconButton(
                      onPressed: () {
                        _LogOut(context);
                      },

                      icon: Icon(Icons.arrow_forward_outlined),
                    ),
                  ),
                  Divider(thickness: 1),
                ],
              ),
            ),
          );
  }

  void _LoadData() async {
    // await Future.delayed(Duration(milliseconds: 10));
    setState(() {
      userName = PreferencesManager().getString("username") ?? "";
      user_image_path=PreferencesManager().getString("user_image");
      motivationQuote =
          PreferencesManager().getString("motivationQuote") ??
          "One task at a time. One step closer.";
      isLoading = false;
    });
  }

  _LogOut(context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Log Out", style: TextStyle(fontSize: 20)),
          content: Text(
            "This action will delete all your data.\nAre you sure?",
            style: TextStyle(fontSize: 14),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(
                "Cancel",
                style: Theme.of(
                  context,
                ).textTheme.titleMedium!.copyWith(fontSize: 14),
              ),
            ),
            TextButton(
              onPressed: () {
                PreferencesManager().remove("username");
                PreferencesManager().remove("motivationQuote");
                PreferencesManager().remove("tasks");
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (BuildContext context) {
                      return welcomePage();
                    },
                  ),
                  (Route<dynamic> route) => false,
                );
              },
              child: Text("log out"),
              style: TextButton.styleFrom(foregroundColor: Color(0xffc34646)),
            ),
          ],
        );
      },
    );
  }

  void _showImageSourceDialog(
    BuildContext context,
    Function(XFile) selectedImage,
  ) {
    showDialog(
      context: context,
      builder: (context) {
        return SimpleDialog(
          title: Text(
            "Choose Image Source",
            style: Theme.of(context).textTheme.titleMedium,
          ),
          children: [
            SimpleDialogOption(
              onPressed: () async {
                Navigator.pop(context);

                XFile? image = await ImagePicker().pickImage(

                  source: ImageSource.camera,
                );
                if (image != null) {
                  selectedImage(image);
                }
              },
              child: Row(
                children: [
                  Icon(Icons.camera_alt),
                  SizedBox(width: 8),
                  Text("Camera", style: Theme.of(context).textTheme.titleSmall),
                ],
              ),
            ),
            SimpleDialogOption(
              onPressed: () async {
                Navigator.pop(context);
                XFile? image = await ImagePicker().pickImage(
                  source: ImageSource.gallery,
                );
                if (image != null) {
                  selectedImage(image);
                }
              },
              child: Row(
                children: [
                  Icon(Icons.photo),
                  SizedBox(width: 8),
                  Text(
                    "Gallery",
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> _showDateTime(BuildContext context) async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2026),
      lastDate: DateTime.now().add(Duration(days: 365)),
    );
    showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: 12, minute: 0),
    );
    print(date);
  }

  Future<void> _saveImage(XFile file) async {
   final appDir= await getApplicationDocumentsDirectory();
 final newFile=  await File(file.path).copy('${appDir.path}/${file.name}');
   PreferencesManager().setString("user_image", newFile.path);
  }
}
