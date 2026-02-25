import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_start/Login/forgot_password.dart';
import 'package:flutter_start/Login/login_form.dart';
import 'package:flutter_start/ViewModel/auth_view_model.dart';
import 'package:flutter_start/Widget/custom_toggle.dart';
import 'package:flutter_start/service/Auth/login_service.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _Profile();
}

class _Profile extends State<Profile> {
  bool isOpen = false;
  bool isOpen1 = false;
  bool isOpen2 = false;
  bool isOpen3 = false;
  bool isOpen4 = false;
  bool isSelected = false;
  bool _notificationEnabled = false;
  final authVM = AuthViewmodel();
  @override
  void initState() {
    super.initState();
    _checkNotificationPermission();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
    await context.read<AuthViewmodel>().loadCurrentUser();
    if (!mounted) return;
    final savedImage = context.read<AuthViewmodel>().currentUser?.image;
    if (savedImage != null && savedImage.isNotEmpty && !savedImage.startsWith('http')) {
      setState(() {
        _image = File(savedImage);
      });
    }
    });
    
  }

  // Check current notification permission status
  Future<void> _checkNotificationPermission() async {
    final status = await Permission.notification.status;
    setState(() {
      _notificationEnabled = status.isGranted;
    });
  }

  // Request notification permission
  Future<void> _toggleNotification(bool value) async {
    if (value) {
      // Request permission
      final status = await Permission.notification.request();

      if (status.isGranted) {
        setState(() {
          _notificationEnabled = true;
        });
      } else if (status.isPermanentlyDenied) {
        // Show dialog to open app settings
        _showSettingsDialog();
      } else {
        setState(() {
          _notificationEnabled = false;
        });
      }
    } else {
      // Can't programmatically disable, show dialog to open settings
      _showSettingsDialog();
    }
  }

  File? _image;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage(ImageSource source) async {
    final XFile? pickedFile = await _picker.pickImage(
      source: source,
      imageQuality: 70, // compress image
    );

    if (pickedFile != null) {
      final file = File(pickedFile.path);
      setState(() {
        _image = File(pickedFile.path);
      });
      await authVM.updateProfileImage(file.path);
    }
  }

  void _showImageSourceDialog() {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: Icon(Icons.camera_alt),
                title: Text("Take Photo"),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.camera);
                },
              ),
              ListTile(
                leading: Icon(Icons.photo),
                title: Text("Choose from Gallery"),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.gallery);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  // Show dialog to guide user to settings
  void _showSettingsDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Notification Permission'),
        content: const Text(
          'Please enable notification permission in Settings to receive updates.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              openAppSettings(); // Opens device settings
            },
            child: const Text('Open Settings'),
          ),
        ],
      ),
    );
  }

  final LoginService _loginService = LoginService();

  void _handleLogout() async {
    await _loginService.logout();
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const LoginForm()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SafeArea(
        top: true,
        child:CustomScrollView(
          slivers: [
            SliverPadding(
              padding: EdgeInsets.fromLTRB(16, 0, 16, 16),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  const Text(
                    "Profile",
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 26,
                    ),
                  ),

                  SizedBox(height: 20),
                  // Profile Card
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10)),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Stack(
                              children: [
                                CircleAvatar(
                                  radius: 30,
                                  backgroundImage: _image != null
                                      ? FileImage(_image!)
                                      : (authVM.currentUser?.image != null && 
                                        !authVM.currentUser!.image!.startsWith('http'))
                                          ? FileImage(File(authVM.currentUser!.image!))  // saved local path
                                          : NetworkImage(
                                              authVM.currentUser?.image ?? 
                                              "https://i.pinimg.com/736x/3d/71/4f/3d714ff27bc67039cfc70c4b28cac922.jpg"
                                            ) as ImageProvider,
                                ),
                                Positioned(
                                    bottom: -15,
                                    right: -10,
                                    child: IconButton(
                                      onPressed: () {
                                        _showImageSourceDialog();
                                      },
                                      icon: Icon(LucideIcons.camera, size: 20),
                                      padding: EdgeInsets.all(4),
                                      constraints: const BoxConstraints(),
                                      visualDensity: VisualDensity.standard,
                                      style: ButtonStyle(
                                        backgroundColor:
                                            WidgetStateProperty.all(Colors.white),
                                      ),
                                    ))
                              ],
                            ),
                            SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          "${authVM.currentUser?.firstName?? " "} ${authVM.currentUser?.lastName?? " "}",
                                          style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 16),
                                        ),
                                      ),
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 5),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(5),
                                          color: Colors.lightBlue.shade100,
                                        ),
                                        child: Text(
                                          authVM.currentUser?.role?? "Student",
                                          style: TextStyle(
                                            color: Colors.lightBlue,
                                            fontSize: 12,
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                  Text(
                                    authVM.currentUser?.email?? "No Email",
                                    style: TextStyle(
                                        fontSize: 12, color: Colors.grey),
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
                        SizedBox(height: 20),
                        Container(
                          padding: EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(15, 3, 168, 244),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: Colors.lightBlue,
                              width: 1,
                            ),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                Icons.warning,
                                color: Colors.yellow,
                              ),
                              SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  "Student profile information is managed by school administration. Contact your school office for any updates needed.",
                                  style: TextStyle(
                                    color: Colors.lightBlue,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 25),

                  // Settings Section
                  Text(
                    "Settings",
                    style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.black),
                  ),
                  SizedBox(height: 10),

                  // Push Notification
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: ListTile(
                      leading: Container(
                          padding: const EdgeInsets.all(10.0),
                          decoration: BoxDecoration(
                            color: Colors.grey.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(12)
                          ),
                          child: Icon(LucideIcons.bellRing, color: Colors.grey)),
                      title: Text(
                        "Push Notification",
                        style: TextStyle(fontSize: 16, color: Colors.black),
                      ),
                      subtitle: Text(
                        "Allow Permission to get more information",
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                      trailing: CustomToggle(
                            value: _notificationEnabled,
                            onChanged: (value){
                              setState(() {
                                _notificationEnabled = value;
                              });
                            },
                          ),
                    ),
                  ),
                  SizedBox(height: 10),

                  // Language
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: ListTile(
                      leading: Container(
                          padding: const EdgeInsets.all(10.0),
                          decoration: BoxDecoration(
                            color: Colors.blue.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(12)
                          ),
                          child: Icon(LucideIcons.globe, color: Colors.blue)),
                      onTap: () {
                        _showSimpleBottomSheet(context);
                      },
                      title: Text(
                        "Language",
                        style: TextStyle(fontSize: 16, color: Colors.black),
                      ),
                      subtitle: Text(
                        "Choose Your Languages",
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                      trailing: Icon(Icons.arrow_forward_ios, size: 16),
                    ),
                  ),
                  SizedBox(height: 10),

                  // Change Password
                  GestureDetector(
                    onTap: (){
                      Navigator.push(
                        context, 
                        MaterialPageRoute(builder: (context) => ForgotPassword())
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: ListTile(
                        leading: Container(
                          padding: const EdgeInsets.all(10.0),
                          decoration: BoxDecoration(
                            color: Colors.redAccent.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(12)
                          ),
                          child: Icon(LucideIcons.keyRound, color: Colors.redAccent)),
                        title: Text(
                          "Change Password",
                          style: TextStyle(fontSize: 16, color: Colors.black),
                        ),
                        subtitle: Text(
                          "You can change your current password",
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                        trailing: Icon(Icons.arrow_forward_ios, size: 16),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),

                  // Policies Section
                  Text(
                    "Policies",
                    style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.black),
                  ),
                  SizedBox(height: 10),

                  // Expansion Tile 1
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Theme(
                      data: Theme.of(context).copyWith(
                        dividerColor: Colors.transparent,
                      ),
                      child: ExpansionTile(
                        leading: Container(
                          padding: const EdgeInsets.all(10.0),
                          decoration: BoxDecoration(
                            color: Colors.lightBlue.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(12)
                          ),
                          child: Icon(LucideIcons.logIn, color: Colors.lightBlue),
                        ),
                        onExpansionChanged: (value) {
                          setState(() {
                            isOpen = value;
                          });
                        },
                        title: Text(
                          "Check-In/Out Rules",
                          style: TextStyle(fontSize: 16, color: Colors.black),
                        ),
                        subtitle: Text(
                          "Attendance Information",
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                        trailing: AnimatedRotation(
                          turns: isOpen ? 0.5 : 0,
                          duration: Duration(milliseconds: 200),
                          child: Icon(Icons.keyboard_arrow_down),
                        ),
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(16),
                            child: Container(
                              padding: EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  border: Border.all(
                                    color: Colors.grey,
                                    width: 1,
                                  )),
                              child: Column(
                                children: [
                                  _buildRuleRow(
                                      "Week day: The extra class research 06:20PM - 8:30AM"),
                                  _buildRuleRow(
                                      "Week day: The extra class research 06:20PM - 8:30AM"),
                                  _buildRuleRow(
                                      "Week day: The extra class research 06:20PM - 8:30AM"),
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 10),

                  // Expansion Tile 2
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Theme(
                      data: Theme.of(context).copyWith(
                        dividerColor: Colors.transparent,
                      ),
                      child: ExpansionTile(
                        leading: Container(
                          padding: const EdgeInsets.all(10.0),
                          decoration: BoxDecoration(
                            color: Colors.deepOrangeAccent.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(12)
                          ),
                          child: Icon(LucideIcons.timer, color: Colors.deepOrangeAccent),
                        ),
                        onExpansionChanged: (value) {
                          setState(() {
                            isOpen1 = value;
                          });
                        },
                        title: Text(
                          "Late Arrival Policy",
                          style: TextStyle(fontSize: 16, color: Colors.black),
                        ),
                        subtitle: Text(
                          "Late Policy Information",
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                        trailing: AnimatedRotation(
                          turns: isOpen1 ? 0.5 : 0,
                          duration: Duration(milliseconds: 200),
                          child: Icon(Icons.keyboard_arrow_down),
                        ),
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(16),
                            child: Container(
                              padding: EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  border: Border.all(
                                    color: Colors.grey,
                                    width: 1,
                                  )),
                              child: Column(
                                children: [
                                  _buildRuleRow(
                                      "Week day: The extra class research 06:20PM - 8:30AM"),
                                  _buildRuleRow(
                                      "Week day: The extra class research 06:20PM - 8:30AM"),
                                  _buildRuleRow(
                                      "Week day: The extra class research 06:20PM - 8:30AM"),
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20),

                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Theme(
                      data: Theme.of(context).copyWith(
                        dividerColor: Colors.transparent,
                      ),
                      child: ExpansionTile(
                        leading: Container(
                          padding: const EdgeInsets.all(10.0),
                          decoration: BoxDecoration(
                            color: Colors.redAccent.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(12)
                          ),
                          child: Icon(LucideIcons.logOut, color: Colors.redAccent),
                        ),
                        onExpansionChanged: (value) {
                          setState(() {
                            isOpen2 = value;
                          });
                        },
                        title: Text(
                          "Leave Request Guide Line",
                          style: TextStyle(fontSize: 16, color: Colors.black),
                        ),
                        subtitle: Text(
                          "Leave Request Information",
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                        trailing: AnimatedRotation(
                          turns: isOpen2 ? 0.5 : 0,
                          duration: Duration(milliseconds: 200),
                          child: Icon(Icons.keyboard_arrow_down),
                        ),
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(16),
                            child: Container(
                              padding: EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  border: Border.all(
                                    color: Colors.grey,
                                    width: 1,
                                  )),
                              child: Column(
                                children: [
                                  _buildRuleRow(
                                      "Week day: The extra class research 06:20PM - 8:30AM"),
                                  _buildRuleRow(
                                      "Week day: The extra class research 06:20PM - 8:30AM"),
                                  _buildRuleRow(
                                      "Week day: The extra class research 06:20PM - 8:30AM"),
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Theme(
                      data: Theme.of(context).copyWith(
                        dividerColor: Colors.transparent,
                      ),
                      child: ExpansionTile(
                        leading: Container(
                          padding: const EdgeInsets.all(10.0),
                          decoration: BoxDecoration(
                            color: Colors.lightGreenAccent.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(12)
                          ),
                          child: Icon(LucideIcons.timerReset, color: Colors.green),
                        ),
                        onExpansionChanged: (value) {
                          setState(() {
                            isOpen3 = value;
                          });
                        },
                        title: Text(
                          "Overtime Go outside",
                          style: TextStyle(fontSize: 16, color: Colors.black),
                        ),
                        subtitle: Text(
                          "Information",
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                        trailing: AnimatedRotation(
                          turns: isOpen3 ? 0.5 : 0,
                          duration: Duration(milliseconds: 200),
                          child: Icon(Icons.keyboard_arrow_down),
                        ),
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(16),
                            child: Container(
                              padding: EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  border: Border.all(
                                    color: Colors.grey,
                                    width: 1,
                                  )),
                              child: Column(
                                children: [
                                  _buildRuleRow(
                                      "Week day: The extra class research 06:20PM - 8:30AM"),
                                  _buildRuleRow(
                                      "Week day: The extra class research 06:20PM - 8:30AM"),
                                  _buildRuleRow(
                                      "Week day: The extra class research 06:20PM - 8:30AM"),
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Theme(
                      data: Theme.of(context).copyWith(
                        dividerColor: Colors.transparent,
                      ),
                      child: ExpansionTile(
                        leading: Container(
                          padding: const EdgeInsets.all(10.0),
                          decoration: BoxDecoration(
                            color: Colors.limeAccent.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(12)
                          ),
                          child: Icon(LucideIcons.alertTriangle, color: Colors.yellow),
                        ),
                        onExpansionChanged: (value) {
                          setState(() {
                            isOpen4 = value;
                          });
                        },
                        title: Text(
                          "Attendance Rule",
                          style: TextStyle(fontSize: 16, color: Colors.black),
                        ),
                        subtitle: Text(
                          "Attendance Information",
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                        trailing: AnimatedRotation(
                          turns: isOpen4 ? 0.5 : 0,
                          duration: Duration(milliseconds: 200),
                          child: Icon(Icons.keyboard_arrow_down),
                        ),
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(16),
                            child: Container(
                              padding: EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  border: Border.all(
                                    color: Colors.grey,
                                    width: 1,
                                  )),
                              child: Column(
                                children: [
                                  _buildRuleRow(
                                      "Week day: The extra class research 06:20PM - 8:30AM"),
                                  _buildRuleRow(
                                      "Week day: The extra class research 06:20PM - 8:30AM"),
                                  _buildRuleRow(
                                      "Week day: The extra class research 06:20PM - 8:30AM"),
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Sign Out Button
                  ElevatedButton(
                    onPressed: _handleLogout,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      minimumSize: Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.logout_sharp,
                          size: 16,
                          color: Colors.white,
                        ),
                        SizedBox(width: 15),
                        Text(
                          "Sign Out",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        )
                      ],
                    ),
                  ),
                  SizedBox(height: 20), // Bottom padding
                ]),
              ),
            ),
          ],
        ),
      )
    );
  }

  Widget _buildRuleRow(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(Icons.lock_clock, color: Colors.lightBlue, size: 20),
          SizedBox(width: 10),
          Expanded(
              child: Text(
            text,
            style: TextStyle(fontSize: 10, color: Colors.grey),
          )),
        ],
      ),
    );
  }
}

void _showSimpleBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    showDragHandle: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(25.0)),
    ),
    builder: (BuildContext context) {
      String selectedLanguage = "";

      return StatefulBuilder(
        builder: (context, setState) {
          return SizedBox(
            height: 450,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Select Language",
                    style: TextStyle(fontSize: 16, color: Colors.black),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Please Select a display language",
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                  SizedBox(height: 20),
                  _buildLanguageTile(
                      context, "Khmer", "assets/download.png", selectedLanguage,
                      (lang) {
                    setState(() => selectedLanguage = lang);
                  }),
                  SizedBox(height: 10),
                  _buildLanguageTile(context, "English",
                      "assets/englang_flage.jpg", selectedLanguage, (lang) {
                    setState(() => selectedLanguage = lang);
                  }),
                  SizedBox(height: 10),
                  _buildLanguageTile(context, "Korean",
                      "assets/korean_flage.jpg", selectedLanguage, (lang) {
                    setState(() => selectedLanguage = lang);
                  }),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

Widget _buildLanguageTile(BuildContext context, String language,
    String imagePath, String selectedLanguage, Function(String) onTap) {
  return GestureDetector(
    onTap: () => onTap(language),
    child: Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: selectedLanguage == language
            ? Colors.blue.withValues(alpha: 0.2)
            : Colors.grey.withValues(alpha: 0.1),
      ),
      child: Row(
        children: [
          Image.asset(
            imagePath,
            width: 80,
            height: 30,
            fit: BoxFit.cover,
          ),
          SizedBox(width: 12),
          Text(language, style: TextStyle(fontSize: 18)),
        ],
      ),
    ),
  );
}
