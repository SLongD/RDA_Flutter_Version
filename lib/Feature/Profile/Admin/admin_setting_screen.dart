

import 'package:flutter/material.dart';
import 'package:flutter_start/Feature/Profile/Admin/set_rule_view.dart';
import 'package:flutter_start/Widget/time_pick_label.dart';
import 'package:lucide_icons/lucide_icons.dart';

class AdminSettingScreen extends StatefulWidget {
  const AdminSettingScreen({super.key});

  @override
  State<AdminSettingScreen> createState() => _AdminSettingScreen();
}

class _AdminSettingScreen extends State<AdminSettingScreen> {
  bool isOpen = false;
  bool isOpen1 = false;
  bool isEnable = false;
  bool isOpenSetMessage = false;
  bool isOpenNotication = false;
  bool isLateNotifier = false;
  bool isCheckInNotifier = false;
  bool isCheckOutNotifier = false;
  bool isSentWarning =false;
  bool isPushNotification = false;
  bool isOpenSetRule = false;
  TimeOfDay? startTime;
  TimeOfDay? endTime;
  TimeOfDay? startBreakTime;
  TimeOfDay? endBreankTime;
  final _textEditController = TextEditingController(text: "0");
  final _textEditControllerSetMessage = TextEditingController();



  @override
  void initState() {
    super.initState();
  }

  

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
      var maxHeight = constraints.maxHeight;
      var maxWidth = constraints.maxWidth;
      return Scaffold(
        backgroundColor: Colors.grey.shade100,
        body: CustomScrollView(
          slivers: [
            SliverAppBar(
              floating: true,
              pinned: true,
              backgroundColor: Colors.grey.shade100,
              surfaceTintColor: Colors.transparent,
              title: const Text(
                "Profile",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 26,
                ),
              ),
            ),

            // Body content as SliverList
            SliverPadding(
              padding: EdgeInsets.all(16),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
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
                        leading: Icon(LucideIcons.clock, color: Colors.orange),
                        onExpansionChanged: (value) {
                          setState(() {
                            isOpen = value;
                          });
                        },
                        title: Text(
                          "Set Time Setting",
                          style: TextStyle(fontSize: 16, color: Colors.black),
                        ),
                        subtitle: Text(
                          "You can set time setting",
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
                                    color: Colors.grey.shade100,
                                    width: 1,
                                  )),
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      TimePickLabel(
                                        label: "Start Time",
                                        initialTime: startTime,
                                        onTimeChanged: (time){
                                          setState(() {
                                            startTime = time;
                                          });
                                        },
                                      ),
                                      SizedBox(width: maxWidth * 0.04),
                                      TimePickLabel(
                                        label: "End Time",
                                        initialTime: endTime,
                                        onTimeChanged: (time){
                                          setState(() {
                                            endTime = time;
                                          });
                                        },
                                      )
                                    ],
                                  ),
                                  const SizedBox(height: 10),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Break Time",
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600),
                                          ),
                                          const SizedBox(height: 10),
                                          Text(
                                            "Enable Lunch break tracking",
                                            style: TextStyle(
                                              color: Colors.grey,
                                            ),
                                          )
                                        ],
                                      ),
                                      Spacer(),
                                      Switch(
                                        value: true,
                                        onChanged: (value) {},
                                        activeColor: Colors.lightBlue,
                                        thumbColor: WidgetStatePropertyAll(
                                            Colors.white),
                                      )
                                    ],
                                  ),
                                  const SizedBox(height: 10),
                                  Row(
                                    children: [
                                      TimePickLabel(
                                        label: "Break Start",
                                        initialTime: startBreakTime,
                                        onTimeChanged: (time){
                                          setState(() {
                                            startBreakTime = time;
                                          });
                                        },
                                      ),
                                      SizedBox(width: maxWidth * 0.04),
                                      TimePickLabel(
                                        label: "Break End",
                                        initialTime: endBreankTime,
                                        onTimeChanged: (time){
                                          setState(() {
                                            endBreankTime = time;
                                          });
                                        },
                                      )
                                    ],
                                  )
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20),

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
                        leading:
                            Icon(LucideIcons.alertOctagon, color: Colors.red),
                        onExpansionChanged: (value) {
                          setState(() {
                            isOpen1 = value;
                          });
                        },
                        title: Text(
                          "Warning & Alert Settings",
                          style: TextStyle(fontSize: 16, color: Colors.black),
                        ),
                        subtitle: Text(
                          "You can set warning & alert setting",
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
                                    color: Colors.grey.shade200,
                                    width: 1,
                                  )),
                              child: Column(
                                children: [
                                  Text(
                                    "Student Warning Thresholds",
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                    ),
                                  ),
                                  const SizedBox(height: 15),
                                  Text(
                                    "Automatically escalate warnings based on frequency",
                                    style: TextStyle(
                                      color: Colors.grey,
                                      fontSize: 14,
                                    ),
                                  ),
                                  const SizedBox(height: 15),
                                  Container(
                                    padding: EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                            color: Colors.grey.shade200,
                                            width: 1.5)),
                                    child: Column(
                                      children: [
                                        Row(
                                          children: [
                                            _buildRowBoxLabel("Late"),
                                            SizedBox(width: maxWidth * 0.04),
                                            _buildTextEditBoxLabel(
                                                _textEditController.text),
                                            SizedBox(width: maxWidth * 0.04),
                                            _buildTextEditBoxLabel(
                                                _textEditController.text),
                                          ],
                                        ),
                                        const SizedBox(height: 15),
                                        Row(
                                          children: [
                                            _buildRowBoxLabel("Take a leave"),
                                            SizedBox(width: maxWidth * 0.04),
                                            _buildTextEditBoxLabel(
                                                _textEditController.text),
                                            SizedBox(width: maxWidth * 0.04),
                                            _buildTextEditBoxLabel(
                                                _textEditController.text),
                                          ],
                                        ),
                                        const SizedBox(height: 15),
                                        Row(
                                          children: [
                                            _buildRowBoxLabel("Absent"),
                                            SizedBox(width: maxWidth * 0.04),
                                            _buildTextEditBoxLabel(
                                                _textEditController.text),
                                            SizedBox(width: maxWidth * 0.04),
                                            _buildTextEditBoxLabel(
                                                _textEditController.text),
                                          ],
                                        ),
                                        const SizedBox(height: 15),
                                        Row(
                                          children: [
                                            _buildRowBoxLabel("Go outside"),
                                            SizedBox(width: maxWidth * 0.04),
                                            _buildTextEditBoxLabel(
                                                _textEditController.text),
                                            SizedBox(width: maxWidth * 0.04),
                                            _buildTextEditBoxLabel(
                                                _textEditController.text),
                                          ],
                                        ),
                                        const SizedBox(height: 15),
                                        Row(
                                          children: [
                                            _buildRowBoxLabel("Leave Early"),
                                            SizedBox(width: maxWidth * 0.04),
                                            _buildTextEditBoxLabel(
                                                _textEditController.text),
                                            SizedBox(width: maxWidth * 0.04),
                                            _buildTextEditBoxLabel(
                                                _textEditController.text),
                                          ],
                                        )
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20),

                  _buildCustomListTileWidget(
                      isOpenSetMessage,
                      "Set warning message",
                      "",
                      Icon(LucideIcons.alertOctagon, color: Colors.red),
                      Container(
                        padding: EdgeInsets.all(16),
                        child: TextField(
                          controller: _textEditControllerSetMessage,
                          maxLines: 5,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Colors.grey.shade100,
                            hintText: 'Add your message herre....',
                            hintStyle: TextStyle(color: Colors.grey.shade400),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide:
                                  BorderSide(color: Colors.grey.shade100),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(
                                  color: Colors.lightBlue, width: 1.5),
                            ),
                            contentPadding: const EdgeInsets.all(12),
                          ),
                        ),
                      )),
                  
                  SizedBox(height: 20),

                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12)
                    ),
                    child: GestureDetector(
                      onTap: (){
                        Navigator.push(
                          context, 
                          MaterialPageRoute(builder: (context) => SetRuleView())
                        );
                      },
                      child:  Row(
                        children: [
                          Icon(LucideIcons.stickyNote,color: Colors.blueAccent),
                          const SizedBox(width: 10),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Set Rules",
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontSize: 16,
                                ),
                              ),
                              Text(
                                "You can set your rules",
                                style: const TextStyle(color: Colors.grey),
                              ),
                            ],
                          ),
                          const Spacer(),
                          Icon(LucideIcons.chevronRight)
                          
                        ],
                      ),
                    )
                  ),

                  SizedBox(height: 20),

                  _buildCustomListTileWidget(
                      isOpenNotication,
                      "Notification Setting",
                      "",
                      Icon(LucideIcons.bell, color: Colors.blue),
                      Container(
                        padding: EdgeInsets.all(16),
                        child: Column(
                          children: [
                            _buildSwitcherLabel(
                              "Late Arrival", 
                              "Get notified when someone is late", 
                              isLateNotifier,
                              (value){
                                setState(() {
                                  isLateNotifier = value;
                                });
                              }
                            ),
                            const SizedBox(height: 15),
                            _buildSwitcherLabel(
                              "Early Check-In", 
                              "Require GPS location for check-in", 
                              isCheckInNotifier,
                              (value) {
                                setState(() {
                                  isCheckInNotifier = value;
                                });
                              }
                            ),
                            const SizedBox(height: 15),
                            _buildSwitcherLabel(
                              "Check-Out", 
                              "Get notified when someone is check-out", 
                              isCheckOutNotifier,
                              (value) {
                                setState(() {
                                  isCheckOutNotifier = value;
                                });
                              }
                            ),
                          ],
                        ),
                      )),

                  SizedBox(height: 20),

                  _buildCustomListTileWidget(
                      isOpenNotication,
                      "Set Warning Notification Channels",
                      "",
                      Icon(LucideIcons.bell, color: Colors.red),
                      Container(
                        padding: EdgeInsets.all(16),
                        child: Column(
                          children: [
                            _buildSwitcherLabel(
                              "Email Notification", 
                              "Send warning emails to users", 
                              isSentWarning,
                              (value){
                                setState(() {
                                  isSentWarning = value;
                                });
                              }
                            ),
                            const SizedBox(height: 15),
                            _buildSwitcherLabel(
                              "App Push Notifications", 
                              "Send push notification through the app", 
                              isPushNotification,
                              (value) {
                                setState(() {
                                  isPushNotification = value;
                                });
                              }
                            ),
                            
                          ],
                        ),
                      )),

                  SizedBox(height: 20),

                  // Sign Out Button
                  ElevatedButton(
                    onPressed: () {},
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
      );
    });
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

  Widget _buildRowBoxLabel(String? txt) {
    return Expanded(
        child: Container(
      padding: EdgeInsets.symmetric(vertical: 14),
      width: double.infinity,
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200, width: 1)),
      child: Center(
        child: Text(
          txt ?? "Late",
          style: TextStyle(
              color: Colors.black.withValues(alpha: 0.5),
              fontSize: 14,
              fontWeight: FontWeight.w600),
        ),
      ),
    ));
  }

  Widget _buildTextEditBoxLabel(String? txt) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Colors.grey.shade200,
            width: 1,
          ),
        ),
        child: Center(
          child: TextField(
            textAlign: TextAlign.center,
            controller: TextEditingController(text: txt ?? "Late"),
            style: TextStyle(
              color: Colors.grey.shade700,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
            decoration: const InputDecoration(
              border: InputBorder.none,
              isCollapsed: true,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCustomListTileWidget(
      bool isOpen, String title, String subTitle, Icon icon, Widget child) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(
          dividerColor: Colors.transparent,
        ),
        child: ExpansionTile(
          leading: icon,
          onExpansionChanged: (value) {
            setState(() {
              isOpen = value;
            });
          },
          title: Text(
            title,
            style: TextStyle(fontSize: 16, color: Colors.black),
          ),
          subtitle: subTitle.trim().isEmpty
              ? null
              : Text(
                  subTitle,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
          trailing: AnimatedRotation(
            turns: isOpen ? 0.5 : 0,
            duration: Duration(milliseconds: 200),
            child: Icon(Icons.keyboard_arrow_down),
          ),
          children: [child],
        ),
      ),
    );
  }

  Widget _buildSwitcherLabel(
    String title,
    String subtitle,
    bool swithcerState,
    Function(bool) onChanged,
  ) {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: Colors.black,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              subtitle,
              style: const TextStyle(color: Colors.grey),
            ),
          ],
        ),
        const Spacer(),
        Switch(
          value: swithcerState,
          onChanged: onChanged, 
          activeColor: Colors.lightBlue,
          thumbColor: const WidgetStatePropertyAll(Colors.white),
        ),
      ],
    );
  }

}
