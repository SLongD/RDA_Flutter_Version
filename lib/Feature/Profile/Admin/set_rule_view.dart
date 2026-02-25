import 'package:flutter/material.dart';

class SetRuleView extends StatefulWidget {
  const SetRuleView({super.key});
  @override
  State<SetRuleView> createState() => _SetRuleView();
}

class _SetRuleView extends State<SetRuleView> {
  bool isOvertimeRule = false;
  bool isPermissionRule = false;
  bool isAttendanceRule = false;

  final _overTimeTextController = TextEditingController();
  final _attendanceTextController = TextEditingController();
  final _permissionTextController = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        automaticallyImplyLeading: true,
        backgroundColor: Colors.grey.shade200,
        title: Text(
          "Set Rules",
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: IntrinsicHeight(
          child: Container(
            decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(12)),
            child: Column(
              children: [
                _buildCustomListTileWidget(
                  isOvertimeRule, 
                  "Set Overtime Rule",
                  "Set and edit overtime rule",
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Overtime rule",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontWeight: FontWeight.w400
                          ),
                        ),
                        _buildTextEditBoxLabel(_overTimeTextController),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            ElevatedButton(
                              onPressed: (){

                              },
                              style: ElevatedButton.styleFrom(
                                elevation: 0,
                                backgroundColor: Colors.lightBlueAccent,
                                //minimumSize: Size(double.infinity, 50),
                                textStyle: TextStyle(
                                  color: Colors.white,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: Text("Save Rule")
                            )
                          ],
                        )
                      ],
                    ),
                  )
                ),
                _buildCustomListTileWidget(
                  isAttendanceRule, 
                  "Set Attendance Rule",
                  "Set and edit attendance rule",
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Attendence rule",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontWeight: FontWeight.w400
                          ),
                        ),
                        _buildTextEditBoxLabel(_attendanceTextController),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            ElevatedButton(
                              onPressed: (){

                              },
                              style: ElevatedButton.styleFrom(
                                elevation: 0,
                                backgroundColor: Colors.lightBlueAccent,
                                //minimumSize: Size(double.infinity, 50),
                                textStyle: TextStyle(
                                  color: Colors.white,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: Text("Save Rule")
                            )
                          ],
                        )
                      ],
                    ),
                  )
                ),
                _buildCustomListTileWidget(
                  isPermissionRule, 
                  "Set Permission Rule",
                  "Set and edit permission rule",
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Permission rule",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontWeight: FontWeight.w400
                          ),
                        ),
                        _buildTextEditBoxLabel(_permissionTextController),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            ElevatedButton(
                              onPressed: (){

                              },
                              style: ElevatedButton.styleFrom(
                                elevation: 0,
                                backgroundColor: Colors.lightBlueAccent,
                                //minimumSize: Size(double.infinity, 50),
                                textStyle: TextStyle(
                                  color: Colors.white,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: Text("Save Rule")
                            )
                          ],
                        )
                      ],
                    ),
                  )
                )
              ],
            ),
          ),
        )
      ),
    );
  }

  Widget _buildTextEditBoxLabel(TextEditingController txt) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 16),
      child: TextField(
        controller: txt,
        maxLines: 5,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.grey.shade100,
          hintText: 'Add your message herre....',
          hintStyle: TextStyle(color: Colors.grey.shade400),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: Colors.grey.shade100),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Colors.lightBlue, width: 1.5),
          ),
          contentPadding: const EdgeInsets.all(12),
        ),
      ),
    );
  }

  Widget _buildCustomListTileWidget(
      bool isOpen, String title, String subTitle, Widget child) {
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
}
