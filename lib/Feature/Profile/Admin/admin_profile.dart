import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_start/Excel/excel_exporter.dart';
import 'package:flutter_start/Feature/Profile/Admin/admin_setting_screen.dart';
import 'package:flutter_start/LocationPermission/location_screen.dart';
import 'package:flutter_start/Login/forgot_password.dart';
import 'package:flutter_start/Login/login_form.dart';
import 'package:flutter_start/ViewModel/auth_view_model.dart';
import 'package:flutter_start/ViewModel/request_form_view_model.dart';
import 'package:flutter_start/Widget/category_label.dart';
import 'package:flutter_start/Widget/custom_toggle.dart';
import 'package:flutter_start/service/Auth/login_service.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';

class AdminProfile extends StatefulWidget {
  const AdminProfile({super.key});

  @override
  State<AdminProfile> createState() => _AdminProfile();
}

class _AdminProfile extends State<AdminProfile> {
  bool isOpen = false;
  bool isOpen1 = false;
  bool isSelected = false;
  bool _notificationEnabled = false;
  bool _isNotificationEnabled =false;
  bool isStudent = true;
  bool isStaff = false;

  final vm = RequestFormViewModel();
  final authVM = AuthViewmodel();
  @override
  void initState() {
    super.initState();
    _checkNotificationPermission();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context.read<AuthViewmodel>().loadCurrentUser();
      if(!mounted) return;
      final savedImage = context.read<AuthViewmodel>().currentUser?.image;
      if (savedImage != null &&
          savedImage.isNotEmpty &&
          !savedImage.startsWith('http')) {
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
                  //authVM.updateProfileImage(_image.toString());
                },
              ),
              ListTile(
                leading: Icon(Icons.photo),
                title: Text("Choose from Gallery"),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.gallery);
                  //authVM.updateProfileImage(_image.toString());
                },
              ),
            ],
          ),
        );
      },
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
    return LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
      var screenWidth = constraints.maxWidth;
      var screenHeight = constraints.maxHeight;
      return Scaffold(
          backgroundColor: Colors.grey.shade100,
          body: SafeArea(
            top: true,
            child: CustomScrollView(
              slivers: [
                // Body content as SliverList
                SliverPadding(
                  padding: EdgeInsets.all(16),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      //Title App Bar
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            "Profile",
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 26,
                            ),
                          ),
                          Spacer(),
                          PopupMenuButton<String>(
                            icon: const Icon(Icons.more_vert),
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            onSelected: (String value) {
                              switch (value) {
                                case 'edit':
                                  setState(() {});
                                  break;
                                case 'delete':
                                  // lvm.deleteLeave(widget.detailData?.id?? "No No No");
                                  break;
                              }
                            },
                            offset: const Offset(0, 0),
                            menuPadding: const EdgeInsets.symmetric(
                                horizontal: 0, vertical: 8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            itemBuilder: (BuildContext context) =>
                                <PopupMenuEntry<String>>[
                              PopupMenuItem<String>(
                                value: 'edit',
                                child: MouseRegion(
                                  cursor: SystemMouseCursors.click,
                                  child: GestureDetector(
                                    onTap: () {
                                      Navigator.pop(context, 'edit');
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                AdminSettingScreen()),
                                      );
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.fromLTRB(
                                          10, 10, 30, 10),
                                      decoration: BoxDecoration(
                                        //color: isEdit ? Colors.grey.shade100 : Colors.transparent,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: const Row(
                                        children: [
                                          Icon(LucideIcons.settings,
                                              color: Colors.black),
                                          SizedBox(width: 10),
                                          Text('Set Rule',
                                              style: TextStyle(
                                                  color: Colors.black)),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              PopupMenuItem<String>(
                                value: 'logout',
                                child: MouseRegion(
                                  cursor: SystemMouseCursors.click,
                                  child: GestureDetector(
                                    onTap: () {
                                      _handleLogout();
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.fromLTRB(
                                          10, 10, 30, 10),
                                      decoration: BoxDecoration(
                                        //color: isDeleted ? Colors.grey.shade100 : Colors.transparent,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: const Row(
                                        children: [
                                          Icon(LucideIcons.logOut,
                                              color: Colors.red),
                                          SizedBox(width: 10),
                                          Text('Log Out',
                                              style:
                                                  TextStyle(color: Colors.red)),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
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
                                          : (authVM.currentUser?.image !=
                                                      null &&
                                                  !authVM.currentUser!.image!
                                                      .startsWith('http'))
                                              ? FileImage(File(authVM
                                                  .currentUser!
                                                  .image!)) // saved local path
                                              : NetworkImage(authVM
                                                          .currentUser?.image ??
                                                      "https://i.pinimg.com/736x/3d/71/4f/3d714ff27bc67039cfc70c4b28cac922.jpg")
                                                  as ImageProvider,
                                    ),
                                    Positioned(
                                        bottom: -15,
                                        right: -10,
                                        child: IconButton(
                                          onPressed: () {
                                            _showImageSourceDialog();
                                          },
                                          icon: Icon(LucideIcons.camera,
                                              size: 20),
                                          padding: EdgeInsets.all(4),
                                          constraints: const BoxConstraints(),
                                          visualDensity: VisualDensity.standard,
                                          style: ButtonStyle(
                                            backgroundColor:
                                                WidgetStateProperty.all(
                                                    Colors.white),
                                          ),
                                        ))
                                  ],
                                ),
                                SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              authVM.currentUser?.username ??
                                                  "No Name",
                                              style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 16),
                                            ),
                                          ),
                                          Container(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 13, vertical: 3),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(5),
                                              color: const Color.fromARGB(
                                                  73, 179, 229, 252),
                                            ),
                                            child: Text(
                                              (authVM.currentUser?.role ??
                                                      "no email")
                                                  .toUpperCase(),
                                              style: TextStyle(
                                                color: Colors.lightBlue,
                                                fontSize: 12,
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                      Text(
                                        authVM.currentUser?.email ?? "no email",
                                        style: TextStyle(
                                            fontSize: 12, color: Colors.grey),
                                      )
                                    ],
                                  ),
                                )
                              ],
                            ),
                            SizedBox(height: 5),
                            Divider(
                              thickness: 1.5,
                              color: Colors.grey.shade200,
                            ),
                            Row(children: [
                              Icon(
                                LucideIcons.phone,
                                size: 35,
                              ),
                              const SizedBox(width: 10),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Phone",
                                    style: TextStyle(
                                        color: Colors.black, fontSize: 16),
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    "012611572",
                                    style: TextStyle(
                                        color: Colors.grey, fontSize: 14),
                                  )
                                ],
                              )
                            ]),
                            Divider(
                              thickness: 1.5,
                              color: Colors.grey.shade200,
                            ),
                            Row(children: [
                              Icon(
                                LucideIcons.mapPin,
                                size: 35,
                              ),
                              const SizedBox(width: 10),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Location",
                                    style: TextStyle(
                                        color: Colors.black, fontSize: 16),
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    "Phnom Penh",
                                    style: TextStyle(
                                        color: Colors.grey, fontSize: 14),
                                  )
                                ],
                              )
                            ]),
                            Divider(
                              thickness: 1.5,
                              color: Colors.grey.shade200,
                            ),
                            Row(children: [
                              Icon(
                                LucideIcons.calendarDays,
                                size: 35,
                              ),
                              const SizedBox(width: 10),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Joined",
                                    style: TextStyle(
                                        color: Colors.black, fontSize: 16),
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    "19 Feb, 2026",
                                    style: TextStyle(
                                        color: Colors.grey, fontSize: 14),
                                  )
                                ],
                              )
                            ]),
                            Divider(
                              thickness: 1.5,
                              color: Colors.grey.shade200,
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
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: GestureDetector(
                          onTap: (){
                            Navigator.push(context, 
                              MaterialPageRoute(builder: (context) => ForgotPassword())
                            );
                          },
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
                        )
                      ),
                      SizedBox(height: 20),

                      // Set Location
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: ListTile(
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        const LocationScreen()));
                          },
                          leading: Container(
                          padding: const EdgeInsets.all(10.0),
                          decoration: BoxDecoration(
                            color: Colors.green.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(12)
                          ),
                          child: Icon(LucideIcons.mapPin, color: Colors.green)),
                          title: Text(
                            "Set Location",
                            style: TextStyle(fontSize: 16, color: Colors.black),
                          ),
                          subtitle: Text(
                            "Set Your Center Location",
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                          trailing: Icon(Icons.arrow_forward_ios, size: 16),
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

                      // Expansion Tile 2
                      Container(
                          padding: EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Role of Users",
                                style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold),
                              ),
                              SizedBox(height: screenHeight * 0.01),
                              Row(
                                children: [
                                  ElevatedButton(
                                      style: ButtonStyle(
                                        backgroundColor:
                                            const WidgetStatePropertyAll(
                                                Colors.transparent),
                                        elevation:
                                            const WidgetStatePropertyAll(0),
                                        overlayColor:
                                            const WidgetStatePropertyAll(
                                                Colors.transparent),
                                        padding: const WidgetStatePropertyAll(
                                            EdgeInsets.zero),
                                        foregroundColor:
                                            const WidgetStatePropertyAll(
                                                Colors.blue),
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          isStudent = true;
                                          isStaff = false;
                                        });
                                      },
                                      child: Container(
                                        padding:
                                            EdgeInsets.symmetric(vertical: 12),
                                        width: screenWidth * 0.5 - 32 - 5,
                                        decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius:
                                                BorderRadius.circular(18),
                                            border: Border.all(
                                                width: 1.5,
                                                color: isStudent
                                                    ? Colors.lightBlue
                                                    : Colors.grey.shade200)),
                                        child: Center(
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              if (isStudent)
                                                Icon(
                                                  LucideIcons.check,
                                                  color: Colors.lightBlue,
                                                  size: 20,
                                                ),
                                              const SizedBox(width: 10),
                                              Text("Student",
                                                  style: TextStyle(
                                                      color: isStudent
                                                          ? Colors.lightBlue
                                                          : Colors.grey,
                                                      fontSize: 16,
                                                      fontWeight:
                                                          FontWeight.bold))
                                            ],
                                          ),
                                        ),
                                      )),
                                  const SizedBox(width: 10),
                                  ElevatedButton(
                                      style: ButtonStyle(
                                        backgroundColor:
                                            const WidgetStatePropertyAll(
                                                Colors.transparent),
                                        elevation:
                                            const WidgetStatePropertyAll(0),
                                        overlayColor:
                                            const WidgetStatePropertyAll(
                                                Colors.transparent),
                                        padding: const WidgetStatePropertyAll(
                                            EdgeInsets.zero),
                                        foregroundColor:
                                            const WidgetStatePropertyAll(
                                                Colors.blue),
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          isStaff = true;
                                          isStudent = false;
                                        });
                                      },
                                      child: Container(
                                        padding:
                                            EdgeInsets.symmetric(vertical: 12),
                                        width: screenWidth * 0.5 - 32 - 5,
                                        decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius:
                                                BorderRadius.circular(18),
                                            border: Border.all(
                                                width: 1.5,
                                                color: isStaff
                                                    ? Colors.lightBlue
                                                    : Colors.grey.shade200)),
                                        child: Center(
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              if (isStaff)
                                                Icon(
                                                  LucideIcons.check,
                                                  color: Colors.lightBlue,
                                                  size: 20,
                                                ),
                                              const SizedBox(width: 10),
                                              Text("Staff",
                                                  style: TextStyle(
                                                      color: isStaff
                                                          ? Colors.lightBlue
                                                          : Colors.grey,
                                                      fontSize: 16,
                                                      fontWeight:
                                                          FontWeight.bold))
                                            ],
                                          ),
                                        ),
                                      ))
                                ],
                              ),
                              SizedBox(height: screenHeight * 0.02),
                              if (isStudent)
                                Row(
                                  children: [
                                    CategoryLabel(
                                      label: "Class",
                                      items: vm.classCategories,
                                      selectedValue: vm.selectedClass,
                                      onSelected: (value) {
                                        setState(() {
                                          vm.updateClass(value);
                                        });
                                      },
                                    ),
                                    SizedBox(width: screenWidth * 0.03),
                                    CategoryLabel(
                                      label: "Status",
                                      items: vm.statusCategories,
                                      selectedValue: vm.selectedStatus,
                                      onSelected: (value) {
                                        setState(() {
                                          vm.updateStatus(value);
                                        });
                                      },
                                    ),
                                  ],
                                ),
                              if (isStaff)
                                Row(
                                  children: [
                                    CategoryLabel(
                                      label: "Status",
                                      items: vm.statusCategories,
                                      selectedValue: vm.selectedStatus,
                                      onSelected: (value) {
                                        setState(() {
                                          vm.updateStatus(value);
                                        });
                                      },
                                    ),
                                  ],
                                ),
                              SizedBox(height: screenHeight * 0.02),
                              Row(
                                children: [
                                  CategoryLabel(
                                    label: "Month",
                                    items: vm.monthCategories,
                                    selectedValue: vm.selectedMonth,
                                    onSelected: (value) {
                                      setState(() {
                                        vm.updateMonth(value);
                                      });
                                    },
                                  ),
                                ],
                              ),
                              SizedBox(height: screenHeight * 0.04),
                              ElevatedButton.icon(
                                  onPressed: () {
                                    ExcelExporter.export(context);
                                  },
                                  style: ButtonStyle(
                                    backgroundColor:
                                        const WidgetStatePropertyAll(
                                            Colors.green),
                                    elevation: const WidgetStatePropertyAll(0),
                                    overlayColor: const WidgetStatePropertyAll(
                                        Colors.transparent),
                                    padding: const WidgetStatePropertyAll(
                                        EdgeInsets.symmetric(vertical: 12)),
                                    shape: const WidgetStatePropertyAll(
                                        RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(12)),
                                    )),
                                    foregroundColor:
                                        const WidgetStatePropertyAll(
                                            Colors.blue),
                                    minimumSize: const WidgetStatePropertyAll(
                                        Size(double.infinity, 48)),
                                    alignment: Alignment.center,
                                  ),
                                  icon: Icon(
                                    LucideIcons.barChart,
                                    color: Colors.white,
                                    size: 29,
                                  ),
                                  label: Text(
                                    "Export As Excel",
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold),
                                  ))
                            ],
                          )),
                      SizedBox(height: 20),
                    ]),
                  ),
                ),
              ],
            ),
          ));
    });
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
            fit: BoxFit.contain,
          ),
          SizedBox(width: 12),
          Text(language, style: TextStyle(fontSize: 18)),
        ],
      ),
    ),
  );
}
